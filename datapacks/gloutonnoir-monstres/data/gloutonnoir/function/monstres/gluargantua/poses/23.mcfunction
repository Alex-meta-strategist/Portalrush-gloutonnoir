# Gluargantua, animation « avale », pose 23
scoreboard players set @s moteur.pose 24
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-4.01556f,0.2937f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.75f,-2.23126f,-3.0524f],left_rotation:[0f,0f,0f,1f],scale:[1.2403f,1.2033f,1.1058f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.37836f,1.9095f],left_rotation:[0.0403f,0f,0f,0.9992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1336f,-1.69956f,2.8666f],left_rotation:[0.0403f,0.0228f,0.0008f,0.9989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.1336f,-1.69956f,2.8666f],left_rotation:[0.0403f,-0.0228f,-0.0008f,0.9989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
