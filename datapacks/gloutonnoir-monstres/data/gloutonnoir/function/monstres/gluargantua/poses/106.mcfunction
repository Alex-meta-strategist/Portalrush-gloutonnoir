# Gluargantua, animation « division », pose 20
scoreboard players set @s moteur.pose 107
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.1431f,-3.22432f,0.0609f],left_rotation:[0f,0f,0.0498f,0.9988f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.5104f,-3.39182f,-1.4522f],left_rotation:[-0.0356f,0.0977f,0.0526f,0.9932f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.701f,-3.06722f,-2.7218f],left_rotation:[-0.0478f,-0.0629f,0.0276f,0.9965f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.729f,0.63218f,1.4273f],left_rotation:[-0.2531f,-0.0463f,0.1548f,0.9539f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7248f,0.63098f,1.423f],left_rotation:[-0.2569f,0.0473f,-0.1517f,0.9533f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0139f,-2.25702f,1.1295f],left_rotation:[-0.023f,0.1636f,-0.1373f,0.9767f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
