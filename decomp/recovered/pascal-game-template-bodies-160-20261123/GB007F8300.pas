unit GB007F8300;
interface
uses GC008FA508;
type
TF = class(TObject)
  Pad: array[0..3] of Byte;
  F8, FC, F10, F14: Integer;
end;
TX = class(TObject)
  Pad: array[0..$4B] of Byte;
  F50: Boolean;
end;
TM = class(TObject)
  function dep_00859E08(P: Integer): Integer;
  function dep_00859E50(L: Integer): TX;
end;
T190 = class(TObject)
  function dep_0085AF74(P: Integer): TM;
end;
TC4 = class(TObject)
  Pad: array[0..$18B] of Byte;
  F190: T190;
end;
T34 = class(TObject)
  Pad: array[0..$BF] of Byte;
  FC4: TC4;
end;
TQ = class(TObject)
  Pad: array[0..$2F] of Byte;
  F34: T34;
end;
T4C = class(TObject)
  function dep_00859148(L: Integer): TF;
end;
T10 = class(TObject)
  Pad: array[0..$67] of Byte;
  F6C: Integer;
end;
TS = class(TObject)
  Pad: array[0..$B] of Byte;
  F10: T10;
  Pad2: array[0..$37] of Byte;
  F4C: T4C;
  procedure sub_007F8300(P1: Integer; var A, B, C, D: Integer);
end;
implementation
function TM.dep_00859E08(P: Integer): Integer; begin Result := 0; end;
function TM.dep_00859E50(L: Integer): TX; begin Result := nil; end;
function T190.dep_0085AF74(P: Integer): TM; begin Result := nil; end;
function T4C.dep_00859148(L: Integer): TF; begin Result := nil; end;
procedure TS.sub_007F8300(P1: Integer; var A, B, C, D: Integer);
var L8: Integer; M: TM; X: TX; F: TF;
begin
  while False and ((@P1 = nil) or (@L8 = nil)) do ;
  A := 0; B := 0; C := 0; D := 0;
  if (F10 = nil) or (F4C = nil) then Exit;
  M := TQ(dep_008FA508.dep_007101EC).F34.FC4.F190.dep_0085AF74(F10.F6C);
  if M = nil then Exit;
  L8 := M.dep_00859E08(P1);
  X := M.dep_00859E50(L8);
  if (X = nil) or X.F50 then Exit;
  F := F4C.dep_00859148(L8);
  if F = nil then Exit;
  A := F.F8; B := F.FC * 1; C := F.F10 * 1; D := F.F14 * 1;
end;
end.
