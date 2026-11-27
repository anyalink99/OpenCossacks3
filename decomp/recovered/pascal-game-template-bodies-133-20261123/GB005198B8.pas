unit GB005198B8;
interface
uses Variants;
type
TObj = class(TObject) end;
TQ = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Byte;
end;
TP = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TQ;
  procedure dep_00517C98;
end;
TX = class(TObject)
  function dep_005199B4(P: TP; A: Integer; var O: TObj; var V: Variant): Boolean;
  function sub_005198B8(P1: TP; P2: Integer; var O: TObj; var V: Variant): Boolean;
end;
function dep_0051F30C(O: TObj): Boolean;
implementation
procedure TP.dep_00517C98; begin end;
function TX.dep_005199B4(P: TP; A: Integer; var O: TObj; var V: Variant): Boolean; begin Result := False; end;
function dep_0051F30C(O: TObj): Boolean; begin Result := False; end;
function TX.sub_005198B8(P1: TP; P2: Integer; var O: TObj; var V: Variant): Boolean;
var B: Byte; L: TObj; Tmp: Variant;
begin
  Result := dep_005199B4(P1, P2, L, Tmp);
  B := P1.F28.F20;
  while Result and (B in [$1D]) and dep_0051F30C(L) do
  begin
    P1.dep_00517C98;
    Result := False;
    if not dep_005199B4(P1, P2, O, V) then Break;
    if not dep_0051F30C(O) then Break;
    Tmp := Boolean(Tmp) and Boolean(V);
    B := P1.F28.F20;
    Result := True;
  end;
  V := Tmp;
  O := L;
end;
end.
