# Digérouille, animation « idle », pose 7
scoreboard players set @s moteur.pose 46
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.6079f,-1.69114f,0.7036f],left_rotation:[-0.3686f,-0.0313f,0.102f,0.9234f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
