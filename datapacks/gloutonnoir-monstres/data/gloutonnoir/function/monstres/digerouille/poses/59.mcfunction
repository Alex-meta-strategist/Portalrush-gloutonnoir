# Digérouille, animation « swing », pose 7
scoreboard players set @s moteur.pose 60
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1811f,-1.0354f,-0.2303f],left_rotation:[0.1212f,-0.5645f,0.1158f,0.8082f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5522f,-0.8502f,-0.4825f],left_rotation:[-0.0609f,-0.349f,-0.6984f,0.6219f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0655f,-0.7583f,-0.5649f],left_rotation:[-0.238f,-0.1322f,-0.7694f,0.5778f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.3245f,-0.4251f,-0.1308f],left_rotation:[-0.134f,-0.2638f,-0.7348f,0.6104f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5244f,-1.2572f,0.5186f],left_rotation:[-0.4618f,-0.4149f,-0.3649f,0.6938f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9859f,-1.3625f,0.615f],left_rotation:[-0.4121f,-0.478f,-0.572f,0.5241f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
