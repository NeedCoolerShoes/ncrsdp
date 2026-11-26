execute unless items entity @s ncrs:items/lucky_dip/roll_iterate * run return -1

item replace entity 6de1b597-3a04-4a3e-9f9f-41fec22a506b container.0 from entity @s ncrs:items/lucky_dip/single_roll_iterate

function ncrs:items/lucky_dip/roll/tick/check

# item replace entity @s ncrs:items/lucky_dip/single_roll_iterate from entity 6de1b597-3a04-4a3e-9f9f-41fec22a506b container.0
function ncrs:items/lucky_dip/roll/tick/set_components.macro with entity 6de1b597-3a04-4a3e-9f9f-41fec22a506b item

function ncrs:items/lucky_dip/roll/tick/iterate