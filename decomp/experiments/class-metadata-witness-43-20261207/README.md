# Class metadata from compiled class witnesses, forty-third route (the x64 command list)

Versioned follow-up of [class-metadata-witness-42-20261207](../class-metadata-witness-42-20261207/README.md): the same
witness compile, gates, rules, bindings, emitter and replay; chunk prefix `class_metadata_witness_43a/`, measurement
variables `CW43_*`. Skeleton: `.local/wave13/META15W/tools/mkwn.py`; declarations: `mkdecl43a.py`; `mk43.sh`.

Every gate, rule and test of the forty-second route is kept unchanged. One declared class:

* **x64_Command.TX64_Commands** ($10; IDR segment TypeInfo unit x64_Command, Q-META12-1; new unit) with
  TX64_CommandsArray (native TypeInfo 0x528EF8, 57-byte elements) and the element record TX64_Command, whose members
  are those of the accepted x64_InstrStream source revision (as TOSWSoundGroupInfo took the accepted OSWSound
  revision's). Fields: FCommands, FCount, FNestingDepth (descriptive; sub_0052D280 / sub_0052D2B4 increment and
  decrement it around commands of kinds 4 and 5; the accepted revision calls this offset FCapacity, which the
  installed code contradicts).

## Selection

4 bytes: the InstanceSize cell 0x528F4C, measured on the guarded inventory v7 of main 386f4bbc2
(C:/Temp/w14-META15W-inv/inv-w42, 5,617,556). Shared claim m15w43 (64f0709f-752d-4624-b418-5c7c730c0624).

## Not taken

TX64_Linker and TX64_LinkerProg (PACKAGE unit x64_Linker / its segment): their program-object fields (TX64_Linker
+$0C, TX64_LinkerProg +$10) hold an object whose class the installed code does not show (the result of a virtual
call chain); TX64_Mnemonic (a packed byte layout at +$09 .. +$18 not traced); TX64_Token (no unit evidence).
