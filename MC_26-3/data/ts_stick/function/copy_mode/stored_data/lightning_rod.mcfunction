#get data
$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set value up
$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set value down
$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set value north
$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set value east
$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set value south
$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set value west
$execute if block ~ ~ ~ #ts_stick:lightningrod[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.waterlogged set value "false"
$execute if block ~ ~ ~ #ts_stick:lightningrod[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.waterlogged set value "true"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing

$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=up] if data storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod{recent_state:"up"} run return run \
    function ts_stick:process/data_cycle/lightning_rod with entity @s

$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=down] if data storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod{recent_state:"down"} run return run \
    function ts_stick:process/data_cycle/lightning_rod with entity @s

$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod{recent_state:"north"} run return run \
    function ts_stick:process/data_cycle/lightning_rod with entity @s

$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod{recent_state:"east"} run return run \
    function ts_stick:process/data_cycle/lightning_rod with entity @s

$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod{recent_state:"south"} run return run \
    function ts_stick:process/data_cycle/lightning_rod with entity @s

$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod{recent_state:"west"} run return run \
    function ts_stick:process/data_cycle/lightning_rod with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set from storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.recent_state

$function ts_stick:process/set_block/lightning_rod with storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod