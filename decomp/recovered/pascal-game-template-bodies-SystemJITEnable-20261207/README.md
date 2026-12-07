# System exception handlers with JITEnable (source revision, no byte credit)

Round 340's two System routines, _HandleAnyException (0x404A68) and _HandleOnException (0x404B94), with System's
initialized global JITEnable (System.pas `JITEnable: Byte platform = 0`; native cell 0x8F2030) declared as the
initialized variable it is in GB00404A68_IDX1 and read by both units, instead of the uninitialized dep_008F2030
stand-ins (one per unit) of the round. The compile now emits JITEnable in DATA with its value 0, so an
initialized-globals batch can own the native cell. The real unit is System, which a library compile cannot redeclare:
the round's unit names are kept. Bodies unchanged (Delphi 7.1 compiler set, round 340's builder). Behavior and
source-edit tests: pending.
