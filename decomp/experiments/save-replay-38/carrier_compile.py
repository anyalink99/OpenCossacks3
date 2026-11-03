"""Versioned compile-only carrier: omit path-dependent, uninstalled Assert literals.

All installed bodies still pass complete native byte/CFG/ABI proofs. No original
compiler or checker changes. The engine's original assertion helper remains in
the full EXE; this profile never installs the carrier's helper or startup.
"""
import ast,inspect,hashlib
from fixed_image import *
import fixed_image as previous
PROFILE='d7-save-closure-no-carrier-assert-literals-v1'
ORIGINAL_SHA256='aaf3efeb190f0f9775effe4a00469b92a86aa5a034c610c8982e1d481ffb6057'

def verify(source=None,carrier=None):
 source=inspect.getsource(previous.compile_pascal)if source is None else source
 assert hashlib.sha256(source.encode()).hexdigest()==ORIGINAL_SHA256
 old=ast.parse(source).body[0];new=ast.parse(inspect.getsource(compile_carrier)if carrier is None else carrier).body[0];new.name=old.name
 insertion=ast.parse("flags[-1:-1] = ['-$C-']").body[0];dump=lambda n:ast.dump(n,include_attributes=False)
 matches=[i for i,x in enumerate(new.body)if dump(x)==dump(insertion)];assert len(matches)==1
 del new.body[matches[0]];assert dump(new)==dump(old)
 return {'profile':PROFILE,'original_compile_source_sha256':ORIGINAL_SHA256,'prior_compile_AST_unchanged_except_single_C_minus_flag':True,'installed_helper_bodies':0}

def compile_pascal(project,settings):
 assert settings.get('compiler_profile')==PROFILE
 verify()
 return compile_carrier(project,settings)

def compile_carrier(project, settings):
    def dependency(name):
        path = Path(name)
        return path if path.is_absolute() else inside(project, name)
    compiler = dependency(settings['compiler'])
    if digest(compiler.read_bytes()) != settings['compiler_sha256']:
        raise ValueError('Delphi compiler changed')
    for item in settings['libraries']:
        if digest(dependency(item['path']).read_bytes()) != item['sha256']:
            raise ValueError('Delphi library changed: ' + item['path'])
    for item in settings.get('compiler_support', []):
        if digest(dependency(item['path']).read_bytes()) != item['sha256']:
            raise ValueError('Delphi compiler support file changed: ' + item['path'])
    directory = inside(project, settings.get('source_directory', 'pascal'))
    entry = settings.get('entry_point', 'Cossacks.dpr')
    output_image = settings.get('output_image', 'Cossacks.exe')
    if Path(entry).name != entry or Path(output_image).name != output_image:
        raise ValueError('Pascal entry/output must be local filenames')
    (directory / 'build').mkdir(exist_ok=True)
    # Reuse pinned repository source trees without copying whole library units
    # into each carrier. Extra search directories must stay inside the project;
    # their files are still covered by the layer's normal source hashes.
    source_dirs = [inside(project, name) for name in settings.get('unit_directories', [])]
    if any(not path.is_dir() for path in source_dirs):
        raise ValueError('Pascal source search directory is missing')
    library_search = ';'.join([str(dependency(settings['library_directory'])),
                               *(str(path) for path in source_dirs)])
    flags = ['-B','-Q','-GD','-Ebuild','-Nbuild','-U'+library_search,
             '-$O+','-$R-','-$Q-','-$B-',entry]
    if source_dirs:
        search = ';'.join(str(path) for path in source_dirs)
        flags[-1:-1] = ['-I'+search, '-R'+search]
    flags[-1:-1] = ['-$C-']
    result = subprocess.run([str(compiler), *flags], cwd=directory, capture_output=True,
                            text=True, errors='replace')
    (directory / 'build/compiler.log').write_text(result.stdout + result.stderr, encoding='utf-8')
    if result.returncode:
        raise RuntimeError('Pascal compilation failed:\n' + result.stdout + result.stderr)
    return load_pe((directory / 'build' / output_image).read_bytes())
