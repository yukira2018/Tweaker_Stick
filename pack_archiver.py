import os
import zipfile
import json

def pack_version():
    pack_path = os.path.expanduser(r"~\OneDrive\Documents\Datapack_dev\Tweaker_Stick\pack.mcmeta")

    with open(pack_path,"r",encoding ="utf-8") as file:
        data = json.load(file)
        version = data["pack"]["description"][1]
        mode = data["pack"]["description"][2]
        
        return version,mode

def file_archive(destination,source):
    
    with zipfile.ZipFile(destination, "w", zipfile.ZIP_DEFLATED) as zipf:

        for root, dirs, files in os.walk(source):

            # Exclude folders
            dirs[:] = [d for d in dirs if d not in exclude_folders]

            for file in files:
                if any(file.endswith(pythonfiles) for pythonfiles in exclude_files):
                    continue

                filepath = os.path.join(root, file)

                # Preserve folder structure inside ZIP
                arcname = os.path.relpath(filepath, source)

                zipf.write(filepath, arcname)
    pass

if __name__=="__main__":
    version, mode = pack_version()

    zipfilename = "Tweaker_Stick_" + version + ".zip"

    source = os.path.expanduser(r"~\OneDrive\Documents\Datapack_dev\Tweaker_Stick")
    destination1 = os.path.expanduser(fr"~\OneDrive\Documents\Datapack_dev\zipped_packs\{zipfilename}")
    destination2 = os.path.expandvars(fr"%appdata%\.minecraft\saves\26_2Test\datapacks\{zipfilename}")
    destination3 = os.path.expandvars(fr"%appdata%\.minecraft\saves\Creative\datapacks\{zipfilename}") #26.4 main pack testing world


    exclude_folders = [".datapack", ".git","__pycache__"]
    exclude_files = [".py"]

    if mode=="release":
        file_archive(destination1,source)
    else:
        file_archive(destination2,source)
        file_archive(destination3,source)


    print("Archive Files Success")