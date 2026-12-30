# Crachecolle, animation « death », pose 4
scoreboard players set @s moteur.pose 36
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.1667f,-0.00714f,-0.1766f],left_rotation:[-0.5559f,0.0516f,-0.234f,0.796f],scale:[0.9855f,0.9621f,1.0623f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.4929f,-0.16814f,-0.1494f],left_rotation:[-0.5639f,0.0563f,-0.2271f,0.792f],scale:[0.9848f,0.9611f,1.0641f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.703 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
