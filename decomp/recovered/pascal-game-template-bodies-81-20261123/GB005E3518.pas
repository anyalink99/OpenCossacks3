unit GB005E3518;
interface
type
TX = class(TObject)
  function dep_00899DBC(A, B, C, D: Integer): TObject;
  procedure dep_0089940C(P: TObject);
end;
TD008986C0 = class(TX) constructor dep_008986C0; end;
TD008986C0C = class of TD008986C0;
TS = class(TObject) public
  F4, F8, FC, F10, F14, F18, F1C, F20, F24, F28, F2C, F30, F34, F38, F3C, F40, F44: Integer; F48: Pointer;
  procedure dep_005E2AE0(A: TObject; B, C: Integer);
  procedure dep_005E3108(A: TObject);
  procedure sub_005E3518(P: TObject);
end;
var
  dep_00894E68: TD008986C0C;
implementation
function TX.dep_00899DBC(A, B, C, D: Integer): TObject; begin Result := nil; end;
procedure TX.dep_0089940C(P: TObject); begin end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TS.dep_005E2AE0(A: TObject; B, C: Integer); begin end;
procedure TS.dep_005E3108(A: TObject); begin end;
procedure TS.sub_005E3518(P: TObject);
var L: TX;
begin
  if P = nil then Exit;
  if F48 <> nil then dep_005E2AE0(TObject(F48), 0, 0);
  L := dep_00894E68.dep_008986C0;
  dep_005E3108(L.dep_00899DBC(0, 0, 0, 0));
  L.dep_0089940C(P);
  L.Destroy;
end;
end.
