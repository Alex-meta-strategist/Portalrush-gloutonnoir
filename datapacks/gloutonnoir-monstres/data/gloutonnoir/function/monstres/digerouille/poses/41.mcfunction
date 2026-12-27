# Digérouille, animation « idle », pose 3
scoreboard players set @s moteur.pose 42
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-0.5216f,-1.64058f,0.8167f],left_rotation:[-0.0278f,0.0231f,-0.0445f,0.9984f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
