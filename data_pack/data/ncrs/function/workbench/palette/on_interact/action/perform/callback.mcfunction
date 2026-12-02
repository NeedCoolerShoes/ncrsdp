data modify storage ncrs:api/workbench/palette callback.pigment set from storage ncrs:workbench/palette pigment

execute at @s on target run function ncrs:workbench/palette/on_interact/action/perform/callback.macro with entity @s SelectedItem.components."minecraft:custom_data".ncrs.palette