//@TS.sub_00618C34
unit GB00618C34;
interface
type
TD00862740 = class(TObject)
  constructor dep_00862740;
  procedure dep_00863EB8(X: Pointer);
end;
TD00862740C = class of TD00862740;
TS = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TD00862740;
  Pad: array[$10..$1B] of Byte;
  F1C: Boolean;
  procedure dep_00618C00;
  procedure sub_00618C34(X: Pointer);
end;
var dep_0086245C: TD00862740C;
implementation
constructor TD00862740.dep_00862740; begin end;
procedure TD00862740.dep_00863EB8(X: Pointer); begin end;
procedure TS.dep_00618C00; begin end;
procedure TS.sub_00618C34(X: Pointer);
begin
  dep_00618C00;
  FC := dep_0086245C.dep_00862740;
  FC.dep_00863EB8(X);
  F1C := False;
end;
end.
