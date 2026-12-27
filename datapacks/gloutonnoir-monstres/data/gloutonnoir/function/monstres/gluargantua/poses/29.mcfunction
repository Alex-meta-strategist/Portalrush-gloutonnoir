# Gluargantua, animation « avale », pose 29
scoreboard players set @s moteur.pose 30
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1693f,-3.2768f,0.1066f],left_rotation:[-0.0454f,0.0933f,-0.0049f,0.9946f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-2.1737f,1.0011f],left_rotation:[-0.1406f,0f,0f,0.9901f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0223f,-2.1962f,1.0715f],left_rotation:[-0.0612f,-0.1252f,-0.1468f,0.9793f],scale:[1.076f,1.076f,1.076f],right_rotation:[0f,0f,0f,1f]}}
