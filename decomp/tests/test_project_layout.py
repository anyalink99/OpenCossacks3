"""Keep the project-role navigation and Ghidra export retention intact."""
import ast
from pathlib import Path
import re
import unittest


ROOT = Path(__file__).resolve().parents[2]
ROLE_DOCS = (
    "PROJECT_LAYOUT.md",
    "decompiled/README.md",
    "decomp/source/README.md",
    "decomp/mixed/README.md",
    "tooling/README.md",
    "derived/README.md",
    "findings/README.md",
)


class ProjectLayout(unittest.TestCase):
    def test_role_documentation_links_resolve(self):
        for relative in ROLE_DOCS:
            path = ROOT / relative
            source = path.read_text(encoding="utf-8")
            for target in re.findall(r"\[[^\]]+\]\(([^)]+)\)", source):
                if "://" in target or target.startswith("#"):
                    continue
                local = target.split("#", 1)[0]
                with self.subTest(document=relative, target=target):
                    self.assertTrue((path.parent / local).exists())

    def test_main_entry_points_link_to_canonical_layout(self):
        for relative in (
            "README.md", "decomp/README.md", "decomp/recovered/README.md",
            "c3ai/README.md", "native_mods/README.md",
            "engine_bugs/README.md",
            "native_mods/ARCHITECTURE.md",
            "decomp/docs/batch-automation.md", "decomp/docs/mixed-build.md",
            "findings/meta/decompilation_handbook.md",
            "findings/meta/engine_overview.md",
        ):
            with self.subTest(document=relative):
                self.assertIn("PROJECT_LAYOUT.md", (ROOT / relative).read_text(encoding="utf-8"))

    def test_bulk_export_preserves_role_readme_and_scratch(self):
        # Inspect the script without importing Ghidra or executing its cleanup.
        tree = ast.parse((ROOT / "tooling/DecompileAll.py").read_text(encoding="utf-8"))
        main = next(node for node in tree.body if isinstance(node, ast.FunctionDef) and node.name == "main")
        assignments = [
            node for node in ast.walk(main)
            if isinstance(node, ast.Assign)
            and any(isinstance(target, ast.Name) and target.id == "PRESERVE" for target in node.targets)
        ]
        self.assertEqual(len(assignments), 1)
        preserved = ast.literal_eval(assignments[0].value)
        self.assertTrue({"README.md", "_scratch"}.issubset(preserved))


if __name__ == "__main__":
    unittest.main()
