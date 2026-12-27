# Crachecolle, animation « crache », pose 12
scoreboard players set @s moteur.pose 27
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1875f,-0.05163f,1.046f],left_rotation:[0.3395f,0f,0f,0.9406f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1875f,-0.05163f,1.046f],left_rotation:[0.3395f,0f,0f,0.9406f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.045f,-0.18353f,-0.1407f],left_rotation:[0.0439f,-0.0027f,-0.061f,0.9972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
