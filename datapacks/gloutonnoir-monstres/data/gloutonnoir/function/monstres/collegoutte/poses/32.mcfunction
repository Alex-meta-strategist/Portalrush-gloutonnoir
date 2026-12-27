# Collegoutte, animation « idle », pose 7
scoreboard players set @s moteur.pose 33
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{translation:[-0.0201f,-0.04517f,-0.0218f],left_rotation:[0.1514f,0.0065f,0.0246f,0.9881f],scale:[1.0199f,0.9655f,1.0146f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{translation:[-0.0329f,-0.80447f,0.0047f],left_rotation:[0.037f,0.1492f,-0.0462f,0.987f],scale:[1.026f,0.9546f,1.026f],right_rotation:[0f,0f,0f,1f]}}
