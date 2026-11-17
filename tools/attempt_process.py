"""Run an owned synchronous producer; stop its process group before capturing files."""
import os
import signal
import subprocess
import sys
import time


class WindowsJob:
    def __init__(self):
        import ctypes as c
        from ctypes import wintypes as w
        self.c=c;self.api=c.WinDLL('kernel32',use_last_error=True)
        signatures={
            'CreateJobObjectW':([c.c_void_p,w.LPCWSTR],w.HANDLE),
            'SetInformationJobObject':([w.HANDLE,c.c_int,c.c_void_p,w.DWORD],w.BOOL),
            'AssignProcessToJobObject':([w.HANDLE,w.HANDLE],w.BOOL),
            'TerminateJobObject':([w.HANDLE,w.UINT],w.BOOL),
            'QueryInformationJobObject':([w.HANDLE,c.c_int,c.c_void_p,w.DWORD,c.c_void_p],w.BOOL),
            'CloseHandle':([w.HANDLE],w.BOOL)}
        for name,(args,result) in signatures.items():
            fn=getattr(self.api,name);fn.argtypes=args;fn.restype=result
        class Basic(c.Structure):
            _fields_=[('process_time',c.c_longlong),('job_time',c.c_longlong),('flags',w.DWORD),
                      ('min_ws',c.c_size_t),('max_ws',c.c_size_t),('process_limit',w.DWORD),
                      ('affinity',c.c_size_t),('priority',w.DWORD),('scheduling',w.DWORD)]
        class Extended(c.Structure):
            _fields_=[('basic',Basic),('io',c.c_ulonglong*6),('memory',c.c_size_t*4)]
        class Accounting(c.Structure):
            _fields_=[('times',c.c_longlong*4),('page_faults',w.DWORD),('total',w.DWORD),
                      ('active',w.DWORD),('terminated',w.DWORD)]
        self.accounting=Accounting
        self.handle=self.api.CreateJobObjectW(None,None)
        self.check(self.handle)
        try:
            limits=Extended();limits.basic.flags=0x2000  # JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE
            self.check(self.api.SetInformationJobObject(self.handle,9,c.byref(limits),c.sizeof(limits)))
        except BaseException:
            self.api.CloseHandle(self.handle);raise

    def check(self,value):
        if not value:raise self.c.WinError(self.c.get_last_error())

    def assign(self,process):
        self.check(self.api.AssignProcessToJobObject(self.handle,int(process._handle)))

    def stop(self):
        self.check(self.api.TerminateJobObject(self.handle,130))
        deadline=time.monotonic()+5
        while True:
            info=self.accounting()
            self.check(self.api.QueryInformationJobObject(self.handle,1,self.c.byref(info),self.c.sizeof(info),None))
            if not info.active:return
            if time.monotonic()>deadline:raise RuntimeError('Owned job termination not confirmed')
            time.sleep(0.01)

    def close(self):
        self.check(self.api.CloseHandle(self.handle))


def execute(command,root,log,timeout=None):
    job=None;process=None
    try:
        if os.name=='nt':
            job=WindowsJob()
            # The real interpreter (not a venv launcher) waits until assigned to the job.
            # Only then can it start the producer and its compiler descendants.
            helper='import subprocess,sys; token=sys.stdin.buffer.read(1); sys.exit(subprocess.call(sys.argv[1:]) if token==b"!" else 125)'
            process=subprocess.Popen([sys._base_executable,'-c',helper,*command],cwd=root,
                stdin=subprocess.PIPE,stdout=log,stderr=subprocess.STDOUT,
                creationflags=subprocess.CREATE_NEW_PROCESS_GROUP)
            job.assign(process)
            process.stdin.write(b'!');process.stdin.close()
        else:
            process=subprocess.Popen(command,cwd=root,stdout=log,stderr=subprocess.STDOUT,start_new_session=True)
        try:return process.wait(timeout=timeout),'exited'
        except subprocess.TimeoutExpired:return 124,'timed_out'
        except KeyboardInterrupt:return 130,'interrupted'
    finally:
        if job:
            try:
                job.stop()
                if process and process.poll() is None:
                    # Assignment can fail before the helper receives its start token.
                    process.kill()
                if process:process.wait()
            finally:job.close()
        elif process:
            try:os.killpg(process.pid,signal.SIGKILL)
            except ProcessLookupError:pass
            process.wait()
