$data modify storage ts_stick:pack_data players."$(UUID)".temp.UUID set value "$(UUID)"

$function ts_stick:process/data_replacer/checks with storage ts_stick:pack_data players."$(UUID)".temp