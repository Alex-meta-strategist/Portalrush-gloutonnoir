# Collegoutte, animation « pounce_prepare », pose 4
scoreboard players set @s moteur.pose 63
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.54937f,-0.2809f],left_rotation:[-0.3312f,0f,0f,0.9436f],scale:[1.35f,0.8585f,1.0415f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
