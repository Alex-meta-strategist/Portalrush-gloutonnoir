# Gluargantua, animation « idle », pose 13
scoreboard players set @s moteur.pose 122
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:16,transformation:{translation:[-0.1496f,-3.19107f,0.1559f],left_rotation:[-0.0296f,0.0768f,0.048f,0.9954f],scale:[0.9916f,1.0241f,0.976f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-0.75f,-2.64097f,-3.0146f],left_rotation:[0.0028f,0f,0f,1f],scale:[1.0084f,1.0084f,1.0084f],right_rotation:[0f,0f,0f,1f]}}
