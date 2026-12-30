# Gluargantua, animation « death », pose 16
scoreboard players set @s moteur.pose 57
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.6902f,-2.43843f,-3.065f],left_rotation:[-0.0003f,-0.0194f,-0.0161f,0.9997f],scale:[1.1647f,1.1647f,1.1647f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2025f,-0.12063f,0.091f],left_rotation:[-0.3391f,-0.0569f,-0.0694f,0.9365f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0898f,-1.27933f,1.2751f],left_rotation:[-0.0331f,-0.0756f,-0.0484f,0.9954f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9607f,-0.37403f,1.4484f],left_rotation:[-0.308f,0.197f,-0.158f,0.9173f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8358f,-0.54063f,1.7289f],left_rotation:[-0.3453f,-0.3066f,0.0244f,0.8867f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6849f,0.56127f,-0.5887f],left_rotation:[-0.4122f,0.1181f,0.3302f,0.8409f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7983f,0.53227f,-0.5442f],left_rotation:[-0.4675f,0.0444f,0.0006f,0.8829f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
