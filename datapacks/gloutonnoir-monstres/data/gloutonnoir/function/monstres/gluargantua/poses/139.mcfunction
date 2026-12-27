# Gluargantua, animation « idle », pose 31
scoreboard players set @s moteur.pose 140
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.3679f,-3.31739f,-4.3658f],left_rotation:[0.0308f,0.0613f,-0.0042f,0.9976f],scale:[0.9898f,1.0196f,0.9805f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.086f,-2.82079f,1.0692f],left_rotation:[0.3782f,-0.1534f,0.0808f,0.9093f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.9708f,-2.79499f,1.2678f],left_rotation:[0.4153f,0.0555f,-0.0431f,0.907f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
