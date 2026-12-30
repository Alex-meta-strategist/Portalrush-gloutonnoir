# Collegoutte, animation « death », pose 9
scoreboard players set @s moteur.pose 20
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.0017f,-0.4078f],left_rotation:[-0.4462f,0f,0f,0.8949f],scale:[1.815f,1.2029f,0.7371f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.431 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
