# Gluargantua, animation « death », pose 33
scoreboard players set @s moteur.pose 74
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-5.20076f,2.8056f],left_rotation:[-0.0175f,0f,0f,0.9998f],scale:[1.68f,0.7564f,1.0476f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.3621f,-3.18636f,0.2528f],left_rotation:[-0.4507f,-0.0884f,0.335f,0.8227f],scale:[1.3462f,1.5356f,0.3382f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[1.3608f,-3.18576f,0.2521f],left_rotation:[-0.4506f,0.0884f,-0.334f,0.8232f],scale:[1.3468f,1.5363f,0.3369f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
