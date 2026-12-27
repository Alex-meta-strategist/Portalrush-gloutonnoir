# Digérouille, animation « idle », pose 6
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-0.4734f,-1.49055f,0.9043f],left_rotation:[-0.1149f,0.0311f,-0.0351f,0.9923f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
