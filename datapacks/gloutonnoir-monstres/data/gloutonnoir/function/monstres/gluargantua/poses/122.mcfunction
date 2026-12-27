# Gluargantua, animation « idle », pose 14
scoreboard players set @s moteur.pose 123
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:16,transformation:{translation:[-0.6985f,-3.00716f,-2.6964f],left_rotation:[-0.0368f,-0.1016f,-0.0251f,0.9938f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.9608f,-2.86406f,1.3747f],left_rotation:[0.2232f,-0.046f,0.0291f,0.9733f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.1027f,-2.84546f,1.0711f],left_rotation:[0.2959f,0.1573f,-0.0677f,0.9397f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[1.5916f,-1.47046f,2.2876f],left_rotation:[0.0129f,0.091f,0.0205f,0.9956f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
