# Gluargantua, animation « postillons », pose 28
scoreboard players set @s moteur.pose 212
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-2.23246f,1.0679f],left_rotation:[-0.0698f,0f,0f,0.9976f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0f,-0.28296f,1.6702f],left_rotation:[0.0005f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-1.27226f,2.5316f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.795f,0.56314f,2.1233f],left_rotation:[0.075f,0.0052f,0.1944f,0.978f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.795f,0.56314f,2.1233f],left_rotation:[0.075f,-0.0052f,-0.1944f,0.978f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
