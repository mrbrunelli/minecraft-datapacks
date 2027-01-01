// Espera o mundo ser baixado do Realms e coloca nele os datapacks mais novos do GitHub.
// Usa a classe Instalacao, do Instalador.cs, para as texturas.  Uso: AtualizarRealms.exe [/pasta "C:\...\.minecraft"]
using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.IO.Compression;
using System.Media;
using System.Net;
using System.Reflection;
using System.Security.Cryptography;
using System.Threading;
using System.Windows.Forms;

[assembly: AssemblyTitle("Atualizador do Realms")]
[assembly: AssemblyProduct("minecraft-datapacks")]
[assembly: AssemblyVersion("1.0.0.0")]

public static class Mundos
{
    const string Base = "https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/";
    static readonly string[] Nossos = { "minimapa-datapack.zip", "arvore-datapack.zip", "ping-datapack.zip" };

    // So mexe nos datapacks que o mundo ja tem
    public static List<string> Packs(string mundo)
    {
        List<string> r = new List<string>();
        foreach (string n in Nossos) if (File.Exists(Path.Combine(mundo, "datapacks", n))) r.Add(n);
        return r;
    }

    public static string Chave(string mundo) { return mundo + "|" + Directory.GetCreationTimeUtc(mundo).Ticks; }

    public static string[] Todos(string pasta)
    {
        string s = Path.Combine(pasta, "saves");
        return Directory.Exists(s) ? Directory.GetDirectories(s) : new string[0];
    }

    public static string MaisRecente(string pasta)
    {
        string melhor = null;
        foreach (string m in Todos(pasta))
            if (File.Exists(Path.Combine(m, "level.dat")) && Packs(m).Count > 0
                && (melhor == null || Directory.GetCreationTimeUtc(m) > Directory.GetCreationTimeUtc(melhor))) melhor = m;
        return melhor;
    }

    // O jogo deixa o session.lock aberto enquanto usa o mundo
    public static bool EmUso(string mundo)
    {
        string a = Path.Combine(mundo, "session.lock");
        if (!File.Exists(a)) return false;
        try { using (File.Open(a, FileMode.Open, FileAccess.Read, FileShare.None)) return false; }
        catch (IOException) { return true; }
        catch (UnauthorizedAccessException) { return true; }
    }

    // Muda enquanto o jogo ainda esta gravando arquivos
    public static string Assinatura(string mundo)
    {
        long n = 0, tam = 0, data = 0;
        Stack<string> fila = new Stack<string>();
        fila.Push(mundo);
        while (fila.Count > 0)
            try
            {
                DirectoryInfo d = new DirectoryInfo(fila.Pop());
                foreach (FileInfo f in d.GetFiles()) { n++; tam += f.Length; data = Math.Max(data, f.LastWriteTimeUtc.Ticks); }
                foreach (DirectoryInfo x in d.GetDirectories()) { n++; fila.Push(x.FullName); }
            }
            catch (IOException) { n++; }
            catch (UnauthorizedAccessException) { n++; }
        return n + "/" + tam + "/" + data;
    }

    public static string Hash(string arq)
    {
        using (SHA256 s = SHA256.Create())
        using (FileStream f = new FileStream(arq, FileMode.Open, FileAccess.Read, FileShare.ReadWrite | FileShare.Delete))
            return BitConverter.ToString(s.ComputeHash(f));
    }

    public static string Baixar(string nome, string tempDir)
    {
        string destino = Path.Combine(tempDir, nome);
        ServicePointManager.SecurityProtocol |= (SecurityProtocolType)3072; // TLS 1.2
        try { using (WebClient w = new WebClient()) { w.Headers.Add("User-Agent", "AtualizadorRealms"); w.DownloadFile(Base + nome, destino); } }
        catch (WebException) { throw new Aviso("N\u00e3o consegui baixar a vers\u00e3o nova. Confira a internet."); }
        try { using (ZipArchive z = ZipFile.OpenRead(destino)) if (z.GetEntry("pack.mcmeta") != null) return destino; }
        catch (InvalidDataException) { }
        throw new Aviso("O arquivo baixado do GitHub veio com defeito.");
    }

    static string PastaTemp()
    {
        string t = Path.Combine(Path.GetTempPath(), "realms-" + Guid.NewGuid().ToString("N"));
        Directory.CreateDirectory(t);
        return t;
    }

    public static bool TexturasEmDia(string pasta)
    {
        string a = Path.Combine(pasta, "resourcepacks", Instalacao.Arquivo);
        if (!File.Exists(a)) return false;
        string t = PastaTemp();
        try { return Hash(a) == Hash(Baixar(Instalacao.Arquivo, t)); }
        finally { Limpar(t); }
    }

    // Devolve quantos datapacks estao (ou estavam) antigos
    public static int Atualizar(string pasta, string mundo, bool soConferir)
    {
        string t = PastaTemp(), dp = Path.Combine(mundo, "datapacks");
        try
        {
            List<string> trocar = new List<string>();
            foreach (string n in Packs(mundo)) if (Hash(Baixar(n, t)) != Hash(Path.Combine(dp, n))) trocar.Add(n);
            if (soConferir || trocar.Count == 0) return trocar.Count;
            if (EmUso(mundo)) throw new Aviso("Este mundo est\u00e1 aberto no jogo. Saia dele para eu instalar.");

            string copia = Path.Combine(pasta, "atualizador-realms-copias", DateTime.Now.ToString("yyyy-MM-dd HH-mm-ss"));
            Directory.CreateDirectory(copia);
            foreach (string n in trocar) File.Copy(Path.Combine(dp, n), Path.Combine(copia, n), true);
            try
            {
                foreach (string n in trocar) Trocar(Path.Combine(t, n), Path.Combine(dp, n));
            }
            catch (Exception e)
            {
                // Ou troca todos, ou nenhum
                bool voltou = true;
                foreach (string n in trocar) try { Trocar(Path.Combine(copia, n), Path.Combine(dp, n)); } catch (Exception) { voltou = false; }
                if (voltou) Limpar(copia); // nada mudou: a copia nao serve para nada
                if (e is IOException || e is UnauthorizedAccessException) throw new Aviso("Os datapacks deste mundo est\u00e3o em uso. Saia do mundo.");
                throw;
            }
            return trocar.Count;
        }
        finally { Limpar(t); }
    }

    // ---- nome do mundo, para reconhecer na tela de envio do Realms. Fica no level.dat (NBT com gzip)
    const string Novo = "ATUALIZADO ", Velho = "ANTIGO ";

    static byte[] LerNivel(string arq, out int pos, out int tam)
    {
        byte[] b;
        using (MemoryStream m = new MemoryStream())
        {
            using (GZipStream g = new GZipStream(new MemoryStream(File.ReadAllBytes(arq)), CompressionMode.Decompress)) g.CopyTo(m);
            b = m.ToArray();
        }
        // Texto (8), nome de 9 letras, "LevelName"; depois vem o tamanho em 2 bytes e o valor
        byte[] k = System.Text.Encoding.ASCII.GetBytes("\u0008\u0000\u0009LevelName");
        pos = -1; tam = 0;
        for (int i = 0; i + k.Length + 2 <= b.Length; i++)
        {
            int j = 0;
            while (j < k.Length && b[i + j] == k[j]) j++;
            if (j < k.Length) continue;
            if (pos >= 0) throw new InvalidDataException("LevelName repetido");
            pos = i + k.Length; tam = b[pos] * 256 + b[pos + 1];
        }
        if (pos < 0 || pos + 2 + tam > b.Length) throw new InvalidDataException("LevelName ausente");
        return b;
    }

    static string NomeDoNivel(string mundo)
    {
        int pos, tam;
        byte[] b = LerNivel(Path.Combine(mundo, "level.dat"), out pos, out tam);
        return System.Text.Encoding.UTF8.GetString(b, pos + 2, tam);
    }

    static void DarNome(string mundo, string nome) // so letras sem acento
    {
        string arq = Path.Combine(mundo, "level.dat"), novo = arq + ".novo";
        int pos, tam;
        byte[] b = LerNivel(arq, out pos, out tam), n = System.Text.Encoding.ASCII.GetBytes(nome);
        try
        {
            using (GZipStream g = new GZipStream(File.Create(novo), CompressionMode.Compress))
            {
                g.Write(b, 0, pos);
                g.WriteByte((byte)(n.Length / 256)); g.WriteByte((byte)(n.Length % 256));
                g.Write(n, 0, n.Length);
                g.Write(b, pos + 2 + tam, b.Length - pos - 2 - tam);
            }
            int p2, t2;
            if (LerNivel(novo, out p2, out t2).Length != b.Length - tam + n.Length || t2 != n.Length) throw new InvalidDataException("level.dat");
            File.Replace(novo, arq, null);
        }
        finally { try { File.Delete(novo); } catch (Exception) { } }
    }

    // O mundo pronto vira "ATUALIZADO dia-mes hora"; o que tinha esse nome antes vira "ANTIGO ..."
    public static string Marcar(string pasta, string mundo)
    {
        string nome = Novo + Directory.GetCreationTime(mundo).ToString("dd-MM HH'h'mm");
        try { if (NomeDoNivel(mundo) != nome) { if (EmUso(mundo)) return null; DarNome(mundo, nome); } }
        catch (Exception) { return null; } // sem o nome novo o mundo continua valendo
        foreach (string m in Todos(pasta))
            try
            {
                if (m == mundo || EmUso(m)) continue;
                string n = NomeDoNivel(m);
                if (n.StartsWith(Novo)) DarNome(m, Velho + n.Substring(Novo.Length));
            }
            catch (Exception) { }
        return nome;
    }

    static void Trocar(string de, string para)
    {
        string h = Hash(de), novo = para + ".novo";
        if (File.Exists(para) && Hash(para) == h) return;
        try
        {
            File.Copy(de, novo, true);
            if (File.Exists(para)) File.Replace(novo, para, null); else File.Move(novo, para);
            if (Hash(para) != h) throw new IOException("copia diferente");
        }
        finally { try { File.Delete(novo); } catch (Exception) { } }
    }

    static void Limpar(string t) { try { Directory.Delete(t, true); } catch (Exception) { } }
}

public class JanelaRealms : Form
{
    static readonly Color Verde = Color.FromArgb(27, 94, 32), Azul = Color.FromArgb(21, 82, 150), Vermelho = Color.Firebrick;
    readonly Label pasta = new Label(), estado = new Label(), mundo = new Label(), texturas = new Label();
    readonly Button instalar = new Button(), outra = new Button();
    readonly NotifyIcon aviso = new NotifyIcon();
    readonly AutoResetEvent acorda = new AutoResetEvent(false);
    public int Intervalo = 2000;
    volatile string alvo;
    volatile bool fim, recomecar = true, pedido;

    HashSet<string> conhecidos = new HashSet<string>();
    Dictionary<string, KeyValuePair<string, int>> novos = new Dictionary<string, KeyValuePair<string, int>>();
    string recente, anotada;
    bool texturasVelhas;
    int fechado;
    DateTime tentarDepois = DateTime.MinValue;

    public JanelaRealms(string p)
    {
        alvo = p;
        Text = "Atualizador do Realms";
        Font = new Font("Segoe UI", 10F);
        AutoScaleDimensions = new SizeF(96F, 96F); AutoScaleMode = AutoScaleMode.Dpi;
        ClientSize = new Size(500, 384);
        FormBorderStyle = FormBorderStyle.FixedSingle; MaximizeBox = false; StartPosition = FormStartPosition.CenterScreen;
        BackColor = Color.White;
        try { Icon = Icon.ExtractAssociatedIcon(Assembly.GetExecutingAssembly().Location); } catch (Exception) { }
        Label titulo = new Label(), passos = new Label();
        titulo.Text = "Atualizador do Realms"; titulo.Font = new Font("Segoe UI Semibold", 16F); titulo.SetBounds(20, 16, 460, 36);
        pasta.SetBounds(22, 54, 456, 40); pasta.ForeColor = Color.DimGray; pasta.AutoEllipsis = true;
        passos.SetBounds(22, 102, 456, 66);
        passos.Text = "1. Com esta janela aberta, baixe o mundo do Realms.\n2. Espere aparecer \"Pronto!\" aqui.\n3. S\u00f3 ent\u00e3o envie o mundo de volta. Ningu\u00e9m joga at\u00e9 l\u00e1.";
        estado.SetBounds(22, 178, 456, 28); estado.Font = new Font("Segoe UI Semibold", 12F);
        mundo.SetBounds(22, 208, 456, 62); mundo.AutoEllipsis = true;
        texturas.SetBounds(22, 274, 456, 24); texturas.ForeColor = Color.DimGray;
        instalar.Text = "Instalar no mundo mais recente"; instalar.SetBounds(22, 314, 310, 48); instalar.Font = new Font("Segoe UI Semibold", 11F);
        instalar.FlatStyle = FlatStyle.Flat; instalar.FlatAppearance.BorderSize = 0;
        outra.Text = "Outra pasta..."; outra.SetBounds(344, 314, 134, 48); outra.FlatStyle = FlatStyle.Flat;
        Controls.AddRange(new Control[] { titulo, pasta, passos, estado, mundo, texturas, instalar, outra });
        instalar.Click += delegate { Botao(false); pedido = true; acorda.Set(); };
        outra.Click += delegate { Escolher(); };
        aviso.Icon = Icon; aviso.Text = Text;
        aviso.Click += delegate { WindowState = FormWindowState.Normal; Activate(); };
        pasta.Text = "Pasta do Minecraft:\n" + alvo;
        Botao(false);
        Dizer("Conferindo...", "", Color.Black);
        // Sem botao selecionado: uma tecla apertada no jogo nao pode acionar nada aqui
        instalar.TabStop = outra.TabStop = false;
        Shown += delegate { ActiveControl = null; aviso.Visible = true; Thread t = new Thread(Laco); t.IsBackground = true; t.Start(); };
        FormClosed += delegate { fim = true; acorda.Set(); aviso.Visible = false; aviso.Dispose(); };
    }

    void Escolher()
    {
        using (FolderBrowserDialog d = new FolderBrowserDialog())
        {
            d.Description = "Escolha a pasta do Minecraft (a que tem \"saves\" dentro)";
            d.ShowNewFolderButton = false;
            if (d.ShowDialog(this) != DialogResult.OK) return;
            alvo = d.SelectedPath; pasta.Text = "Pasta do Minecraft:\n" + alvo;
            recomecar = true; acorda.Set();
        }
    }

    // ---- daqui para baixo roda fora da janela
    void Na(MethodInvoker m) { try { if (!fim && IsHandleCreated) BeginInvoke(m); } catch (InvalidOperationException) { } }
    void Dizer(string t, string m, Color c)
    {
        MethodInvoker f = delegate { if (estado.Text != t) estado.Text = t; if (mundo.Text != m) mundo.Text = m; estado.ForeColor = c; };
        if (InvokeRequired) Na(f); else f();
    }
    void Texturas(string t) { Na(delegate { if (texturas.Text != t) texturas.Text = t; }); }
    void Botao(bool liga)
    {
        MethodInvoker f = delegate
        {
            instalar.Enabled = liga;
            instalar.BackColor = liga ? Color.FromArgb(46, 125, 50) : Color.Gainsboro; instalar.ForeColor = Color.White;
        };
        if (InvokeRequired) Na(f); else f();
    }
    static string Nome(string m) { return "(" + Directory.GetCreationTime(m).ToString("dd/MM, HH:mm") + ")\n" + Path.GetFileName(m); }

    void Laco()
    {
        while (!fim)
        {
            try { Passo(); }
            catch (Aviso e) { Falhou(e.Message); }
            catch (Exception e) { Falhou("Algo deu errado: " + e.Message); }
            acorda.WaitOne(Intervalo);
        }
    }

    void Falhou(string t)
    {
        Dizer("N\u00e3o deu certo ainda", t + "\nVou tentar de novo sozinho.", Vermelho);
        tentarDepois = DateTime.Now.AddMilliseconds(Intervalo * 5);
    }

    void Passo()
    {
        if (DateTime.Now < tentarDepois && !pedido) return;
        string p = alvo;
        if (recomecar)
        {
            if (!Instalacao.PareceMinecraft(p))
            {
                Botao(false); Texturas("");
                Dizer("N\u00e3o achei o Minecraft nesta pasta", "Clique em \"Outra pasta...\" e escolha a pasta do jogo.", Vermelho);
                return;
            }
            // O que ja esta la fica anotado antes de tudo, para nao perder um mundo que chegue durante a conferencia
            if (anotada != p) { anotada = p; conhecidos.Clear(); novos.Clear(); foreach (string m in Mundos.Todos(p)) conhecidos.Add(Mundos.Chave(m)); }
            recente = Mundos.MaisRecente(p);
            texturasVelhas = !Mundos.TexturasEmDia(p);
            bool velho = recente != null && Mundos.Atualizar(p, recente, true) > 0;
            recomecar = false;
            // Programa aberto depois do download: trata como mundo novo e instala sozinho
            bool agora = velho && DateTime.UtcNow - Directory.GetCreationTimeUtc(recente) < TimeSpan.FromMinutes(30);
            if (agora) conhecidos.Remove(Mundos.Chave(recente));
            Botao(velho && !agora);
            if (agora) Dizer("Preparando o mundo que voc\u00ea baixou...", "N\u00e3o envie ainda. " + Nome(recente), Color.Black);
            else if (velho) Dizer("Esperando voc\u00ea baixar o mundo...", "O \u00faltimo que est\u00e1 no PC \u00e9 antigo: " + Nome(recente), Azul);
            else Dizer("Esperando voc\u00ea baixar o mundo...", recente == null ? "" : "O mais recente j\u00e1 est\u00e1 com a vers\u00e3o nova: " + Nome(recente), Azul);
        }

        if (pedido)
        {
            pedido = false;
            string m = Mundos.MaisRecente(p);
            if (m != null) { try { Fazer(p, m); } catch (Exception) { Botao(true); throw; } }
        }

        // Mundo apagado e baixado de novo com o mesmo nome conta como novo
        conhecidos.RemoveWhere(delegate(string c) { return !Directory.Exists(c.Substring(0, c.LastIndexOf('|'))); });
        foreach (string m in Mundos.Todos(p))
        {
            string c = Mundos.Chave(m);
            if (conhecidos.Contains(c)) continue;
            string a = Mundos.Assinatura(m);
            KeyValuePair<string, int> v;
            int parado = novos.TryGetValue(c, out v) && v.Key == a ? v.Value + 1 : 0;
            novos[c] = new KeyValuePair<string, int>(a, parado);
            bool nosso = Mundos.Packs(m).Count > 0;
            if (nosso) Dizer("Mundo novo chegando...", "N\u00e3o envie ainda. " + Nome(m), Color.Black);
            if (parado < 3 || !File.Exists(Path.Combine(m, "level.dat"))) continue;
            // Um mundo sem os nossos datapacks nao e o do Realms: deixa quieto
            if (nosso)
            {
                if (Mundos.EmUso(m)) { Dizer("Este mundo est\u00e1 aberto no jogo", "Saia dele para eu instalar: " + Nome(m), Vermelho); continue; }
                Fazer(p, m);
            }
            conhecidos.Add(c); novos.Remove(c);
        }
        TrocarTexturas(p);
    }

    void Fazer(string p, string m)
    {
        Botao(false);
        Dizer("Instalando a vers\u00e3o nova...", Nome(m), Color.Black);
        Mundos.Atualizar(p, m, false);
        conhecidos.Add(Mundos.Chave(m));
        recente = m;
        string nome = Mundos.Marcar(p, m);
        Dizer("Pronto! Pode enviar ao Realms", nome == null ? "Envie este mundo: " + Nome(m) : "No Realms, clique em Carregar mundo e escolha:\n" + nome, Verde);
        Na(delegate { SystemSounds.Asterisk.Play(); aviso.ShowBalloonTip(8000, "Pronto!", "O mundo est\u00e1 atualizado. Pode enviar ao Realms.", ToolTipIcon.Info); });
        try { texturasVelhas = !Mundos.TexturasEmDia(p); } catch (Aviso) { }
    }

    void TrocarTexturas(string p)
    {
        if (!texturasVelhas) { Texturas("Suas texturas est\u00e3o em dia."); return; }
        fechado = Instalacao.JogoAberto() ? 0 : fechado + 1;
        if (fechado < 3) { Texturas("Suas texturas ser\u00e3o trocadas quando voc\u00ea fechar o Minecraft."); return; }
        try { Instalacao.Instalar(p, delegate { }); texturasVelhas = false; Texturas("Suas texturas est\u00e3o em dia."); }
        catch (Aviso e) { fechado = 0; Texturas("Texturas: " + e.Message); }
    }
}

public static class ProgramaRealms
{
    [STAThread]
    public static void Main(string[] args)
    {
        bool unico;
        using (Mutex mx = new Mutex(true, "AtualizadorRealms-minecraft-datapacks", out unico))
        {
            Application.EnableVisualStyles();
            Application.SetCompatibleTextRenderingDefault(false);
            if (!unico) { MessageBox.Show("O Atualizador do Realms j\u00e1 est\u00e1 aberto.", "Atualizador do Realms"); return; }
            int i = Array.IndexOf(args, "/pasta");
            Application.Run(new JanelaRealms(i >= 0 && i + 1 < args.Length ? args[i + 1] : Instalacao.PastaPadrao()));
        }
    }
}
