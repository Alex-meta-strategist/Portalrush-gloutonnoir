# Crachecolle, animation « idle », pose 7
scoreboard players set @s moteur.pose 59
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-0.0747f,-0.51201f,0.9813f],left_rotation:[-0.028f,-0.0675f,-0.0016f,0.9973f],scale:[1.0024f,0.9953f,1.0023f],right_rotation:[0f,0f,0f,1f]}}
