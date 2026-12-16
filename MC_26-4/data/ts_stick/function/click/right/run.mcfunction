swing @s
advancement revoke @s only ts_stick:right_click
#tellraw @a "right_click"

execute if items entity @s weapon.mainhand stick[custom_data~{is_copy_mode:false}] run return run function ts_stick:click/right/set_interaction with entity @s
execute if items entity @s weapon.mainhand stick[custom_data~{is_copy_mode:true}] run return run function ts_stick:click/right/set_mark_copy_mode with entity @s
