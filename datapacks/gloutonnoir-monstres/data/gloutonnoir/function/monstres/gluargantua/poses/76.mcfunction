# Gluargantua, animation « death », pose 36
scoreboard players set @s moteur.pose 77
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0252f,-1.81293f,1.0669f],left_rotation:[-0.1335f,0.9502f,0.0392f,-0.279f],scale:[1.4765f,1.4765f,1.4765f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
