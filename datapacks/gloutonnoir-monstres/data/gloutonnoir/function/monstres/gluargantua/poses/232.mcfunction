# Gluargantua, animation « toupie », pose 17
scoreboard players set @s moteur.pose 233
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.7612f,0.66155f,1.5058f],left_rotation:[0.1849f,0.0322f,-0.174f,-0.9667f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7121f,0.66825f,1.4424f],left_rotation:[0.2341f,-0.0456f,0.1337f,-0.9619f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
