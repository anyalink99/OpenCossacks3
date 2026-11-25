unit GC004C11D8;
interface
type
TP2 = procedure(T, A: Integer); stdcall;
TP4 = procedure(T, A, B, C: Integer); stdcall;
TP5 = procedure(T, S, A, B, C: Integer); stdcall;
TP6 = procedure(T, S, D, A, B, C: Integer); stdcall;
var
  dep_00902BC4: TP2;
  dep_00901B8C: Boolean;
  dep_00901B8B: Boolean;
  dep_00902DDC: Cardinal;
  dep_00902BD0: TP4;
  dep_00902C10: TP5;
  dep_00901BD8: Boolean;
  dep_00902A84: TP6;
implementation
end.
