$execute if block ~ ~ ~ #minecraft:candles[lit=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".candle.lit set value "false"
$execute if block ~ ~ ~ #minecraft:candles[lit=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".candle.lit set value "true"

$execute if block ~ ~ ~ #minecraft:candles[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".candle.waterlogged set value "false"
$execute if block ~ ~ ~ #minecraft:candles[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".candle.waterlogged set value "true"

$execute if block ~ ~ ~ #minecraft:candles[candles=1] run data modify storage ts_stick:blockstatev4 players."$(UUID)".candle.candles set value "1"
$execute if block ~ ~ ~ #minecraft:candles[candles=2] run data modify storage ts_stick:blockstatev4 players."$(UUID)".candle.candles set value "2"
$execute if block ~ ~ ~ #minecraft:candles[candles=3] run data modify storage ts_stick:blockstatev4 players."$(UUID)".candle.candles set value "3"
$execute if block ~ ~ ~ #minecraft:candles[candles=4] run data modify storage ts_stick:blockstatev4 players."$(UUID)".candle.candles set value "4"

$function ts_stick:process/set_block/candle with storage ts_stick:blockstatev4 players."$(UUID)".candle