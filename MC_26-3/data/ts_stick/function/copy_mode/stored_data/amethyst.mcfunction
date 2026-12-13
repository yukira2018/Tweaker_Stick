#get_data
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set value down
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set value up
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set value east
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set value west
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set value north
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set value south

$execute if block ~ ~ ~ #ts_stick:ts_amethyst[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.waterlogged set value "false"
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.waterlogged set value "true"


$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".amethyst.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing


#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=up] if data storage ts_stick:blockstatev4 players."$(UUID)".amethyst{recent_state:"up"} run return run function ts_stick:process/data_cycle/amethyst with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=down] if data storage ts_stick:blockstatev4 players."$(UUID)".amethyst{recent_state:"down"} run return run function ts_stick:process/data_cycle/amethyst with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".amethyst{recent_state:"north"} run return run function ts_stick:process/data_cycle/amethyst with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".amethyst{recent_state:"east"} run return run function ts_stick:process/data_cycle/amethyst with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".amethyst{recent_state:"south"} run return run function ts_stick:process/data_cycle/amethyst with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".amethyst{recent_state:"west"} run return run function ts_stick:process/data_cycle/amethyst with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set from storage ts_stick:blockstatev4 players."$(UUID)".amethyst.recent_state

$function ts_stick:process/set_block/amethyst with storage ts_stick:blockstatev4 players."$(UUID)".amethyst