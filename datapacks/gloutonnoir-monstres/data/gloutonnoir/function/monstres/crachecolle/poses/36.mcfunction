# Crachecolle, animation « death », pose 5
scoreboard players set @s moteur.pose 37
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.0492f,-0.84223f,0.3438f],left_rotation:[-0.157f,0.0207f,-0.1291f,0.9789f],scale:[1.0098f,1.0056f,0.9947f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.1743f,-0.45353f,0.3475f],left_rotation:[-0.2536f,0.0291f,-0.1976f,0.9465f],scale:[1.0095f,1.0039f,0.9967f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.1664f,-0.46153f,0.4386f],left_rotation:[-0.2536f,0.0291f,-0.1976f,0.9465f],scale:[1.3493f,1.3418f,1.3322f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.2188f,-0.30153f,0.7479f],left_rotation:[-0.2536f,0.0291f,-0.1976f,0.9465f],scale:[1.0095f,1.0039f,0.9967f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.1707f,-0.04453f,0.0372f],left_rotation:[-0.5271f,0.0815f,-0.1999f,0.8219f],scale:[1.0093f,0.9961f,1.0046f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.5119f,-0.18803f,0.0535f],left_rotation:[-0.5267f,0.0852f,-0.1867f,0.8249f],scale:[1.0094f,0.996f,1.0046f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.703 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
