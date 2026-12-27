# Gluargantua, animation « plat_ventre », pose 4
scoreboard players set @s moteur.pose 163
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.08526f,2.3747f],left_rotation:[0.2076f,0f,0f,0.9782f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-2.33166f,2.7647f],left_rotation:[0.2076f,0f,0f,0.9782f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-2.41116f,2.0934f],left_rotation:[0.214f,0f,0f,0.9768f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1506f,-2.64666f,2.8425f],left_rotation:[0.2076f,0.0055f,0.0012f,0.9782f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.1506f,-2.64666f,2.8425f],left_rotation:[0.2076f,-0.0055f,-0.0012f,0.9782f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8017f,-0.29536f,3.0221f],left_rotation:[0.3622f,-0.009f,0.1983f,0.9107f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8017f,-0.29536f,3.0221f],left_rotation:[0.3622f,0.009f,-0.1983f,0.9107f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
