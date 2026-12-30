# Gluargantua, animation « death », pose 31
scoreboard players set @s moteur.pose 72
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-3.87448f,1.1249f],left_rotation:[0.0534f,0f,0f,0.9986f],scale:[1.6f,0.4606f,1.1594f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.2042f,-1.68288f,1.8756f],left_rotation:[0.0263f,-0.0107f,0.2239f,0.9742f],scale:[1.3469f,1.0247f,1.195f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[1.2076f,-1.68418f,1.8768f],left_rotation:[0.0268f,0.0104f,-0.226f,0.9737f],scale:[1.3453f,1.0257f,1.1957f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0329f,-2.31878f,1.1808f],left_rotation:[0.0295f,-0.2098f,-0.136f,0.9678f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
