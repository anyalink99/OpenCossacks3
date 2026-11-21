"""Fast-forward a verified draft while preserving prepared input files in the caller."""
import hashlib
import subprocess


def integrate(root, work, base, commit):
    def git(*args, check=True, raw=None):
        return subprocess.run(['git', *args], cwd=root, input=raw, check=check, capture_output=True)

    def paths(*args):
        return set(git(*args).stdout.decode('utf-8').rstrip('\0').split('\0')) - {''}

    # The ordinary fast-forward protects modified tracked files. New prepared source
    # files may still be untracked here even though they are now proven in the stage.
    added = paths('diff', '--name-only', '--diff-filter=A', '-z', base, commit)
    local = paths('ls-files', '--others', '--exclude-standard', '-z')
    adopt = sorted(added & local)
    for name in adopt:
        source, verified = root/name, work/name
        if (not source.resolve().is_relative_to(root) or source.is_symlink() or not source.is_file() or not verified.is_file()
                or hashlib.sha256(source.read_bytes()).digest() != hashlib.sha256(verified.read_bytes()).digest()):
            raise ValueError('Prepared input differs from the verified commit: '+name)
    names = b''.join(name.encode('utf-8')+b'\0' for name in adopt)
    if adopt:
        git('add','--pathspec-from-file=-','--pathspec-file-nul',raw=names)
    try:
        proc = git('merge','--ff-only','--no-overwrite-ignore',commit,check=False)
        if proc.returncode:
            raise ValueError(proc.stderr.decode('utf-8',errors='replace').strip() or 'Fast-forward failed')
    except BaseException:
        if adopt and git('rev-parse','HEAD').stdout.decode().strip()==base:
            # Restore only entries this call staged and which are still exactly as
            # in the verified commit. User edits in the worktree remain untouched.
            changed = paths('diff','--cached','--name-only','-z',commit)
            ours = b''.join(name.encode('utf-8')+b'\0' for name in adopt if name not in changed)
            if ours:
                git('restore','--staged','--source='+base,'--pathspec-from-file=-','--pathspec-file-nul',raw=ours)
        raise
