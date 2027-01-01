$data modify storage mapa:t n set value {d:$(d),t:"$(tx)_$(tz)"}
$data modify storage mapa:t n.a0 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r1 2 4
$data modify storage mapa:t n.a1 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r1 10 12
$data modify storage mapa:t n.a2 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r1 18 20
$data modify storage mapa:t n.a3 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r1 26 28
data modify storage mapa:t n.l set value 0
function mapa:atlas/mini2 with storage mapa:t n
$data modify storage mapa:t n.a0 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r5 2 4
$data modify storage mapa:t n.a1 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r5 10 12
$data modify storage mapa:t n.a2 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r5 18 20
$data modify storage mapa:t n.a3 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r5 26 28
data modify storage mapa:t n.l set value 1
function mapa:atlas/mini2 with storage mapa:t n
$data modify storage mapa:t n.a0 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r9 2 4
$data modify storage mapa:t n.a1 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r9 10 12
$data modify storage mapa:t n.a2 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r9 18 20
$data modify storage mapa:t n.a3 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r9 26 28
data modify storage mapa:t n.l set value 2
function mapa:atlas/mini2 with storage mapa:t n
$data modify storage mapa:t n.a0 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r13 2 4
$data modify storage mapa:t n.a1 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r13 10 12
$data modify storage mapa:t n.a2 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r13 18 20
$data modify storage mapa:t n.a3 set string storage mapa:atlas d$(d)."$(tx)_$(tz)".r13 26 28
data modify storage mapa:t n.l set value 3
function mapa:atlas/mini2 with storage mapa:t n
