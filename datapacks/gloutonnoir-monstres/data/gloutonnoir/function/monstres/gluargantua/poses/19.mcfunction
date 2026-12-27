# Gluargantua, animation « avale », pose 19
scoreboard players set @s moteur.pose 20
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-4.0266f,0.2937f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.1089f,1.2005f],left_rotation:[-0.1209f,0f,0f,0.9927f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6813f,0.5383f,0.2438f],left_rotation:[-0.568f,-0.0462f,0.1517f,0.8076f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6813f,0.5383f,0.2438f],left_rotation:[-0.568f,0.0462f,-0.1517f,0.8076f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
