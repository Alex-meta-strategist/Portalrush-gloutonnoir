# Digérouille, animation « walk », pose 8
scoreboard players set @s moteur.pose 78
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.5157f,-0.96262f,0.2036f],left_rotation:[0.0776f,0.0291f,-0.0415f,0.9957f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5884f,-1.90092f,0.4852f],left_rotation:[0.1617f,-0.0191f,-0.0357f,0.986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.4031f,-0.90362f,0.2292f],left_rotation:[-0.0262f,-0.0234f,0.1f,0.9944f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4229f,-1.59852f,1.0928f],left_rotation:[-0.585f,-0.0991f,0.068f,0.8021f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1626f,-2.08892f,0.0599f],left_rotation:[0.0065f,0.0001f,0.0001f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
