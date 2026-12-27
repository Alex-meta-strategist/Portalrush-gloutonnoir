# Collegoutte, animation « idle », pose 6
scoreboard players set @s moteur.pose 32
scoreboard players add @s moteur.suite 8
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0399f,-0.73338f,-0.0016f],left_rotation:[-0.0483f,0.1866f,-0.0018f,0.9812f],scale:[0.9801f,1.0411f,0.9805f],right_rotation:[0f,0f,0f,1f]}}
