import os
import zipfile
import version_checker


version_name = version_checker.version
zipfilename = "Tweaker_Stick_" + version_name + ".zip"

source = os.path.expanduser(r"~\OneDrive\Documents\Datapack_dev\Tweaker_Stick")
destination = os.path.expandvars(fr"%appdata%\test\{zipfilename}")


exclude_folders = [".datapack", ".git"]
exclude_files = ["*.py"]


with zipfile.ZipFile(destination, "w", zipfile.ZIP_DEFLATED) as zipf:

    for root, dirs, files in os.walk(source):

        # Exclude folders
        dirs[:] = [d for d in dirs if d not in exclude_folders]

        for file in files:
            if file in exclude_files:
                continue

            filepath = os.path.join(root, file)

            # Preserve folder structure inside ZIP
            arcname = os.path.relpath(filepath, source)

            zipf.write(filepath, arcname)

print("Archive Files Success")