# Digérouille, animation « swing », pose 16
scoreboard players set @s moteur.pose 69
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5372f,-1.44891f,0.2603f],left_rotation:[-0.2422f,0.026f,-0.0367f,0.9692f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5208f,-1.55901f,0.8545f],left_rotation:[-0.0703f,0.0192f,-0.0407f,0.9965f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.1625f,-2.08431f,0.0375f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
