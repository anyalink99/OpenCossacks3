"""Regression controls for compiler refs that do not exactly match an enumerated spelling."""
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

import recovery_prebind  # initialize the VCL verifier's module paths
from carrier_context import file_hash
from recovery_compiler_context import compiler_tree


class CompilerTreeTests(unittest.TestCase):
    def test_absolute_relative_and_nonliteral_refs(self):
        with TemporaryDirectory() as folder:
            project=Path(folder).resolve()
            compiler=project/'bin'/'compiler'
            support=project/'bin'/'same.dat'
            lib=project/'lib'/'same.dat'
            compiler.parent.mkdir()
            lib.parent.mkdir()
            nested=lib.parent/'nested'
            nested.mkdir()
            for i,file in enumerate((compiler,support,lib)):
                file.write_bytes(bytes([i]))
            settings=dict(compiler=str(compiler), compiler_sha256=file_hash(compiler),
                          library_directory=str(lib.parent))
            ref=dict(path=str(nested/'..'/lib.name),sha256=file_hash(lib))
            pascal=dict(libraries=[ref],compiler_support=[dict(path='bin/same.dat',sha256=file_hash(support))])
            self.assertEqual(compiler_tree(settings,pascal,project),
                             {str(p):file_hash(p) for p in (compiler,support,lib)})
            ref['sha256']=file_hash(support)
            with self.assertRaisesRegex(ValueError,'Compiler/library input changed'):
                compiler_tree(settings,pascal,project)


if __name__=='__main__':
    unittest.main()
