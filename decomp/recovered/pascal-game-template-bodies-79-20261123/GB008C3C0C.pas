unit GB008C3C0C;
interface
type
TX = class(TObject)
  Pad0: array[0..583] of Byte;
  F24C: Integer;
  procedure dep_0047916C;
  procedure dep_00478FCC;
end;
PArr = ^TArr;
TArr = array[0..1000] of TX;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
end;
TG = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TX;
end;
PG = ^TG;
TV008C3C0C = class(TX)
  procedure M;
end;
var
  dep_009059BC: TX;
  dep_009059C0: TL;
  dep_008FC6AC: PG;
function dep_008C3A98: TL;
implementation
procedure TX.dep_0047916C; begin end;
procedure TX.dep_00478FCC; begin end;
function dep_008C3A98: TL; begin Result := nil; end;
procedure TV008C3C0C.M;
var I: Integer;
begin
  if (dep_009059BC <> nil) and (dep_008FC6AC^.F44 <> dep_009059BC) and (Self <> dep_009059BC) then
  begin
    dep_009059BC.F24C := 2;
    dep_009059BC.dep_0047916C;
    dep_009059BC.dep_00478FCC;
  end;
  if dep_009059C0 <> nil then
    for I := 0 to dep_009059C0.FC - 1 do
      if (dep_008C3A98.F8^[I] <> dep_008FC6AC^.F44) and (Self <> dep_008C3A98.F8^[I]) then
      begin
        dep_008C3A98.F8^[I].F24C := 2;
        dep_008C3A98.F8^[I].dep_0047916C;
        dep_008C3A98.F8^[I].dep_00478FCC;
      end;
end;
end.
