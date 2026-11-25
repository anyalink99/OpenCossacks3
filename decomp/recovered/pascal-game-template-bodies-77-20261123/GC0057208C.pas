unit GC0057208C;
interface
type
TRec16 = record A, B, C, D: Integer; end;
PRec16 = ^TRec16;
TRec32 = record A, B, C, D, E, F, G, H: Integer; end;
PRec32 = ^TRec32;
TF1 = function(P1, P2: Pointer; P3, P4: Integer; R: TRec16): Integer; cdecl;
TF2 = function(P: Pointer; N: Integer): PRec32; cdecl;
TF3 = function(P: Pointer; N: Integer): PRec16; cdecl;
TF4 = function(P: Pointer; N: Integer): Integer; cdecl;
TF5 = procedure(P: Pointer); cdecl;
var
  dep_00903818: TRec16;
  dep_009037C0: TF1;
  dep_0090380C: TF2;
  dep_00903810: TF3;
  dep_009037E4: TF4;
  dep_009037BC: TF5;
implementation
end.
