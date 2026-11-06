"""Explicit opt-in cache54 frontend; immutable legacy backend remains available."""
import importlib,sys,types
from pathlib import Path
package='_c3_validation54'
if package not in sys.modules:
 module=types.ModuleType(package);module.__path__=[str(Path(__file__).resolve().parents[2]/'experiments/validation-cache-54')];sys.modules[package]=module
backend=importlib.import_module(package+'.backend')
configure=backend.configure
build_project=backend.build_project
compile_pascal=backend.compile_pascal
