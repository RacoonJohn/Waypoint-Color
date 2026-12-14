
scoreboard players reset @s waypoint_color

execute unless items entity @s weapon.* *[dyed_color] run return run tellraw @s {text:"No dyed item reference",color:red}

execute if items entity @s weapon.mainhand *[dyed_color] run data modify storage waypoint_dyed:tmp color set from entity @s SelectedItem.components."minecraft:dyed_color"

execute unless items entity @s weapon.mainhand *[dyed_color] if items entity @s weapon.offhand *[dyed_color] run data modify storage waypoint_dyed:tmp color set from entity @s equipment.offhand.components."minecraft:dyed_color"


function #bs.color:int_to_hex with storage waypoint_dyed:tmp

data modify storage waypoint_dyed:tmp color set string storage bs:out color.int_to_hex 1
function waypoint_dyed:waypoint with storage waypoint_dyed:tmp

