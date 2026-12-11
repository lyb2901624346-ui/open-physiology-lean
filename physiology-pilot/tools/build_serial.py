#!/usr/bin/env python3
"""Build with no concurrent chapter catalog elaboration, avoiding peak RAM."""
from pathlib import Path
import subprocess
ROOT=Path(__file__).resolve().parents[1]
# Sequentially build independent targets, then the default aggregate.
for name in ("IntroCatalog","BloodCatalog","CirculationCatalog","RespirationCatalog",
             "DigestionCatalog","MetabolismCatalog","RenalCatalog","SensationCatalog",
             "NeuralCatalog","EndocrineCatalog","ReproductionCatalog","LifespanCatalog"):
    subprocess.run(["lake","build",name],cwd=ROOT/"proofs",check=True)
subprocess.run(["lake","build"],cwd=ROOT/"proofs",check=True)
subprocess.run(["cargo","build","--locked"],cwd=ROOT/"engine",check=True)
