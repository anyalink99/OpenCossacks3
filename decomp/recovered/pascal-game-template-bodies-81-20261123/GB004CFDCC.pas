unit GB004CFDCC;
interface
type
TB = class(TObject)
  procedure dep_004C02CC(P: Pointer);
end;
TA = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TB;
end;
TP = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Pointer;
end;
TD0089DD0C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  constructor dep_0089DD0C;
  function dep_0089DF38(P: TP): Integer;
  function dep_0089DD90(P: TP): Integer;
  function dep_0089DF30(I: Integer): TA;
end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TB;
  Pad1: array[0..3] of Byte;
  F48: TD0089DD0C;
  procedure sub_004CFDCC(A: TP);
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
procedure TB.dep_004C02CC(P: Pointer); begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
function TD0089DD0C.dep_0089DF38(P: TP): Integer; begin Result := 0; end;
function TD0089DD0C.dep_0089DD90(P: TP): Integer; begin Result := 0; end;
function TD0089DD0C.dep_0089DF30(I: Integer): TA; begin Result := nil; end;
procedure TX.sub_004CFDCC(A: TP);
begin
  if F48 = nil then
    F48 := dep_0089D1DC.dep_0089DD0C;
  if F48.dep_0089DF38(A) < 0 then begin
    F48.dep_0089DD90(A);
    if F40 = nil then
      F40 := F48.dep_0089DF30(0).F20;
    if (F48.FC > 1) and (F40 <> nil) then
      F40.dep_004C02CC(A.F20);
  end;
end;
end.
