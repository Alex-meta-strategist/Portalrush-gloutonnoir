# Gluargantua, animation « idle », pose 23
scoreboard players set @s moteur.pose 132
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[0f,-2.61247f,-0.0141f],left_rotation:[0.0029f,0f,0f,1f],scale:[1.0495f,1.0522f,1.0482f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:16,transformation:{translation:[-0.4844f,-3.22757f,-1.4901f],left_rotation:[0.0007f,-0.1009f,-0.0497f,0.9937f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-0.75f,-2.63917f,-3.0841f],left_rotation:[-0.0095f,0f,0f,1f],scale:[1.0084f,1.0084f,1.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.0105f,-2.20727f,1.1009f],left_rotation:[-0.0813f,-0.0122f,-0.0011f,0.9966f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.036f,-0.23997f,1.6401f],left_rotation:[-0.0171f,-0.0413f,-0.0357f,0.9984f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
