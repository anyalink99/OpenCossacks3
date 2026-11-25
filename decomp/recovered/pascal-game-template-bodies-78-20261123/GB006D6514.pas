unit GB006D6514;
{$G+}
interface
uses GC006D6514;
type
TVec4 = record X, Y, Z, W: Single; end;
TPtrArr = array[0..1000] of TObject;
PPtrArr = ^TPtrArr;
TD0089DD0C = class(TObject)
  F4: Integer;
  F8: PPtrArr;
  FC: Integer;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TC = class(TObject)
  function dep_004CA428: TVec4;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Single;
  F3C: Single;
  Pad1: array[0..$5C-$40-1] of Byte;
  F5C: TD0089DD0C;
  function dep_006D6424(O: TObject): Single;
  function dep_006D5E54(O: TObject): Boolean;
  procedure dep_006D6770(I: Integer);
  procedure dep_006D66BC(O: TObject);
  function dep_004CC5C8: TC;
  procedure sub_006D6514;
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
function TC.dep_004CA428: TVec4; begin end;
function TX.dep_006D6424(O: TObject): Single; begin Result := 0; end;
function TX.dep_006D5E54(O: TObject): Boolean; begin Result := False; end;
procedure TX.dep_006D6770(I: Integer); begin end;
procedure TX.dep_006D66BC(O: TObject); begin end;
function TX.dep_004CC5C8: TC; begin Result := nil; end;
procedure TX.sub_006D6514;
var D: Single; L: TD0089DD0C; I: Integer; O: TObject; C: TC;
begin
  for I := F5C.FC - 1 downto 0 do begin
    O := F5C.F8^[I];
    D := dep_006D6424(O);
    if (D > F38) or not dep_006D5E54(O) then
      dep_006D6770(I);
  end;
  C := dep_004CC5C8;
  L := dep_0089D1DC.dep_0089DD0C;
  if (dep_008FA508 <> nil) and (C <> nil) then
    dep_008FA508.dep_00710238.dep_00823584(L, 0, C.dep_004CA428.X, C.dep_004CA428.Z, F3C, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0);
  for I := 0 to L.FC - 1 do begin
    O := L.F8^[I];
    D := dep_006D6424(O);
    if (D <= F38) and dep_006D5E54(O) then
      dep_006D66BC(O);
  end;
  L.Free;
end;
end.
