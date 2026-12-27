# Digérouille, animation « idle », pose 10
scoreboard players set @s moteur.pose 49
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.5279f,-1.64611f,0.808f],left_rotation:[-0.0257f,0.0181f,-0.0414f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
