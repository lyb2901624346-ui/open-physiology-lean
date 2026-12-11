#!/usr/bin/env python3
"""Ask Lean's kernel for dependencies of every textbook model/catalog theorem."""
from pathlib import Path
import re
import subprocess
import tempfile
ROOT=Path(__file__).resolve().parents[1]
modules=[]
names=[]
for p in sorted((ROOT/"proofs").glob("*.lean")):
    theorems=re.findall(r"^theorem (\w+)",p.read_text(encoding="utf-8"),re.M)
    if theorems and p.stem!="PhysiologyDemo":
        modules.append(p.stem)
        names.extend(p.stem+"."+t for t in theorems)
with tempfile.TemporaryDirectory() as d:
    script=Path(d)/"AllPhysioAxioms.lean"
    script.write_text("".join("import "+m+"\n" for m in modules)+
                      "".join("#print axioms "+n+"\n" for n in names),encoding="utf-8")
    output=subprocess.check_output(["lake","env","lean",str(script)],cwd=ROOT/"proofs",text=True)
    assert "sorryAx" not in output,output
    assert sum("depend" in line for line in output.splitlines())==len(names)
print(f"{len(names)} textbook model/catalog theorems checked; no sorryAx dependency.")
