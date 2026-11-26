unit GB00864BB8;
interface
type
TA = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TM = class(TObject)
  function dep_00732414(A: TA; I: Integer): Boolean;
end;
TN = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TM;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TN;
  F50: TA;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure sub_00864BB8(A: TA; B: Integer);
end;
function dep_00705944: TG;
implementation
function TM.dep_00732414(A: TA; I: Integer): Boolean; begin Result := False; end;
function dep_00705944: TG; begin Result := nil; end;
procedure TX.sub_00864BB8(A: TA; B: Integer);
var SaveA: Integer;
begin
  if dep_00705944.F4C.F6C.dep_00732414(A, F1C) then begin
    SaveA := A.F10;
    A.F10 := B;
    B := Integer(dep_00705944.F50);
    dep_00705944.F50 := A;
    V2;
    dep_00705944.F50 := TA(B);
    A.F10 := SaveA;
  end;
end;
end.
