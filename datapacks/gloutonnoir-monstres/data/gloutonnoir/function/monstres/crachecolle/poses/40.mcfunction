# Crachecolle, animation « death », pose 9
scoreboard players set @s moteur.pose 41
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-1.37509f,-1.5749f],left_rotation:[0f,0f,0f,1f],scale:[1.536f,0.264f,1.377f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.1916f,-1.32659f,1.8952f],left_rotation:[0.7009f,-0.1461f,-0.1357f,0.6849f],scale:[1.2799f,1.3114f,0.5204f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3518f,-0.24889f,-0.5605f],left_rotation:[-0.4593f,0.1046f,-0.2058f,0.8578f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.703 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
