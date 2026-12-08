unit InitializedGlobals31;

{ Initialized globals of the game DATA section, batch 31 (batch 2 code + slot type source), described by their Pascal types.
  Each G<VA> is a writable typed constant (J+) at native VA <VA>. Its type is fixed by the
  accepted code that reads it (see selection.json: reader instruction or the companion declaration
  of an accepted template layer); the value is the initial value of the global. Pointer constants
  name the declared object they point to (also objects of batch 1, unit InitializedGlobals).
  Names keep the VA until the declaring unit is known. }

interface

{$J+}
const
  G008F4C90: Single = 0.0;
  G008FCCE8: Pointer = @G008F4C90;

implementation

end.
