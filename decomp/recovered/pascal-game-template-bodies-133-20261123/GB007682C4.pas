//007682C4 186 GB007682C4.TX.sub_007682C4 @TX.sub_007682C4
unit GB007682C4;
interface
type
TPA = array of Pointer;
TQ = class(TObject)
  procedure dep_007059F0(const A: array of Pointer);
end;
TR = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TQ;
end;
TG = class(TObject)
  function dep_0070E9FC(P: Pointer): TR;
end;
TF = class(TObject)
  procedure dep_008638E0(P: Pointer);
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TF;
  Pad1: array[$44..$57] of Byte;
  F5C: Pointer;
  Pad2: array[$5C..$63] of Byte;
  F68: TR;
  Pad3: array[$68..$6B] of Byte;
  F6C: Boolean;
  procedure dep_007681BC(P: Pointer);
  procedure sub_007682C4(P: Pointer);
end;
function dep_00705944: TG;
implementation
procedure TQ.dep_007059F0(const A: array of Pointer); begin end;
function TG.dep_0070E9FC(P: Pointer): TR; begin Result := nil; end;
procedure TF.dep_008638E0(P: Pointer); begin end;
procedure TX.dep_007681BC(P: Pointer); begin end;
function dep_00705944: TG; begin Result := nil; end;
procedure TX.sub_007682C4(P: Pointer);
var L: array of Pointer;
begin
  if F5C = nil then Exit;
  if F6C then begin
    if F68 = nil then F68 := dep_00705944.dep_0070E9FC(F5C);
    if F68 = nil then Exit;
    SetLength(L, 2);
    L[0] := Self;
    L[1] := P;
    F68.F14.dep_007059F0(L);
  end else begin
    dep_007681BC(P);
    F40.dep_008638E0(F5C);
  end;
end;
end.
