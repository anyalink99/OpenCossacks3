"""The bytes the mixed build writes through its own routes, not chunk rows (compiled-data-values-20261130).

EPSILON2 (decomp/recovered/source-data.json) and ComCtrls.DownMessage (fixed-map-bindings-127/setdown_data.py
while the vcl-setdown layer is installed): compiled-data-values-20261130/physical.py `route_producers`, loaded
unchanged. No selected TypeInfo field may overlap them.
"""
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def route_producers(manifest):
    """[(va, size, route)] of the build-route producers of this manifest."""
    spec = spec_from_file_location('ctt44_cdv30_physical', HERE.parent / 'compiled-data-values-20261130/physical.py')
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module.route_producers(lambda path: (ROOT / path).read_bytes(), manifest)
