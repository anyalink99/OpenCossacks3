# Compiled VMT interface data by the version 1 rule: TPersistentObject's interface block (coordinator decision 2026-12-07 05:10)

A new versioned family that applies the rule of [compiled-typeinfo-tails-20261130](../compiled-typeinfo-tails-20261130/README.md)
(version 1: VMT class data is modelled, including the IntfTable, the interface method tables and the adjustor thunks)
to the classes named in [scope.json](scope.json). Version 1's plan.py and describe.py are imported unchanged from that
directory; the accepted editor-type-declarations producer writes the chunk rewrites (prefix
`compiled_typeinfo_vmt_interfaces_30/`). The later compiled-typeinfo batches (version 2 onwards) leave VMT class data
to the class metadata families; the TPersistentObject interface block is not owned by those families, so the
coordinator assigned it to a version 1 rule batch paired by the class VMT (extension of the approved ctt v1 route).

## What is new

* discover.py: the targets are only the native VMTs of scope.json (one native VMT per name, else refused); only the
  installed layers that can pair such a VMT by version 1's rule are compiled (a pinned patch to the VMT, or the class
  name declared in a Pascal source of the layer and unique in the compiled image); the build-route producers
  (routes.py) and the deferred ranges are reserved as in the later batches. Everything else is version 1's
  discover.py (score, replay, select).
* verify.py: version 1's verify.py plus two checks: every pairing is a VMT of a scoped class, and no field lies over a
  build-route producer.
* physical.py: version 1's adapter with its own chunk prefix (as in every later batch).
* tests.py (5): positive pairing and native encoding of the IMT, IntfTable and last thunk tail; a changed int3 byte
  in the compiled tail is not reproduced; a moved compiled IntfTable is refused by the layout rule; a renamed compiled
  class is not paired; a scoped name without a unique native VMT is refused.

## What it owns

TPersistentObject (VMT 0x89D150, unit OSWPersistentClasses), paired by its unique declared name in the layer of the
[OSWPersistentClasses source revision](../game-template-bodies-OSWPersistentClasses-20261207/README.md), whose compile
lays out the interface block at the native distances from the VMT (run 2, IMT 3 mod 4; DCC32 7.0 and 7.1 oracle):

| Part | Range (end-exclusive) | Bytes |
| --- | --- | ---: |
| last adjustor thunk's tail (the int3 run `CC CC`) | 0x89D0CD..0x89D0CF | 2 |
| IMT of IPersistentObject, 5 slots (VMT-relative) | 0x89D0CF..0x89D0E3 | 20 |
| IntfTable: count 1, GUID zero, IMT pointer, IOffset 4, getter 0 | 0x89D0E3..0x89D103 | 32 |
| **total** | 0x89D0CD..0x89D103 | **54** |

11 fields, 1 record from 1 layer. The thunk heads and jump targets belong to other families; the 0x90 byte before
the vmtSelfPtr (0x89D103) stays for the fill families; the relocations of the IMT slots and the IMT pointer for the
relocation families.

Discovery (wave 14 THUNK15, clone C:/Temp/w14-THUNK15 with the revision frozen): the guarded inventory v7 of main
29e330467 (5,617,488): 1 target, 119 layers compiled, 1 paired, 11 fields, 54 B, no mismatch; pins 803; tests 5/5.

Full EXE checkpoint, source-edit and runtime stages are pending.
