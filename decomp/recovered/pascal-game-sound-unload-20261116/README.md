# Game sound unloading

This unit describes borrowed views of the script root, sound library list,
sample index, ambient groups, sound source and sound engine. The five installed
callbacks unload a named source or library, preload a named source, request
ambient sources, and unload ambient sources. They traverse native-owned objects;
the borrowed views never allocate, copy or destroy those objects.

The root accessor, list lookup, sample enumeration, name lookup, engine lookup,
engine virtual methods and unload operation remain native boundaries. Their
implementation and edited runtime behavior are pending. Source editing is
supported for these five callbacks: edit `SoundUnload.pas`, rerun the experiment
verifier under its shared claim, then build and check the aggregate full EXE.
Only exact baseline behavior has been checked so far; natural sound playback
and edited behavior are untested. The whole sound subsystem is not complete.

Preloading a whole library (`006BC710`) and ambient threads (`006BC80C`) are
deferred: the current Pascal probes allocate persistent registers differently
from the native bodies. Their VAs have been released. The next step is to
inspect the original compiler's source lifetime pattern before a new probe.
