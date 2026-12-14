$execute if block ~ ~ ~ #ts_stick:supported_blocks[candles=1] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "candles=1"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[candles=2] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "candles=2"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[candles=3] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "candles=3"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[candles=4] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "candles=4"

