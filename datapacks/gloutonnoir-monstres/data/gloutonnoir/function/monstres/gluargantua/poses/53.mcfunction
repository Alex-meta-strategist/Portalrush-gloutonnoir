# Gluargantua, animation « death », pose 13
scoreboard players set @s moteur.pose 54
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.25f,-3.98566f,-5.5f],left_rotation:[-0.0001f,0.0089f,0.0074f,0.9999f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2878f,-0.12196f,0.0947f],left_rotation:[-0.3374f,0.0806f,0.0983f,0.9327f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1276f,-1.27906f,1.274f],left_rotation:[-0.0327f,0.107f,0.0686f,0.9914f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7052f,0.48334f,-0.5114f],left_rotation:[-0.4839f,-0.1199f,-0.1466f,0.8544f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7304f,0.48824f,-0.5103f],left_rotation:[-0.3787f,-0.1896f,-0.4712f,0.7737f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
