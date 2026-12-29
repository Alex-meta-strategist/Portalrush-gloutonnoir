# Gluargantua, animation « death », pose 38
scoreboard players set @s moteur.pose 79
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0397f,-1.60611f,1.1746f],left_rotation:[-0.0578f,0.4114f,-0.1266f,0.9008f],scale:[1.6667f,1.6667f,1.6667f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
