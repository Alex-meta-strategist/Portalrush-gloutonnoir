# Digérouille, animation « attack », pose 14
scoreboard players set @s moteur.pose 15
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.1625f,-1.95355f,0.037f],left_rotation:[0.2544f,0f,0f,0.9671f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
