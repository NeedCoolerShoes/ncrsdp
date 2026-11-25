data remove storage ncrs:items/lucky_dip/roll data
data remove storage ncrs:items/lucky_dip/roll temp

data modify storage ncrs:items/lucky_dip/roll data set from entity 6de1b597-3a04-4a3e-9f9f-41fec22a506b item.components."minecraft:custom_data".ncrs.lucky_dip

function ncrs:items/lucky_dip/roll/pool.macro with storage ncrs:items/lucky_dip/roll data

execute if predicate ncrs:items/lucky_dip/roll/completed run return run function ncrs:items/lucky_dip/roll/tick/completed/init

function ncrs:items/lucky_dip/roll/tick/ticking/init
