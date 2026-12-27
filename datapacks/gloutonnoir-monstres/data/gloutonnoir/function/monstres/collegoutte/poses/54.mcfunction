# Collegoutte, animation « pounce_land », pose 5
scoreboard players set @s moteur.pose 55
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.77015f,0.0003f],left_rotation:[0.0004f,0f,0f,1f],scale:[1.1f,0.83f,1.1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.34465f,-0.0023f],left_rotation:[0.1163f,0f,0f,0.9932f],scale:[1.1f,0.8443f,1.0857f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.18405f,0.0215f],left_rotation:[0.0946f,0f,0f,0.9955f],scale:[1.1f,0.8395f,1.0905f],right_rotation:[0f,0f,0f,1f]}}
