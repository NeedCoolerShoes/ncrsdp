item modify entity @s weapon.mainhand ncrs:utils/remove_1

execute at @s run loot spawn ~ ~ ~ loot ncrs:items/lucky_dip/rolling
execute at @s as @e[type=item,distance=..1,nbt={Item:{components:{"minecraft:custom_data":{ncrs:{lucky_dip: {roll: {}}}}}}}] run function ncrs:items/lucky_dip/roll/replace/multiple/as_item