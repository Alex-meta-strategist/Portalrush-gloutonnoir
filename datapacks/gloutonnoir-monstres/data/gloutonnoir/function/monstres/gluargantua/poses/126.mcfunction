# Gluargantua, animation « idle », pose 18
scoreboard players set @s moteur.pose 127
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-0.4375f,-2.55542f,-1.5167f],left_rotation:[0.0027f,0f,0f,1f],scale:[1.0921f,1.0921f,1.0921f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-0.5f,-2.82132f,-4.5109f],left_rotation:[-0.0083f,0f,0f,1f],scale:[0.9946f,1.0108f,0.9892f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.9436f,-2.82432f,1.385f],left_rotation:[0.2434f,-0.0362f,0.031f,0.9687f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[1.5535f,-1.47722f,2.3334f],left_rotation:[0.002f,0.0763f,-0.0027f,0.9971f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.5473f,0.78048f,1.639f],left_rotation:[-0.1034f,0.0725f,0.171f,0.9771f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
