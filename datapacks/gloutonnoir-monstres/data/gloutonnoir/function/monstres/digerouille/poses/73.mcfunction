# Digérouille, animation « walk », pose 4
scoreboard players set @s moteur.pose 74
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.4982f,-0.98956f,0.1098f],left_rotation:[0.2589f,-0.0229f,-0.0356f,0.965f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.4042f,-0.93836f,0.3275f],left_rotation:[-0.1999f,-0.0858f,0.0857f,0.9723f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1412f,-1.57286f,0.1517f],left_rotation:[-0.5218f,0.039f,-0.0129f,0.8521f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.041f,-1.57466f,0.4018f],left_rotation:[-0.3914f,0.0209f,0.0191f,0.9198f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
