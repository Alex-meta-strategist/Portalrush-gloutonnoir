# Crachecolle, animation « claque », pose 6
scoreboard players set @s moteur.pose 7
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.21743f,0.3632f],left_rotation:[-0.2874f,0f,0f,0.9578f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1875f,-0.01013f,-0.336f],left_rotation:[-0.4954f,0f,0f,0.8687f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1875f,-0.01013f,-0.336f],left_rotation:[-0.4954f,0f,0f,0.8687f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
