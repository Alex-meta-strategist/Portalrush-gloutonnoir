# Collegoutte, animation « death », pose 3
scoreboard players set @s moteur.pose 14
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.52076f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.99f,1.17f,0.99f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.07784f,0.0137f],left_rotation:[0.2004f,0f,0f,0.9797f],scale:[0.99f,1.1422f,1.0178f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.30274f,0.0377f],left_rotation:[0.0447f,0f,0f,0.999f],scale:[0.99f,1.1686f,0.9914f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0319f,-0.61146f,-0.0087f],left_rotation:[0f,0f,0f,1f],scale:[0.99f,1.17f,0.99f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.66996f,0.4548f],left_rotation:[0f,0f,0f,1f],scale:[1.188f,1.2753f,1.1583f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.431 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
