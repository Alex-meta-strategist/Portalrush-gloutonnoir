# Gluargantua, animation « death », pose 40
scoreboard players set @s moteur.pose 81
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0517f,-1.48139f,1.0879f],left_rotation:[0.1171f,-0.8331f,-0.0752f,0.5354f],scale:[1.784f,1.784f,1.784f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
