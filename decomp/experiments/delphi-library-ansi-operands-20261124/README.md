# Delphi library AnsiString operands

This round installs 19 immutable AnsiString records referenced by accepted SynEdit, VCL and Indy bodies. The records include Delphi's reference count, length and NUL terminator.

The verifier freshly builds the carrier for each distinct set of compiler inputs. It checks the named MAP address against the full accepted body hashes and the original address proof, then matches the relocated operand and complete literal in both images. It records the literal's spelling and line numbers in the Pascal source.

The normal mixed build emits these values from typed fields. In a scoped control build, all 438 bytes follow a modified `opaque.bin`. With the fields installed, the same poisoned input produces the original bytes. The physical inventory credits 438 new bytes. Runtime and source-edit validation are pending.
