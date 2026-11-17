"""Explicit narrative-path extension of the unchanged Process123 checkpoint."""
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
SCRIPT = 'decomp/experiments/validation-docs-124/runner.py'
TEST = 'decomp/experiments/validation-docs-124/test_policy.py'
NARRATIVE = frozenset({
    'docs/RECOVERY_TOOLCHAIN_ROADMAP.md',
    'docs/RECOVERY_TOOLCHAIN_RESEARCH.md',
    'docs/LEGIE_TOOLCHAIN_RESEARCH.md',
    'docs/EXTERNAL_RECOVERY_TOOLS_RESEARCH.md',
    'docs/RECOVERY_TOOLCHAIN_IMPLEMENTATION_PLAN.md',
})


def configure():
    sys.path.insert(0, str(ROOT / 'decomp/experiments/validation-process-123'))
    # Use a distinct import name: this wrapper is also named runner.py.
    import importlib.util
    spec = importlib.util.spec_from_file_location(
        '_docs124_process123', ROOT / 'decomp/experiments/validation-process-123/runner.py')
    process = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(process)
    process.legacy.old.DOCS = process.legacy.old.DOCS | NARRATIVE
    process.legacy.TESTS = (*process.legacy.TESTS, TEST)
    # Both the parent guard and its detached child must use this same policy.
    process.SCRIPT = SCRIPT
    process.legacy.old.SCRIPT = SCRIPT
    original_audit = process.legacy.audit

    def audit(root, base, head):
        result = original_audit(root, base, head)
        result['narrative_policy'] = dict(version=124, paths=sorted(NARRATIVE))
        return result

    process.legacy.audit = audit
    return process


if __name__ == '__main__':
    configure().main()
