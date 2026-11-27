unit GB006BB3DCf;
interface
type
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TObject;
end;
TOb = class(TObject)
  procedure dep_008364D0(B: Byte; On: Boolean; V: Single);
end;
function dep_00705944: TG;
procedure sub_006BB3DC(O: TOb; B: Byte; V: Single); stdcall;
implementation
procedure TOb.dep_008364D0(B: Byte; On: Boolean; V: Single); begin end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_006BB3DC(O: TOb; B: Byte; V: Single); stdcall;
var L: Single; P: TOb;
begin
  if dep_00705944.F4C <> nil then begin
  P := O;
  if P <> nil then begin
    L := V;
    if L > 0 then P.dep_008364D0(B, True, L)
    else P.dep_008364D0(B, False, 0);
  end;
  end;
end;
end.
