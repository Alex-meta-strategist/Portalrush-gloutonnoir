# Digérouille, animation « idle », pose 11
scoreboard players set @s moteur.pose 50
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.5407f,-1.4837f,0.2253f],left_rotation:[-0.1983f,0.025f,-0.0378f,0.9791f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.5962f,-1.804f,0.5962f],left_rotation:[-0.215f,-0.041f,0.0885f,0.9717f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
