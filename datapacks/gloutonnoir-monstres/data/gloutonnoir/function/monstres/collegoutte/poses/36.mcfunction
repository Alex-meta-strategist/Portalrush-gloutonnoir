# Collegoutte, animation « idle », pose 11
scoreboard players set @s moteur.pose 37
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.0287f,-0.73773f,-0.0012f],left_rotation:[0.0663f,-0.002f,-0.0307f,0.9973f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
