$execute if block ~ ~ ~ #ts_stick:ts_lanterns[waterlogged=false] run data merge storage ts_stick:blockstatev4 {players:{"$(UUID)":{lanterns:{waterlogged:"false"}}}}
$execute if block ~ ~ ~ #ts_stick:ts_lanterns[waterlogged=true] run data merge storage ts_stick:blockstatev4 {players:{"$(UUID)":{lanterns:{waterlogged:"true"}}}}
$execute if block ~ ~ ~ #ts_stick:ts_lanterns[hanging=true] run data merge storage ts_stick:blockstatev4 {players:{"$(UUID)":{lanterns:{hanging:"false"}}}}
$execute if block ~ ~ ~ #ts_stick:ts_lanterns[hanging=false] run data merge storage ts_stick:blockstatev4 {players:{"$(UUID)":{lanterns:{hanging:"true"}}}}


$function ts_stick:process/set_block/lanterns with storage ts_stick:blockstatev4 players."$(UUID)".lanterns