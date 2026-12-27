# Collegoutte, animation « pounce_prepare », pose 3
scoreboard players set @s moteur.pose 62
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.88998f,-0.0012f],left_rotation:[-0.0025f,0f,0f,1f],scale:[1.35f,0.55f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.62758f,-0.1028f],left_rotation:[-0.3031f,0f,0f,0.9529f],scale:[1.35f,0.8132f,1.0868f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.53658f,-0.1304f],left_rotation:[0.1882f,0f,0f,0.9821f],scale:[1.35f,0.6614f,1.2386f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0436f,-0.92608f,-0.0128f],left_rotation:[-0.0025f,0f,0f,1f],scale:[1.35f,0.55f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.95388f,0.6151f],left_rotation:[-0.0025f,0f,0f,1f],scale:[1.35f,0.55f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
