# Gluargantua, animation « plat_ventre », pose 19
scoreboard players set @s moteur.pose 178
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.142f,-3.19521f,0.0434f],left_rotation:[0.0249f,-0.0422f,0.0387f,0.998f],scale:[1.0084f,0.9916f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.4375f,-4.01661f,-1.2062f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.3586f,-3.23811f,-4.2688f],left_rotation:[-0.0501f,-0.072f,0.0037f,0.9961f],scale:[1f,0.9993f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.857f,0.32639f,2.6064f],left_rotation:[0.308f,0.0455f,0.2802f,0.9081f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.857f,0.32639f,2.6064f],left_rotation:[0.308f,-0.0455f,-0.2802f,0.9081f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
