# Gluargantua, animation « walk », pose 3
scoreboard players set @s moteur.pose 238
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.75f,-1.985f,-3.1207f],left_rotation:[-0.0192f,0f,0f,0.9998f],scale:[0.9636f,1.0991f,0.9176f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.6866f,-2.5149f,-2.8241f],left_rotation:[-0.0245f,0.0573f,0.0487f,0.9969f],scale:[0.9563f,1.0887f,0.9106f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.5f,-2.4074f,-4.1473f],left_rotation:[0.0618f,0f,0f,0.9981f],scale:[0.9715f,1.0569f,0.9431f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.3667f,-2.8866f,-4.0077f],left_rotation:[0.0342f,-0.1033f,0.0385f,0.9933f],scale:[0.9712f,1.0559f,0.9445f],right_rotation:[0f,0f,0f,1f]}}
