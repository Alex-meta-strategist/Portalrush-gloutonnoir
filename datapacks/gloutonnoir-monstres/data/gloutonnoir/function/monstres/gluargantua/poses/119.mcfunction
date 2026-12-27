# Gluargantua, animation « idle », pose 11
scoreboard players set @s moteur.pose 120
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.0929f,-2.91139f,1.1899f],left_rotation:[0.2268f,0.1386f,-0.0495f,0.9628f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{translation:[0.4015f,-1.29869f,2.4392f],left_rotation:[0.0131f,0.1202f,0.0266f,0.9923f],scale:[1.0064f,1.0483f,1f],right_rotation:[0f,0f,0f,1f]}}
