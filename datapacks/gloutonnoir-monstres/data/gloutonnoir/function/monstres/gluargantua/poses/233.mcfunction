# Gluargantua, animation « toupie », pose 18
scoreboard players set @s moteur.pose 234
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.751f,0.64916f,1.4709f],left_rotation:[0.2147f,-0.038f,0.1686f,-0.9613f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.0139f,-2.25664f,1.1295f],left_rotation:[0.023f,-0.1636f,0.1373f,-0.9767f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
