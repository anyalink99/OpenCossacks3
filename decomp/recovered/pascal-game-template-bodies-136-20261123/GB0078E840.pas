unit GB0078E840;
//sym TX.sub_0078E840
interface
type
TC = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TObject;
end;
TB = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TC;
end;
TX = class(TObject)
  F4: TB;
  Pad0: array[0..$1C-9] of Byte;
  F1C: Byte;
  Pad1: array[0..$7D-$1D-1] of Byte;
  F7D: Boolean;
  F7E: Boolean;
  function dep_0078E2F8: Boolean;
  function dep_0078E2EC: Byte;
  procedure dep_0078EAA0(P: TObject);
  procedure dep_0078EB28(P: TObject);
  procedure sub_0078E840(P: TObject);
end;
function dep_007323EC(O: TObject): Boolean;
implementation
function dep_007323EC(O: TObject): Boolean; begin Result := False; end;
function TX.dep_0078E2F8: Boolean; begin Result := False; end;
function TX.dep_0078E2EC: Byte; begin Result := 0; end;
procedure TX.dep_0078EAA0(P: TObject); begin end;
procedure TX.dep_0078EB28(P: TObject); begin end;
procedure TX.sub_0078E840(P: TObject);
begin
  if dep_0078E2F8 and (F1C <> 0) and (dep_0078E2EC <> 0) and (dep_007323EC(F4.F34.F6C) or F7D)
    and ((dep_0078E2EC <> 1) or F7E) and ((F1C = 1) or (F1C = 2)) then begin
    dep_0078EAA0(P);
    dep_0078EB28(P);
  end;
end;
end.
