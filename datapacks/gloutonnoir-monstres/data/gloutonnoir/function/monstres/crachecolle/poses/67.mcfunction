# Crachecolle, animation « walk », pose 3
scoreboard players set @s moteur.pose 68
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0241f,-1.28952f,-1.0735f],left_rotation:[0.0102f,0.0431f,-0.0004f,0.999f],scale:[1.0422f,1.0366f,0.8978f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.1995f,0.08108f,0.5476f],left_rotation:[-0.0109f,-0.0008f,-0.0043f,0.9999f],scale:[1.0273f,1.0327f,0.941f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.1661f,0.10288f,0.5167f],left_rotation:[-0.0706f,-0.0027f,0.0213f,0.9973f],scale:[1.0433f,1.0339f,0.8994f],right_rotation:[0f,0f,0f,1f]}}
