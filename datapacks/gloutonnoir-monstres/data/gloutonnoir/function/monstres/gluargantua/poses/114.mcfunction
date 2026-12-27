# Gluargantua, animation « idle », pose 6
scoreboard players set @s moteur.pose 115
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{translation:[-0.75f,-2.56114f,-2.9332f],left_rotation:[0.0177f,0f,0f,0.9998f],scale:[1.0026f,1.0257f,0.991f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:16,transformation:{translation:[-0.6978f,-3.03564f,-2.6428f],left_rotation:[-0.0202f,-0.0304f,0.0404f,0.9985f],scale:[0.9952f,1.0144f,0.9855f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.11f,-2.92314f,1.1309f],left_rotation:[0.2787f,-0.159f,0.0584f,0.9453f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.8881f,0.59506f,1.7217f],left_rotation:[-0.101f,0.0119f,0.2221f,0.9697f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.6417f,0.72006f,1.6131f],left_rotation:[-0.1047f,0.0585f,-0.1236f,0.9851f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
