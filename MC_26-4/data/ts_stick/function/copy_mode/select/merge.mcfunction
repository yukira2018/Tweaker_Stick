execute unless data storage ts_stick:pack_data players."$(UUID)".temp.obj9 run return run \
    data modify storage ts_stick:pack_data players."$(UUID)".clipboard.blockstate set value \
        "$(obj0),$(obj1),$(obj2),$(obj3),$(obj4),$(obj5),$(obj6),$(obj7),$(obj)"
