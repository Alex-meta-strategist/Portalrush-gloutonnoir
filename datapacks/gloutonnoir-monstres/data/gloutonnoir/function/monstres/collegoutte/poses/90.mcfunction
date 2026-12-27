# Collegoutte, animation « walk », pose 9
scoreboard players set @s moteur.pose 83
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.78828f,-0.0115f],left_rotation:[-0.0168f,0f,0f,0.9999f],scale:[1.12f,0.79f,1.12f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.40268f,-0.0927f],left_rotation:[-0.2234f,0f,0f,0.9747f],scale:[1.12f,0.8441f,1.0659f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.27438f,-0.0744f],left_rotation:[0.3105f,0f,0f,0.9506f],scale:[1.12f,0.9157f,0.9943f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0361f,-0.89918f,0.0045f],left_rotation:[0.1571f,0f,0f,0.9876f],scale:[1.12f,0.8286f,1.0814f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.86728f,0.5024f],left_rotation:[-0.0168f,0f,0f,0.9999f],scale:[1.12f,0.79f,1.12f],right_rotation:[0f,0f,0f,1f]}}
