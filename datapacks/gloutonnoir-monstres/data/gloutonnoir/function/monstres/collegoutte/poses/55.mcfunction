# Collegoutte, animation « pounce_land », pose 6
scoreboard players set @s moteur.pose 56
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.68764f,0.0003f],left_rotation:[0.0003f,0f,0f,1f],scale:[0.99f,1.02f,0.99f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.16494f,-0.0063f],left_rotation:[0.0946f,0f,0f,0.9955f],scale:[0.99f,1.0189f,0.9911f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.01896f,0.0515f],left_rotation:[0.2804f,0f,0f,0.9599f],scale:[0.99f,1.0113f,0.9987f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0315f,-0.74714f,-0.0084f],left_rotation:[0.0001f,0f,0f,1f],scale:[0.976f,1.04f,0.976f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.80584f,0.4454f],left_rotation:[0.0001f,0f,0f,1f],scale:[0.976f,1.04f,0.976f],right_rotation:[0f,0f,0f,1f]}}
