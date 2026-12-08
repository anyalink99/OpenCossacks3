unit InitializedGlobals34;

{ Initialized globals of the game DATA section, batch 34 (batch 33 code + class-typed companions + pointee), described by their Pascal types.
  Each G<VA> is a writable typed constant (J+) at native VA <VA>. Its type is fixed by the
  accepted code that reads it (see selection.json: reader instruction or the companion declaration
  of an accepted template layer); the value is the initial value of the global. Pointer constants
  name the declared object they point to (also objects of batch 1, unit InitializedGlobals).
  Names keep the VA until the declaring unit is known. }

interface

uses
  GC008800D8;

{$J+}
const
  G008F4D4C: GC008800D8.TGa = nil;
  G008FA5C0: Byte = 1;
  G008FCC08: Pointer = @G008FA5C0;

implementation

end.
