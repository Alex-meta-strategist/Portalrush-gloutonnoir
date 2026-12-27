# Collegoutte, animation « idle », pose 10
scoreboard players set @s moteur.pose 36
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{translation:[-0.03f,-0.80344f,0.4562f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
