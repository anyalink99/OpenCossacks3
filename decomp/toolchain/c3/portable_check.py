"""Rebuild a private snapshot with Python file reads confined to that snapshot.

This tests builder input independence, not an OS sandbox for the compiler.
The compiler and NASM are explicitly bundled inside the same project.
"""
import argparse
import json
from pathlib import Path
from unittest.mock import patch

from fixed_image import build_project, write_json


def check(project):
    project=project.resolve()
    reads=set()
    original=Path.read_bytes
    def confined(path):
        resolved=path.resolve()
        if not resolved.is_relative_to(project):
            raise ValueError('Builder attempted a read outside portable snapshot: '+str(resolved))
        reads.add(str(resolved.relative_to(project)))
        return original(path)
    # JSON source uses read_text; protect that too instead of only binary reads.
    text_read=Path.read_text
    def confined_text(path,*args,**kwargs):
        resolved=path.resolve()
        if not resolved.is_relative_to(project):
            raise ValueError('Builder attempted a text read outside portable snapshot: '+str(resolved))
        reads.add(str(resolved.relative_to(project)))
        return text_read(path,*args,**kwargs)
    with patch.object(Path,'read_bytes',confined),patch.object(Path,'read_text',confined_text):
        report=build_project(project,project/'tools/nasm.exe')
    result={'schema':1,'whole_file_byte_exact':report['whole_file_byte_exact'],
            'sha256':report['sha256'],'builder_reads_confined_to_snapshot':True,
            'distinct_files_read':len(reads),'files_read':sorted(reads),
            'compiler_os_sandboxed':False,'claim':'Builder did not read reference EXE or external source/DCU files'}
    write_json(project/'build/portable-check.json',result)
    print(json.dumps({k:v for k,v in result.items() if k!='files_read'},indent=2),flush=True)
    return result


def main(args=None):
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project',type=Path,required=True)
    opts=parser.parse_args(args)
    check(opts.project)


if __name__=='__main__':
    main()
