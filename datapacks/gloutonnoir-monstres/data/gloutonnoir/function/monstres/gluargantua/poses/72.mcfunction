# Gluargantua, animation « death », pose 32
scoreboard players set @s moteur.pose 73
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-1.4573f,-5.31417f,2.9497f],left_rotation:[0.0515f,0.2685f,0.0144f,0.9618f],scale:[1.4818f,0.4606f,1.2776f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[1.4573f,-5.31417f,2.9497f],left_rotation:[0.0515f,-0.2685f,-0.0144f,0.9618f],scale:[1.4818f,0.4606f,1.2776f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.3507f,-2.44567f,0.9413f],left_rotation:[-0.2199f,-0.0454f,0.2947f,0.9288f],scale:[1.3174f,1.4139f,0.662f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[1.3503f,-2.44557f,0.9411f],left_rotation:[-0.22f,0.0455f,-0.2944f,0.9289f],scale:[1.3176f,1.4138f,0.6619f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0075f,-2.23287f,1.0625f],left_rotation:[0.1392f,-0.9903f,0f,0f],scale:[1.086f,1.086f,1.086f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
