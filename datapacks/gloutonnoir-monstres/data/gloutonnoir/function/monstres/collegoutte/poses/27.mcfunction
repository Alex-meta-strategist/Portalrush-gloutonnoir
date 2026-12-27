# Collegoutte, animation « idle », pose 2
scoreboard players set @s moteur.pose 28
scoreboard players add @s moteur.suite 10
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:18,transformation:{translation:[0.0033f,-0.70642f,0f],left_rotation:[0f,0f,-0.0039f,1f],scale:[1.0125f,0.9775f,1.0125f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:18,transformation:{translation:[0.0089f,-0.21012f,-0.0309f],left_rotation:[-0.0298f,-0.0024f,-0.0127f,0.9995f],scale:[1.0125f,0.9776f,1.0124f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:16,transformation:{translation:[0.0217f,-0.04722f,-0.0229f],left_rotation:[0.1496f,-0.0067f,-0.0254f,0.9884f],scale:[1.0216f,0.964f,1.0161f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{translation:[-0.0242f,-0.80372f,-0.021f],left_rotation:[0.0111f,-0.2071f,0.0365f,0.9776f],scale:[1.0161f,0.9768f,1.0163f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:18,transformation:{translation:[0.0278f,-0.81992f,0.462f],left_rotation:[0f,0f,-0.0039f,1f],scale:[1.0125f,0.9775f,1.0125f],right_rotation:[0f,0f,0f,1f]}}
