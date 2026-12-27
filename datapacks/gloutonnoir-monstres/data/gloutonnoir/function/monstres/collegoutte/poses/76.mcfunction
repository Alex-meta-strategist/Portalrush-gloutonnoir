# Collegoutte, animation « spawn », pose 5
scoreboard players set @s moteur.pose 77
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.23053f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.86f,1.42f,0.86f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.49747f,0.0001f],left_rotation:[0.1307f,0f,0f,0.9914f],scale:[0.86f,1.3824f,0.8976f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.76267f,0.0428f],left_rotation:[0.2105f,0f,0f,0.9776f],scale:[0.86f,1.3252f,0.9548f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function gloutonnoir:monstres/collegoutte/coup/spawn_6
