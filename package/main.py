from packager import Datapack

versions = [("1.21.6", "1.21.10"),("1.21.11", "26.3")]
bedwars = Datapack()
bedwars.setSrcDir("Bedwars/")
bedwars.setDescription("Bedwars in Vanilla Minecraft by JuNi & DM8AT")

extras = Datapack()
extras.setSrcDir("Bedwars_Extras/")
extras.setDescription("Additions to the bedwars datapack by JuNi & DM8AT")

for v_min, v_max in versions:
    # Bedwars main pack
    bedwars.setCompileVersion(v_min)
    bedwars.setPackVersion(v_min, v_max)
    bedwars.setOutFile('Bedwars_'+v_min+'.zip')
    bedwars.package()
    
    # extras pack
    extras.setCompileVersion(v_min)
    extras.setPackVersion(v_min, v_max)
    extras.setOutFile('Bedwars_Extras_'+v_min+'.zip')
    extras.package()