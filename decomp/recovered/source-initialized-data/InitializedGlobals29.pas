unit InitializedGlobals29;

{ Initialized globals of the game DATA section, batch 29 (batch 2 code), described by their Pascal types.
  Each G<VA> is a writable typed constant (J+) at native VA <VA>. Its type is fixed by the
  accepted code that reads it (see selection.json: reader instruction or the companion declaration
  of an accepted template layer); the value is the initial value of the global. Pointer constants
  name the declared object they point to (also objects of batch 1, unit InitializedGlobals).
  Names keep the VA until the declaring unit is known. }

interface

uses
  GB00416C38_FC, GC008F1A08;

{$J+}
const
  G008F2DD4: Pointer = @GB00416C38_FC.StrIComp_IA32;
  G008F2DD8: Pointer = @GB00416C38_FC.StrIComp_IA32;
  G008F2DDC: Pointer = @GB00416C38_FC.StrIComp_IA32;
  G008F2DE0: Pointer = @GB00416C38_FC.StrIComp_IA32;
  G008F2DE4: Pointer = @GB00416C38_FC.StrIComp_IA32;
  G008F2DE8: Pointer = @GB00416C38_FC.StrIComp_IA32;
  G008F2DEC: Pointer = @GB00416C38_FC.StrIComp_IA32;
  G008F2DF0: Pointer = @GB00416C38_FC.StrIComp_IA32;
  G008F2DF4: Pointer = @GB00416C38_FC.StrIComp_IA32;
  G008F2DF8: Pointer = @GB00416C38_FC.StrIComp_IA32;
  G008FBB34: Pointer = @G008F2DDC;
  G008FBBCC: Pointer = @G008F2DF8;
  G008FBCF0: Pointer = @GC008F1A08.dep_0090513C;
  G008FBD78: Pointer = @G008F2DD8;
  G008FBF0C: Pointer = @G008F2DE0;
  G008FBF4C: Pointer = @G008F2DF4;
  G008FC24C: Pointer = @G008F2DE8;
  G008FC9C4: Pointer = @G008F2DD4;
  G008FCCE0: Pointer = @G008F2DE4;
  G008FCDE8: Pointer = @G008F2DF0;
  G008FCE20: Pointer = @G008F2DEC;

implementation

end.
