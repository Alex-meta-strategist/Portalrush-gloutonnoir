# Digérouille, animation « idle », pose 4
scoreboard players set @s moteur.pose 43
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.5384f,-1.35707f,0.3814f],left_rotation:[-0.2687f,-0.0413f,0.1045f,0.9566f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.6171f,-1.78987f,0.6108f],left_rotation:[-0.2112f,-0.0389f,0.092f,0.9723f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
