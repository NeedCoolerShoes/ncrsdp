data remove storage ncrs:items/lucky_dip/roll data
data remove storage ncrs:items/lucky_dip/roll temp

data modify storage ncrs:items/lucky_dip/roll data set from entity @s SelectedItem.components."minecraft:custom_data".ncrs.lucky_dip

execute store result storage ncrs:items/lucky_dip/roll data.roll.started_at int 1 run time query gametime
execute if predicate ncrs:utils/player/is_sneaking run data modify storage ncrs:items/lucky_dip/roll data.roll.started_at set compute default integer {type:"minecraft:sub",left:{type:"minecraft:storage",storage:"ncrs:items/lucky_dip/roll",path:"data.roll.started_at"},right:"ncrs:items/lucky_dip/roll/duration"}

function ncrs:items/lucky_dip/roll/pool.macro with storage ncrs:items/lucky_dip/roll data

execute store result storage ncrs:items/lucky_dip/roll temp.pool_size int 1 run data get storage ncrs:api/lucky_dip pool
data modify storage ncrs:items/lucky_dip/roll temp.index set compute default integer {type:"minecraft:uniform",min:0,max:{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"ncrs:items/lucky_dip/roll",path:"temp.pool_size",fallback:0},right:1}}

function ncrs:items/lucky_dip/roll/select.macro with storage ncrs:items/lucky_dip/roll temp

playsound minecraft:item.bundle.drop_contents player @s

execute if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:equipment":{mainhand:{count:{min:2}}}}} run return run function ncrs:items/lucky_dip/roll/replace/multiple
function ncrs:items/lucky_dip/roll/replace/single