# Un garde meurt. Si c'est le chef, elle recrache le tube quand elle a fini de fondre (appelée par #gardes:vaincu).
execute unless entity @s[tag=gloutonnoir.habitant,tag=gardes.chef] run return 0
schedule function gloutonnoir:trou/donner_tube 82t replace
