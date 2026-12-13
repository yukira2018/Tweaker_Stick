function ts_stick:process/block_id with entity @s
$data modify storage ts_stick:pack_data players."$(UUID)".lanterns.id set from storage ts_stick:pack_data players."$(UUID)".temp.id

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute if block ~ ~ ~ #ts_stick:ts_lanterns[waterlogged=false] run data merge storage ts_stick:pack_data {players:{"$(UUID)":{lanterns:{waterlogged:"false"}}}}
$execute if block ~ ~ ~ #ts_stick:ts_lanterns[waterlogged=true] run data merge storage ts_stick:pack_data {players:{"$(UUID)":{lanterns:{waterlogged:"true"}}}}
$execute if block ~ ~ ~ #ts_stick:ts_lanterns[hanging=true] run data merge storage ts_stick:pack_data {players:{"$(UUID)":{lanterns:{hanging:"false"}}}}
$execute if block ~ ~ ~ #ts_stick:ts_lanterns[hanging=false] run data merge storage ts_stick:pack_data {players:{"$(UUID)":{lanterns:{hanging:"true"}}}}


$function ts_stick:process/set_block/lanterns with storage ts_stick:pack_data players."$(UUID)".lanterns