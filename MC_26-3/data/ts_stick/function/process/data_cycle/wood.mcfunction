$execute if block ~ ~ ~ #ts_stick:wood[axis=x] run data modify storage ts_stick:pack_data players."$(UUID)".wood.axis set value y
$execute if block ~ ~ ~ #ts_stick:wood[axis=y] run data modify storage ts_stick:pack_data players."$(UUID)".wood.axis set value z
$execute if block ~ ~ ~ #ts_stick:wood[axis=z] run data modify storage ts_stick:pack_data players."$(UUID)".wood.axis set value x

$data modify storage ts_stick:pack_data players."$(UUID)".wood.recent_state set from storage ts_stick:pack_data players."$(UUID)".wood.axis

$function ts_stick:process/set_block/wood with storage ts_stick:pack_data players."$(UUID)".wood
