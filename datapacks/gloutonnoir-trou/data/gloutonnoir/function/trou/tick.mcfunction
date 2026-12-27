# 20 fois par seconde, mais presque tout se fait un tick sur deux ou sur dix.
scoreboard players add #t gloutonnoir.trou.var 1
execute if score #t gloutonnoir.trou.var matches 10.. run scoreboard players set #t gloutonnoir.trou.var 0
function gloutonnoir:trou/chute/surveiller
execute if score #t gloutonnoir.trou.var matches 0 run function gloutonnoir:trou/suc/surveiller
execute if score #t gloutonnoir.trou.var matches 5 run function gloutonnoir:trou/sortie/surveiller
