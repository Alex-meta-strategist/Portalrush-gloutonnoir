# Digérouille, animation « walk », pose 6
scoreboard players set @s moteur.pose 76
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.1639f,-2.07244f,0.3477f],left_rotation:[-0.0677f,-0.0008f,0.0003f,0.9977f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
