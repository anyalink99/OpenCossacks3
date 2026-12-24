"""A weak processor for one copy of the stand (match.py --weak 1:40:2): it may use only so many processors, and of the time of
one processor only so many percent in all. The limit is a job object of Windows with a hard cap, which belongs to that one
program and ends with it.

--sleep makes long frames too, but the pause is the same in every frame; here a frame takes as long as its work, so a battle
makes the copy slower than a march, as on a real weak computer."""
import ctypes
import os
from ctypes import wintypes

RATE, ENABLE, HARD = 15, 1, 4


class Rate(ctypes.Structure):
    _fields_ = [('flags', wintypes.DWORD), ('rate', wintypes.DWORD)]


def rate(percent, processors):
    """the cap for the job in 1/100 percent of the whole computer, from percent of one processor"""
    return max(1, min(10000, round(percent * 100 / processors)))


def parse(text):
    """'1:40:2,3:60' -> [(1, 40.0, 2), (3, 60.0, 2)]: copy, percent of one processor, number of processors"""
    out = []
    for x in filter(None, text.split(',')):
        i, percent, *n = x.split(':')
        out.append((int(i), float(percent), int(n[0]) if n else 2))
    return out


def limit(pid, percent, processors):
    """the handle of the job; the limit stays while the program runs"""
    import psutil
    k = ctypes.WinDLL('kernel32', use_last_error=True)
    k.CreateJobObjectW.restype = k.OpenProcess.restype = wintypes.HANDLE
    k.CreateJobObjectW.argtypes = [ctypes.c_void_p, wintypes.LPCWSTR]
    k.SetInformationJobObject.argtypes = [wintypes.HANDLE, ctypes.c_int, ctypes.c_void_p, wintypes.DWORD]
    k.AssignProcessToJobObject.argtypes = [wintypes.HANDLE, wintypes.HANDLE]
    k.CloseHandle.argtypes = [wintypes.HANDLE]
    job = k.CreateJobObjectW(None, None)
    r = Rate(ENABLE | HARD, rate(percent, os.cpu_count()))
    p = k.OpenProcess(0x0101, False, pid)                   # PROCESS_SET_QUOTA | PROCESS_TERMINATE
    if not (job and p and k.SetInformationJobObject(job, RATE, ctypes.byref(r), ctypes.sizeof(r)) and k.AssignProcessToJobObject(job, p)):
        raise ctypes.WinError(ctypes.get_last_error())
    k.CloseHandle(p)
    every = psutil.Process(pid).cpu_affinity()
    psutil.Process(pid).cpu_affinity(every[-processors:])
    return job
