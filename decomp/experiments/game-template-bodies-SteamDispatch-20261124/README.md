# Steam library resolution and cleanup

The loader opens the requested Steam wrapper library, uses the default steamwrap.dll when its argument is empty, and publishes the resolved raw entry points. The cleanup routine clears all callback slots in a finally block. The resolver delegates to the Windows GetProcAddress import. The slots are borrowed entry points whose lifetime is bounded by the loaded module handle. The incoming ANSI path is managed by Delphi. No game or DLL is run by the verifier.

Recompile the source with the local experiment verifier. The source-edit/full-EXE and runtime checks are pending.

The current installed layer includes ResolveExport and LoadWrapper. UnloadWrapper compiles alongside them and is an explicit native call boundary until its single near-finally frame has a certified replay profile.
