# Collegoutte, animation « pounce_air », pose 5
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.59985f,0.2285f],left_rotation:[0.225f,0f,0f,0.9744f],scale:[0.91f,1.2f,0.91f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.04015f,0.4732f],left_rotation:[0.2095f,0f,0f,0.9778f],scale:[0.91f,1.1997f,0.9103f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,0.17975f,0.5485f],left_rotation:[0.1802f,0f,0f,0.9836f],scale:[0.91f,1.1976f,0.9124f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.93575f,0.5323f],left_rotation:[0.225f,0f,0f,0.9744f],scale:[1.183f,1.56f,1.183f],right_rotation:[0f,0f,0f,1f]}}
function gloutonnoir:monstres/collegoutte/saut/air
