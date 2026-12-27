# Digérouille, animation « walk », pose 3
scoreboard players set @s moteur.pose 73
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.5366f,-1.49307f,0.0779f],left_rotation:[-0.0843f,0.001f,-0.0406f,0.9956f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.4689f,-1.54747f,0.9242f],left_rotation:[-0.0986f,0.0334f,-0.0363f,0.9939f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.4802f,-1.33277f,0.6064f],left_rotation:[-0.3958f,-0.0922f,0.0714f,0.9109f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.6334f,-1.83067f,0.4435f],left_rotation:[0.2925f,0.0076f,0.1019f,0.9508f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.159f,-1.80477f,0.1146f],left_rotation:[0.5326f,-0.0212f,-0.0304f,0.8456f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1647f,-1.92517f,0.1973f],left_rotation:[-0.0105f,-0.0009f,-0.0025f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
