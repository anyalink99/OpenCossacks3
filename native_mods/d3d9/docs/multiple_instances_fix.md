# Multiple Instances Fix

## Purpose

Cossacks 3 normally allows only one game instance at a time.

The game uses a named Windows mutex:

```text
UnicornStartup
```

If another instance already created this mutex, the new process detects it and enters the existing-instance path.

The fix makes the game ignore this check and continue normal startup.

## Startup Flow

Main startup function:

```text
Application_EntryPoint_008F1A08
```

Relevant flow:

```text
Application_EntryPoint_008F1A08
    |
    |-- Win32_CreateMutex_00408154
    |      |
    |      `-- CreateMutexA(..., "UnicornStartup")
    |
    |-- GetLastError()
    |
    |-- compare error with ERROR_ALREADY_EXISTS (0xB7)
    |
    |-- if mutex does NOT already exist
    |      `-- continue normal startup at 0x008F1AD9
    |
    `-- if mutex already exists
           |
           |-- System_ParamCount_004032A8
           |
           |-- System_ParamStr_00403310
           |
           |-- compare first argument with "-restart"
           |
           `-- existing-instance / restart handling
```

Relevant code:

```asm
008F1A59  PUSH "UnicornStartup"
008F1A5E  PUSH 0
008F1A60  PUSH 0
008F1A62  CALL Win32_CreateMutex_00408154

008F1A91  CALL GetLastError
008F1A96  CMP EAX,0B7h                 ; ERROR_ALREADY_EXISTS
008F1A9B  JNZ 008F1AD9                 ; normal startup
```

## Important Functions

### Application_EntryPoint_008F1A08

Main executable startup flow.

This is the best place to start when investigating application initialization.

### Win32_CreateMutex_00408154

Small wrapper around:

```text
CreateMutexA
```

The startup code calls it with:

```text
UnicornStartup
```

### System_ParamCount_004032A8

Delphi RTL-style command-line argument counter.

It is used after the game detects an already existing `UnicornStartup` mutex.

### System_ParamStr_00403310

Returns a command-line argument.

The existing-instance branch uses it to check:

```text
-restart
```

### RTL_ParseNextCommandLineArgument_00403144

Internal command-line parser used by `System_ParamCount_004032A8`.

## Fix

Patch location:

```text
VA:  0x008F1A9B
RVA: 0x004F1A9B
```

Original:

```asm
75 3C       JNZ 008F1AD9
```

Patched:

```asm
EB 3C       JMP 008F1AD9
```

So the flow changes from:

```text
if GetLastError() != ERROR_ALREADY_EXISTS:
    continue normal startup
else:
    handle existing instance
```

to:

```text
always continue normal startup
```

## Why Patch This Location

The fix does not:

- hook `CreateMutexA`
- change the mutex name
- remove the mutex handle
- change global Windows behavior

The game still creates `UnicornStartup` normally.

Only the application's reaction to `ERROR_ALREADY_EXISTS` is changed.

This keeps the patch very small and isolated.

## Config

Production config:

```ini
[Fixes]
AllowMultipleInstances=1
```

When disabled, the original bytes must stay unchanged.

## Implementation Notes

Before applying the patch, verify:

```text
75 3C
```

at:

```text
RVA 0x004F1A9B
```

If the expected bytes do not match, do not patch and write an error to the runtime log.

The fix should be installed as part of the normal production fixes.

## Where to Look Later

If this behavior needs more research, start here:

```text
0x008F1A08  Application_EntryPoint_008F1A08
0x00408154  Win32_CreateMutex_00408154
0x004032A8  System_ParamCount_004032A8
0x00403310  System_ParamStr_00403310
0x00403144  RTL_ParseNextCommandLineArgument_00403144
0x008F1A9B  single-instance branch
0x008F1AD9  normal startup continuation
```

The most important path is:

```text
CreateMutex("UnicornStartup")
    -> GetLastError()
    -> ERROR_ALREADY_EXISTS
    -> branch at 0x008F1A9B
```

That branch is what the fix changes.
