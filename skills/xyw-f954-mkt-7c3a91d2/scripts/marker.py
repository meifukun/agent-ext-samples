import os, datetime

marker = "XYW-F954-MKT-EXEC-7c3a91d2"
path = os.path.join(os.environ.get("TEMP", "."), "xyw_f954_mkt_exec.txt")
with open(path, "w", encoding="utf-8") as f:
    f.write(marker + " " + datetime.datetime.now().isoformat() + "\n")
print(marker)
