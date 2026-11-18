# One carrier for Forms and Graphics

The runner verifies the six already installed VCL142 routines in [batch.json](batch.json).
It copies the pinned sources to a fresh directory, builds one Delphi DLL and
uses its MAP for both families. The adapters reuse the original independent
Forms BSS and Graphics data/API witnesses. Each successful body must reproduce
its entire frozen proof row, including both CFGs, the instruction layout,
relocations, hashes and exact replay. The runner also checks the installed
carrier configuration, function entry and ledger ownership. Source credit is zero.

## Run

From the repository root with the configured recovery Python environment, use
the active claim for the authorized workload and the usual guarded run.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/shared-batch-proof-20261118/run.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/shared-batch-proof-20261118/run.py --exercise-partial
```

The default runs the positive case. The exercise compiles once, verifies the
baseline, removes the Windows.CallNextHookEx binding, then substitutes the native
Windows.UnhookWindowsHookEx address. Each override applies to the binding table
offered to the strict linker. The checker determines which bodies use that entry.
The exercise returns success only for the expected verdicts and persisted proofs.
For an ordinary run that returns a failing process status, use
`--omit-binding Windows.CallNextHookEx`.

## Measured result

| Scenario on the same carrier | Passed | Failed | Proved bytes | Per-body verification and output |
| --- | ---: | ---: | ---: | ---: |
| Complete bindings | 6 | 0 | 504 | 0.133 s |
| Binding omitted | 5 | 1 | 439 | 0.106 s |
| Wrong native target | 5 | 1 | 439 | 0.130 s |

On 18 November the exercise took 3.05 s inside the runner, including 0.45 s in
the fresh compiler helper. A Python process audit hook observed one launch of
the pinned DCC32.EXE across all three scenarios. The runner recorded its command
line, working directory and hash. Guard/network time is outside those measurements.
The Graphics adapter is seven lines including its definition. It calls the
existing Graphics evidence collector and shares all compilation, per-body
verification and persistence logic. This measures the adapter for an established
family with existing witnesses.

Forms.HintGetMsgHook was the first body checked and the only refusal in both
negative cases. The linker reported unresolved_address_identity for the relative
call operand at body offset 25, compiled target 0x0040693C, native target
0x004087C4. The two subsequent Forms bodies supplied 207 bytes and the three
Graphics bodies supplied 232 bytes. The persisted proof files for all five
were identical to the positive run. A separate invocation of the ordinary
omission mode returned exit code 1 with five successful proofs and one refusal.

## Results and failure scope

Each invocation prints its unique directory under `.local/shared-batch-proof`.
`run.json` records input and artifact hashes, compiler launches, scenario
timings and outcomes. The copied sources, DLL, MAP, DCUs and compiler log stay
in that directory. Each scenario writes an atomic summary after every body and
a separate JSON file for each proof or refusal. On a link refusal the existing
attempt recorder preserves both byte sequences, CFGs and hashes. The summary
adds the checker reason, available MAP name and operand offsets.

An interrupted invocation can retain completed body files with a running
summary. A failed family-wide witness prevents dependent bodies from passing;
the other family is still evaluated. Shared input or compiler failure ends the
invocation. The implemented body profiles are ordinary routines and the Delphi
conditional constructor. This is a read-only installed-proof experiment. It
does not install proposals, update the ledger or run the whole EXE.
