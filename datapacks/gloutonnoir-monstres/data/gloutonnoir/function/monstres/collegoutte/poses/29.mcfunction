# Collegoutte, animation « idle », pose 4
scoreboard players set @s moteur.pose 30
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{translation:[-0.0224f,0.0457f,0.0184f],left_rotation:[0.2353f,0.0021f,0.0102f,0.9719f],scale:[0.98f,1.0288f,0.9929f],right_rotation:[0f,0f,0f,1f]}}
