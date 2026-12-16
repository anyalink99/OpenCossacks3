# Delphi Ole32 Loading and Exception Constructors

Four bodies totaling 552 bytes from `ComObj.pas`. [Boundaries](forecast.json) · [Proofs](proof.json)

`LoadComExProcs` checks Ole32 availability and resolves six functions
by name. The `CoCreateInstanceEx` pointer matches the slot read by
previously recovered remote activation. The `EOleSysError` and `EOleException`
constructors assemble the message, error code, and help context field.
`TrimPunctuation` strips trailing whitespace and periods.

The proof checks DLL and function names, pointer writes into
typed slots, the message resource, both constructor continuation paths,
and the base-class call. Delphi memory management and string handling
use the existing RTL.

After editing, build the [full EXE](../../recovered/README.md) and verify
in an isolated environment: present vs. absent API, localized message,
and exception cleanup. Edit and execution tests are pending.
