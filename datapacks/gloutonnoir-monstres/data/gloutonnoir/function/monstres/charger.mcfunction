# Au chargement : les barres de vie des chefs, et les compteurs des pouvoirs.
scoreboard objectives add gloutonnoir.monstres.fin dummy
scoreboard objectives add gloutonnoir.monstres.palier dummy
scoreboard players add #crachat moteur.var 0
scoreboard players add #avale moteur.var 0
bossbar add gloutonnoir:monstres/gluargantua {text:"Gluargantua",color:"gold",bold:true}
bossbar set gloutonnoir:monstres/gluargantua name ["",{text:"Gluargantua",color:"gold",bold:true},{text:" ",font:"affinites:icones",color:"white"}]
bossbar set gloutonnoir:monstres/gluargantua color red
bossbar set gloutonnoir:monstres/gluargantua style notched_10
bossbar set gloutonnoir:monstres/gluargantua max 1000
bossbar set gloutonnoir:monstres/gluargantua players
