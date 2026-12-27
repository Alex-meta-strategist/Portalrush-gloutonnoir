# Collegoutte, animation « bisou », pose 9
scoreboard players set @s moteur.pose 10
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,-0.1238f,0.1821f],left_rotation:[0.749f,0f,0f,0.6626f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
