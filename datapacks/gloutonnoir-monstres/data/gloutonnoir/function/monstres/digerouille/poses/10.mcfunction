# Digérouille, animation « attack », pose 10
scoreboard players set @s moteur.pose 11
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.4747f,-0.96409f,0.1854f],left_rotation:[0.0859f,0.0766f,0.125f,0.9855f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6052f,-1.77309f,-0.4642f],left_rotation:[0.6166f,0.1931f,0.0974f,0.757f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
