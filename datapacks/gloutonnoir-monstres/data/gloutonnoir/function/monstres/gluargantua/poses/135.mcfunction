# Gluargantua, animation « idle », pose 27
scoreboard players set @s moteur.pose 136
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{translation:[0.25f,-2.68573f,-5.781f],left_rotation:[0f,0f,0f,1f],scale:[0.98f,1.03f,0.97f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{translation:[-0.3494f,-1.22203f,2.5076f],left_rotation:[-0.0161f,-0.1087f,-0.0347f,0.9933f],scale:[1f,1.04f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.6485f,-1.52783f,2.9707f],left_rotation:[-0.0174f,-0.1468f,-0.035f,0.9884f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
