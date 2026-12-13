function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/lit with entity @s
function ts_stick:process/block_states/candles with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".candle.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".candle.lit set from storage ts_stick:pack_data players."$(UUID)".temp.lit
$data modify storage ts_stick:pack_data players."$(UUID)".candle.candles set from storage ts_stick:pack_data players."$(UUID)".temp.candles
$data modify storage ts_stick:pack_data players."$(UUID)".candle.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute if block ~ ~ ~ #minecraft:candles[lit=true] run data modify storage ts_stick:pack_data players."$(UUID)".candle.lit set value "false"
$execute if block ~ ~ ~ #minecraft:candles[lit=false] run data modify storage ts_stick:pack_data players."$(UUID)".candle.lit set value "true"


$function ts_stick:process/set_block/candle with storage ts_stick:pack_data players."$(UUID)".candle