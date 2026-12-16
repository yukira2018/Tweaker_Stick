import os
import zipfile

source = r"C:\Users\yukir\OneDrive\Documents\Datapack_dev\Tweaker_Stick"
destination = r"C:\Users\yukir\AppData\Roaming\.minecraft\saves\Creative\datapacks\Tweaker_Stick.zip"

exclude_folders = [".datapack", ".git", "*.py"]

with zipfile.ZipFile(destination, "w", zipfile.ZIP_DEFLATED) as zipf:

    for root, dirs, files in os.walk(source):

        # Exclude folders
        dirs[:] = [d for d in dirs if d not in exclude_folders]

        for file in files:
            filepath = os.path.join(root, file)

            # Preserve folder structure inside ZIP
            arcname = os.path.relpath(filepath, source)

            zipf.write(filepath, arcname)

print("Backup completed!")