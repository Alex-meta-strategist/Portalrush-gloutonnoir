# Gluargantua, animation « death », pose 23
scoreboard players set @s moteur.pose 64
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.0037f,-2.19486f,-0.0991f],left_rotation:[0f,-0.001f,-0.0009f,1f],scale:[1.3758f,1.3758f,1.3758f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.19f,-3.03126f,0.0488f],left_rotation:[-0.0238f,0.041f,0.0516f,0.9975f],scale:[1.31f,1.31f,1.31f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.4496f,-3.27166f,-1.6537f],left_rotation:[0f,0.0065f,0.0054f,1f],scale:[1.7036f,0.546f,1.7036f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.5556f,-3.68916f,-1.5278f],left_rotation:[-0.0402f,0.0968f,0.055f,0.993f],scale:[1.5512f,0.5171f,1.5517f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.4375f,-3.86056f,-1.3125f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0826f,-0.15556f,-0.0715f],left_rotation:[-0.39f,0.0198f,0.0273f,0.9202f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.9072f,-0.31646f,1.4762f],left_rotation:[-0.3955f,0.2514f,-0.1015f,0.8775f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
