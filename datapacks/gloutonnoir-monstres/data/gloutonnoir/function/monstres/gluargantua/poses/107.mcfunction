# Gluargantua, animation « division », pose 21
scoreboard players set @s moteur.pose 108
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.3583f,-3.23821f,-4.2716f],left_rotation:[-0.0497f,-0.0614f,-0.0031f,0.9969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.27241f,2.5316f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.1562f,-1.52861f,2.7316f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[1.1562f,-1.52861f,2.7316f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.7498f,0.66369f,1.5021f],left_rotation:[-0.1878f,-0.0338f,0.1645f,0.9677f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.7456f,0.66489f,1.5014f],left_rotation:[-0.1883f,0.0344f,-0.1611f,0.9682f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
