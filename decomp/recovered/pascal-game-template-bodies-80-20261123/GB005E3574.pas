unit GB005E3574;
//keep ["TC00894E68"]
interface
type
TC00894E68 = class(TObject)
  constructor dep_008986C0;
  procedure dep_008990CC(P: Pointer);
  function dep_008990A4(I: Integer): Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Pointer;
  F44: Pointer;
  Pad1: array[0..$58-$48-1] of Byte;
  F58: Pointer;
  Pad2: array[0..$68-$5C-1] of Byte;
  F68: Pointer;
  procedure dep_005E2B68(P: Pointer);
  procedure dep_005E2AE0(A: TObject; B, C: Integer);
  procedure sub_005E3574(P: Pointer);
end;
function dep_004C3618(P: Pointer): Boolean;
implementation
constructor TC00894E68.dep_008986C0; begin end;
procedure TC00894E68.dep_008990CC(P: Pointer); begin end;
function TC00894E68.dep_008990A4(I: Integer): Pointer; begin Result := nil; end;
procedure TX.dep_005E2B68(P: Pointer); begin end;
procedure TX.dep_005E2AE0(A: TObject; B, C: Integer); begin end;
function dep_004C3618(P: Pointer): Boolean; begin Result := False; end;
procedure TX.sub_005E3574(P: Pointer);
var L: TC00894E68;
begin
  if dep_004C3618(P) then begin
    L := TC00894E68.dep_008986C0;
    L.dep_008990CC(P);
    if L.dep_008990A4(0) <> nil then
      dep_005E2B68(L.dep_008990A4(0));
    L.Destroy;
    if F40 <> nil then dep_005E2AE0(TObject(F40), 0, 0);
    if F58 <> nil then dep_005E2AE0(TObject(F58), 0, 0);
    if F68 <> nil then dep_005E2AE0(TObject(F68), 0, 0);
    if F44 <> nil then dep_005E2AE0(TObject(F44), 0, 0);
  end;
end;
end.
