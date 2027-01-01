$data modify storage mapa:t f set from storage mapa:b p$(o).v
$data modify storage mapa:t f.o set value $(o)
$data modify storage mapa:t f.e set from storage mapa:c e[$(e)]
$data modify storage mapa:t f.v set from storage mapa:c v[$(e)]
$data modify storage mapa:t f.na set from storage mapa:c na[$(n)]
$data modify storage mapa:t f.nb set from storage mapa:c nb[$(n)]
data modify storage mapa:t f.txt set from storage mapa:t txt
data modify storage mapa:t f.p set from storage mapa:t p
data modify storage mapa:t f.s set from storage mapa:t q.s
data modify storage mapa:t f.hh set from storage mapa:t q.hh
data modify storage mapa:t f.mi set from storage mapa:t q.mi
