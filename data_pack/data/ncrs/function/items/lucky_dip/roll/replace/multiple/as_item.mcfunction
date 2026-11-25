data modify storage ncrs:items/lucky_dip/roll temp.index set compute default integer {type:"minecraft:uniform",min:0,max:{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"ncrs:items/lucky_dip/roll",path:"temp.pool_size",fallback:0},right:1}}

function ncrs:items/lucky_dip/roll/select.macro with storage ncrs:items/lucky_dip/roll temp

data modify entity @s PickupDelay set value 0
data modify entity @s Item.components."minecraft:item_model" set from storage ncrs:items/lucky_dip/roll data.roll.cosmetic.model