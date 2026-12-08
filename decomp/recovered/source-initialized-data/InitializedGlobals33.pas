unit InitializedGlobals33;

{ Initialized globals of the game DATA section, batch 33 (batch 32 code + native-bindings companions), described by their Pascal types.
  Each G<VA> is a writable typed constant (J+) at native VA <VA>. Its type is fixed by the
  accepted code that reads it (see selection.json: reader instruction or the companion declaration
  of an accepted template layer); the value is the initial value of the global. Pointer constants
  name the declared object they point to (also objects of batch 1, unit InitializedGlobals).
  Names keep the VA until the declaring unit is known. }

interface

uses
  GC006C858C, GC0074E67C;

{$J+}
const
  G008FB27C: AnsiString = '';
  G008FB28C: AnsiString = '';
  G008FB43C: Cardinal = 65533;
  G008FB448: Cardinal = 1023;
  G008FB44C: Cardinal = 55296;
  G008FB450: Cardinal = 56320;
  G008FBF50: Pointer = @GC006C858C.dep_008FA520;
  G008FC028: Pointer = @GC0074E67C.dep_008FA528;
  G008FC5D4: Pointer = @GC0074E67C.dep_008FA524;

implementation

end.
