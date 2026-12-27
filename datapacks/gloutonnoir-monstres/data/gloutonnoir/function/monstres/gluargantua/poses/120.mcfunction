# Gluargantua, animation « idle », pose 12
scoreboard players set @s moteur.pose 121
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.9989f,-2.75968f,1.1308f],left_rotation:[0.4568f,-0.0777f,0.0574f,0.8843f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.6173f,0.67282f,1.7706f],left_rotation:[-0.0796f,0.1097f,0.2152f,0.9671f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.9161f,0.75072f,1.3068f],left_rotation:[-0.1383f,0.1591f,-0.1401f,0.9674f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
