# Gluargantua, animation « idle », pose 8
scoreboard players set @s moteur.pose 117
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-0.5f,-2.83092f,-4.4545f],left_rotation:[0.0027f,0f,0f,1f],scale:[0.9983f,1.0052f,0.9948f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{translation:[-0.3591f,-3.22402f,-4.2373f],left_rotation:[-0.044f,-0.0752f,0.0046f,0.9962f],scale:[0.9964f,1.0102f,0.9899f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.0193f,-2.75462f,1.0728f],left_rotation:[0.4877f,-0.0981f,0.072f,0.8645f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.0242f,-2.85872f,1.1831f],left_rotation:[0.3676f,0.0962f,-0.0526f,0.9235f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
