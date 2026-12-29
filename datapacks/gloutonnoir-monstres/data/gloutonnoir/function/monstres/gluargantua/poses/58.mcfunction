# Gluargantua, animation « death », pose 18
scoreboard players set @s moteur.pose 59
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.7921f,-2.47581f,-3.1135f],left_rotation:[-0.0002f,0.0135f,0.0113f,0.9998f],scale:[1.3882f,1.1361f,1.3882f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.6934f,-2.99201f,-2.6943f],left_rotation:[-0.0322f,0.0055f,0.0602f,0.9977f],scale:[1.3743f,1.1301f,1.3756f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.75f,-3.99281f,-2.7226f],left_rotation:[0f,0f,0f,1f],scale:[0.846f,0.846f,0.846f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7159f,0.55109f,-0.5637f],left_rotation:[-0.4611f,-0.0699f,-0.0498f,0.8832f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7694f,0.54989f,-0.5503f],left_rotation:[-0.3908f,-0.1477f,-0.3773f,0.8265f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
