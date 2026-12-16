scoreboard players reset @s copy_mode

execute if items entity @s weapon.mainhand stick[custom_data~{is_copy_mode:false}] run return run function ts_stick:copy_mode/tool/set_copy_mode with entity @s
execute if items entity @s weapon.mainhand stick[custom_data~{is_copy_mode:true}] run return run function ts_stick:copy_mode/tool/set_default