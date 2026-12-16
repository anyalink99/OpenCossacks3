# Delphi 7 TThread Methods

Wired `TThread.GetPriority` and the instance overload
`TThread.Synchronize(Method: TThreadMethod)`, totaling 95 unique bytes.
Source: [Classes.pas](../../recovered/pascal-fast-rtl-123/Classes.pas).
The carrier exports two references for the compiler; those carrier entry-point
bodies are not installed into the main EXE.

`GetPriority` reads the Win32 thread priority, invokes the boolean error-check
overload, and maps the result across the seven elements of `Priorities`
(table binding confirmed by already-accepted `SetPriority`). `Synchronize`
fills the thread record and forwards it to the class overload; overload
distinction is confirmed by MAP lines and the call from accepted `DoTerminate`.
The class overload, table, Win32 APIs, and error handling remain with their
prior owners.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-thread-methods-20261120/verify.py
```

`--work NEW_DIRECTORY` saves DLL, MAP, and log outputs. After editing the source,
build the [full EXE](../../recovered/README.md) and test normal and failing Win32
returns, passing the synchronization record, and main-thread invocation. Edits,
full checkpoint, and in-game execution remain pending.
