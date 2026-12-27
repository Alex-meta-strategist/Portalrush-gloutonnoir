# Collegoutte, animation « idle », pose 12
scoreboard players set @s moteur.pose 38
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0079f,0.00248f,-0.0199f],left_rotation:[0.1357f,0.0055f,0.0218f,0.9905f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
