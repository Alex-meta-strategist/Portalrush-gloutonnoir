# Collegoutte, animation « death », pose 4
scoreboard players set @s moteur.pose 15
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.90195f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.52f,0.465f,1.52f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.66395f,-0.0191f],left_rotation:[0.0654f,0f,0f,0.9979f],scale:[1.52f,0.483f,1.502f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.57995f,0.0618f],left_rotation:[0.279f,0f,0f,0.9603f],scale:[1.52f,0.768f,1.217f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.049f,-0.95555f,-0.0133f],left_rotation:[0f,0f,0f,1f],scale:[1.52f,0.465f,1.52f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.94845f,0.6948f],left_rotation:[0f,0f,0f,1f],scale:[1.824f,0.3022f,1.5884f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.431 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
