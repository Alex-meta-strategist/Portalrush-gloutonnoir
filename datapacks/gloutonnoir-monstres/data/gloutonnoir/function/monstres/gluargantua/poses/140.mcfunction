# Gluargantua, animation « idle », pose 32
scoreboard players set @s moteur.pose 141
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-2.61758f,-0.0233f],left_rotation:[0.0013f,0f,0f,1f],scale:[1.0502f,1.0502f,1.0502f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.75f,-2.63708f,-3.0962f],left_rotation:[-0.0119f,0f,0f,0.9999f],scale:[1.0084f,1.0084f,1.0084f],right_rotation:[0f,0f,0f,1f]}}
