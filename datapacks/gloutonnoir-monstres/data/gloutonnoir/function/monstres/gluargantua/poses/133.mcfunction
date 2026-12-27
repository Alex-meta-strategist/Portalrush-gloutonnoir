# Gluargantua, animation « idle », pose 25
scoreboard players set @s moteur.pose 134
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{translation:[-0.3682f,-3.33865f,-4.3662f],left_rotation:[0.0384f,0.0853f,-0.0237f,0.9953f],scale:[0.9913f,1.0165f,0.9837f],right_rotation:[0f,0f,0f,1f]}}
