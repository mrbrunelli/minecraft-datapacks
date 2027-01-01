// Instala e ativa as texturas do minimapa no Minecraft Java.
// Uso normal: abrir e clicar em Instalar.  Sem janela: InstalarMinimapa.exe /silencioso [/pasta "C:\...\.minecraft"]
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Diagnostics;
using System.Drawing;
using System.IO;
using System.IO.Compression;
using System.Net;
using System.Reflection;
using System.Text;
using System.Text.RegularExpressions;
using System.Windows.Forms;

#if !REALMS
[assembly: AssemblyTitle("Instalador do minimapa")]
[assembly: AssemblyProduct("minecraft-datapacks")]
[assembly: AssemblyVersion("1.0.0.0")]
#endif

public class Aviso : Exception { public Aviso(string m) : base(m) { } }

public static class Instalacao
{
    public const string Arquivo = "minimapa-texturas.zip";
    public const string Link = "https://github.com/mrbrunelli/minecraft-datapacks/raw/main/dist/" + Arquivo;
    const string Id = "\"file/" + Arquivo + "\"";

    public static string PastaPadrao()
    {
        return Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), ".minecraft");
    }

    public static bool PareceMinecraft(string p)
    {
        return Directory.Exists(p) && (File.Exists(Path.Combine(p, "options.txt")) || Directory.Exists(Path.Combine(p, "versions"))
            || Directory.Exists(Path.Combine(p, "saves")) || Directory.Exists(Path.Combine(p, "resourcepacks")));
    }

    public static bool JogoAberto()
    {
        foreach (string nome in new[] { "javaw", "java" })
            foreach (Process p in Process.GetProcessesByName(nome))
                try { if (p.MainWindowTitle.StartsWith("Minecraft")) return true; } catch (Exception) { }
        return false;
    }

    public static string Instalar(string pasta, Action<string> diz)
    {
        if (!PareceMinecraft(pasta))
            throw new Aviso("N\u00e3o encontrei o Minecraft nesta pasta. Abra o jogo uma vez ou escolha outra pasta.");
        string temp = Path.GetTempFileName();
        try
        {
            diz("Baixando as texturas...");
            ServicePointManager.SecurityProtocol |= (SecurityProtocolType)3072; // TLS 1.2
            try { using (WebClient w = new WebClient()) { w.Headers.Add("User-Agent", "InstaladorMinimapa"); w.DownloadFile(Link, temp); } }
            catch (WebException) { throw new Aviso("N\u00e3o consegui baixar as texturas. Confira a internet e tente de novo."); }
            diz("Conferindo o arquivo...");
            Conferir(temp);

            diz("Copiando...");
            string destino = Path.Combine(pasta, "resourcepacks");
            Directory.CreateDirectory(destino);
            string final = Path.Combine(destino, Arquivo), novo = final + ".novo";
            try
            {
                File.Copy(temp, novo, true);
                if (File.Exists(final)) File.Replace(novo, final, null); else File.Move(novo, final);
            }
            catch (IOException) { throw new Aviso("O arquivo est\u00e1 em uso. Feche o Minecraft e tente de novo."); }
            catch (UnauthorizedAccessException) { throw new Aviso("O Windows n\u00e3o deixou gravar na pasta do Minecraft."); }
            finally { try { File.Delete(novo); } catch (Exception) { } }

            diz("Ativando no jogo...");
            return Ativar(pasta) ? "Pronto! Texturas instaladas e ativadas.\nAgora \u00e9 s\u00f3 abrir o Minecraft."
                : "Texturas instaladas!\nFalta ativar no jogo: Op\u00e7\u00f5es > Pacotes de Recursos > Minimapa.";
        }
        finally { try { File.Delete(temp); } catch (Exception) { } }
    }

    static void Conferir(string zip)
    {
        try
        {
            using (ZipArchive z = ZipFile.OpenRead(zip))
                if (z.GetEntry("pack.mcmeta") != null && z.GetEntry("assets/mapa/font/base.json") != null) return;
        }
        catch (InvalidDataException) { }
        throw new Aviso("O arquivo baixado veio com defeito. Tente de novo daqui a pouco.");
    }

    // Coloca o pacote no topo da lista do options.txt, sem mexer em mais nada
    public static bool Ativar(string pasta)
    {
        string arq = Path.Combine(pasta, "options.txt");
        if (!File.Exists(arq)) return false;
        try
        {
            UTF8Encoding utf = new UTF8Encoding(false);
            string antes = File.ReadAllText(arq, utf), t = antes;
            Match m = Regex.Match(t, @"^resourcePacks:\[([^\r\n]*)\]", RegexOptions.Multiline);
            if (m.Success)
            {
                string lista = Tirar(m.Groups[1].Value);
                t = t.Substring(0, m.Index) + "resourcePacks:[" + (lista == "" ? "" : lista + ",") + Id + "]" + t.Substring(m.Index + m.Length);
            }
            else t = t + (t == "" || t.EndsWith("\n") ? "" : Environment.NewLine) + "resourcePacks:[\"vanilla\"," + Id + "]" + Environment.NewLine;
            Match i = Regex.Match(t, @"^incompatibleResourcePacks:\[([^\r\n]*)\]", RegexOptions.Multiline);
            if (i.Success) t = t.Substring(0, i.Index) + "incompatibleResourcePacks:[" + Tirar(i.Groups[1].Value) + "]" + t.Substring(i.Index + i.Length);
            if (t == antes) return true;
            File.Copy(arq, arq + ".antes-do-minimapa", true);
            File.WriteAllText(arq, t, utf);
            return true;
        }
        catch (IOException) { return false; }
        catch (UnauthorizedAccessException) { return false; }
    }

    static string Tirar(string lista)
    {
        List<string> fica = new List<string>();
        foreach (Match x in Regex.Matches(lista, "\"(?:[^\"\\\\]|\\\\.)*\"")) if (x.Value != Id) fica.Add(x.Value);
        return string.Join(",", fica.ToArray());
    }
}

public class Janela : Form
{
    readonly Label pasta = new Label(), estado = new Label();
    readonly Button instalar = new Button(), outra = new Button();
    string alvo = Instalacao.PastaPadrao();

    public Janela()
    {
        Text = "Minimapa para Minecraft";
        Font = new Font("Segoe UI", 10F);
        AutoScaleDimensions = new SizeF(96F, 96F); AutoScaleMode = AutoScaleMode.Dpi;
        ClientSize = new Size(460, 270);
        FormBorderStyle = FormBorderStyle.FixedSingle; MaximizeBox = false; StartPosition = FormStartPosition.CenterScreen;
        BackColor = Color.White;
        try { Icon = Icon.ExtractAssociatedIcon(Assembly.GetExecutingAssembly().Location); } catch (Exception) { }
        Label titulo = new Label();
        titulo.Text = "Texturas do minimapa"; titulo.Font = new Font("Segoe UI Semibold", 16F); titulo.SetBounds(20, 16, 420, 36);
        pasta.SetBounds(22, 56, 416, 40); pasta.ForeColor = Color.DimGray; pasta.AutoEllipsis = true;
        instalar.Text = "Instalar"; instalar.SetBounds(22, 104, 270, 48); instalar.Font = new Font("Segoe UI Semibold", 12F);
        instalar.BackColor = Color.FromArgb(46, 125, 50); instalar.ForeColor = Color.White; instalar.FlatStyle = FlatStyle.Flat; instalar.FlatAppearance.BorderSize = 0;
        outra.Text = "Outra pasta..."; outra.SetBounds(304, 104, 134, 48); outra.FlatStyle = FlatStyle.Flat;
        estado.SetBounds(22, 168, 416, 90);
        estado.Text = "Feche o Minecraft e clique em Instalar.";
        Controls.AddRange(new Control[] { titulo, pasta, instalar, outra, estado });
        AcceptButton = instalar;
        instalar.Click += delegate { Comecar(); };
        outra.Click += delegate { Escolher(); };
        Mostrar();
    }

    void Mostrar()
    {
        pasta.Text = "Pasta do Minecraft:\n" + alvo;
        if (!Instalacao.PareceMinecraft(alvo)) Dizer("N\u00e3o achei o Minecraft nesta pasta.\nClique em \"Outra pasta...\" e escolha a pasta do jogo.", Color.Firebrick);
    }

    void Dizer(string t, Color c) { estado.ForeColor = c; estado.Text = t; }

    void Escolher()
    {
        using (FolderBrowserDialog d = new FolderBrowserDialog())
        {
            d.Description = "Escolha a pasta do Minecraft (a que tem \"resourcepacks\" ou \"saves\" dentro)";
            d.ShowNewFolderButton = false;
            if (d.ShowDialog(this) != DialogResult.OK) return;
            alvo = d.SelectedPath;
            Dizer("Feche o Minecraft e clique em Instalar.", Color.Black);
            Mostrar();
        }
    }

    void Comecar()
    {
        if (Instalacao.JogoAberto()) { Dizer("O Minecraft est\u00e1 aberto. Feche o jogo e clique em Instalar de novo.", Color.Firebrick); return; }
        instalar.Enabled = outra.Enabled = false;
        BackgroundWorker w = new BackgroundWorker();
        w.WorkerReportsProgress = true;
        w.DoWork += delegate(object s, DoWorkEventArgs e) { e.Result = Instalacao.Instalar(alvo, delegate(string t) { w.ReportProgress(0, t); }); };
        w.ProgressChanged += delegate(object s, ProgressChangedEventArgs e) { Dizer((string)e.UserState, Color.Black); };
        w.RunWorkerCompleted += delegate(object s, RunWorkerCompletedEventArgs e)
        {
            instalar.Enabled = outra.Enabled = true;
            if (e.Error == null) Dizer((string)e.Result, Color.FromArgb(27, 94, 32));
            else Dizer(e.Error is Aviso ? e.Error.Message : "Algo deu errado: " + e.Error.Message, Color.Firebrick);
        };
        w.RunWorkerAsync();
    }
}

public static class Programa
{
    [STAThread]
    public static int Main(string[] args)
    {
        int p = Array.IndexOf(args, "/pasta");
        if (Array.IndexOf(args, "/silencioso") >= 0)
        {
            try { Instalacao.Instalar(p >= 0 && p + 1 < args.Length ? args[p + 1] : Instalacao.PastaPadrao(), delegate { }); return 0; }
            catch (Exception) { return 1; }
        }
        Application.EnableVisualStyles();
        Application.SetCompatibleTextRenderingDefault(false);
        Application.Run(new Janela());
        return 0;
    }
}
