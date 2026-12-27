# Digérouille, animation « idle », pose 12
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.5173f,-1.37439f,0.3652f],left_rotation:[-0.2489f,-0.0423f,0.0957f,0.9629f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
