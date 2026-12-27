# Collegoutte, animation « idle », pose 9
scoreboard players set @s moteur.pose 35
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{translation:[0f,-0.69655f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
