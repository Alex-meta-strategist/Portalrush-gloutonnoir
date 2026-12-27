# Gluargantua, animation « toupie », pose 4
scoreboard players set @s moteur.pose 220
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.4954f,-2.83908f,-3.7642f],left_rotation:[0f,0.2349f,0f,0.972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.4308f,-2.80858f,-5.2885f],left_rotation:[0f,0.2349f,0f,0.972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.2493f,-4.01708f,-4.9347f],left_rotation:[0f,0.2349f,0f,0.972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
