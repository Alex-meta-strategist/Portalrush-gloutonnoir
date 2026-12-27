# Gluargantua, animation « idle », pose 4
scoreboard players set @s moteur.pose 113
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.9703f,-2.75636f,1.1767f],left_rotation:[0.5107f,0.0568f,-0.0456f,0.8567f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.151f,-0.32566f,1.7334f],left_rotation:[0.0109f,-0.031f,0.0284f,0.9991f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.0311f,-1.65466f,1.9834f],left_rotation:[0.0186f,-0.006f,0.0325f,0.9993f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.9988f,-1.52226f,2.8416f],left_rotation:[0.0113f,-0.0412f,0.0282f,0.9987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
