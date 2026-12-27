# Crachecolle, animation « idle », pose 9
scoreboard players set @s moteur.pose 61
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:18,transformation:{translation:[-0.0206f,-0.46279f,0.5573f],left_rotation:[-0.0153f,-0.0876f,-0.0013f,0.996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:18,transformation:{translation:[-0.2185f,0.05221f,0.5947f],left_rotation:[-0.016f,-0.0876f,0.0001f,0.996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:18,transformation:{translation:[0.1526f,0.05231f,0.6583f],left_rotation:[-0.0195f,-0.0876f,-0.0029f,0.996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
