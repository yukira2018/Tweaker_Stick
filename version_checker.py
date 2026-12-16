import os
import json

pack_path = os.path.expanduser(r"~\OneDrive\Documents\Datapack_dev\Tweaker_Stick\pack.mcmeta")

with open(pack_path,"r",encoding ="utf-8") as file:
    data = json.load(file)
    version = data["pack"]["description"][1]
