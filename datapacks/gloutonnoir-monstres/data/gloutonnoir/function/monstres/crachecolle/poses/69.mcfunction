# Crachecolle, animation « walk », pose 5
scoreboard players set @s moteur.pose 70
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.2391f,0.0713f,0.5377f],left_rotation:[-0.0981f,-0.0041f,0.0391f,0.9944f],scale:[1.0499f,1.024f,0.8761f],right_rotation:[0f,0f,0f,1f]}}
