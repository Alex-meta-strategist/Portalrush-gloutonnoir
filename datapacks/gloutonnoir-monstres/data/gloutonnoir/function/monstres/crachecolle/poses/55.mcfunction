# Crachecolle, animation « idle », pose 4
scoreboard players set @s moteur.pose 56
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:16,transformation:{translation:[0.1179f,-0.52214f,0.9531f],left_rotation:[0.0388f,0.1133f,-0.0074f,0.9928f],scale:[0.9914f,1.0171f,0.9915f],right_rotation:[0f,0f,0f,1f]}}
