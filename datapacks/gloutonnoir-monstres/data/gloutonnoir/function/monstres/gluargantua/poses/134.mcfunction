# Gluargantua, animation « idle », pose 26
scoreboard players set @s moteur.pose 135
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:16,transformation:{translation:[-0.1751f,-3.19134f,0.0674f],left_rotation:[0.0013f,0.0001f,-0.0498f,0.9988f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.0582f,-2.87224f,1.3287f],left_rotation:[0.216f,-0.1126f,0.0477f,0.9687f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.0749f,-2.81554f,1.2229f],left_rotation:[0.2806f,0.1318f,-0.0623f,0.9487f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.7401f,0.65166f,1.7141f],left_rotation:[-0.1182f,-0.0936f,-0.2286f,0.9618f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
