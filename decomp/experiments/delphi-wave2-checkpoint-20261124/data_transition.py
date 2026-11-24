"""Peel both immutable source-producer overlays and compare the original chunk records."""
from pathlib import Path
import importlib.util

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
OVERLAYS = ("composed-class-reflection-20261124", "composed-inherited-slots-20261124", "composed-delphi-rtti-20261124")

def read(path):
    return (ROOT / path).read_bytes()

def adapter(name):
    spec = importlib.util.spec_from_file_location(name, HERE.parent / name / "physical.py")
    result = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result

def layers(current):
    for name in OVERLAYS:
        package = adapter(name)
        yield name, package, current
        current = package.prior_manifest(read, current)

def predecessor(current):
    for _, package, view in layers(current):
        result = package.prior_manifest(read, view)
    return result

def transition(previous, current):
    if previous["chunks"] != predecessor(current)["chunks"]:
        raise ValueError("Unreviewed chunk replacement outside the source data overlays")


def owners_by_package(reader, manifest, native):
    current = manifest
    for name in OVERLAYS:
        package = adapter(name)
        for field in package.owners(reader, current, native):
            yield field["evidence"].split("/")[2], field
        current = package.prior_manifest(reader, current)
