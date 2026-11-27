unit GB00507300;
interface
type
TVec = record X, Y, Z: Single; end;
PVecs = ^TVecs;
TVecs = array[0..100000] of TVec;
TL = class(TObject)
  function dep_004AA618(I: Integer): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Byte;
  procedure sub_00507300(I: Integer; V: PVecs; L: TL; var A, B, C: TVec);
end;
implementation
function TL.dep_004AA618(I: Integer): Integer; begin Result := 0; end;
procedure TX.sub_00507300(I: Integer; V: PVecs; L: TL; var A, B, C: TVec);
begin
if L = nil then
begin
case F20 of
  0, 2: begin V^[I * 3] := A; V^[I * 3 + 1] := B; V^[I * 3 + 2] := C; end;
  1: begin V^[I] := A; V^[I + 1] := B; V^[I + 2] := C; end;
  3: begin V^[0] := A; V^[I + 1] := B; V^[I + 2] := C; end;
  4: if I mod 2 = 0 then begin V^[(I div 2) * 4] := A; V^[(I div 2) * 4 + 1] := B; V^[(I div 2) * 4 + 2] := C; end
     else begin V^[(I div 2) * 4] := A; V^[(I div 2) * 4 + 2] := B; V^[(I div 2) * 4 + 3] := C; end;
end;
end
else
begin
case F20 of
  0, 2: begin V^[L.dep_004AA618(I * 3)] := A; V^[L.dep_004AA618(I * 3 + 1)] := B; V^[L.dep_004AA618(I * 3 + 2)] := C; end;
  1: begin V^[L.dep_004AA618(I)] := A; V^[L.dep_004AA618(I + 1)] := B; V^[L.dep_004AA618(I + 2)] := C; end;
  3: begin V^[L.dep_004AA618(0)] := A; V^[L.dep_004AA618(I + 1)] := B; V^[L.dep_004AA618(I + 2)] := C; end;
  4: if I mod 2 = 0 then begin V^[L.dep_004AA618((I div 2) * 4)] := A; V^[L.dep_004AA618((I div 2) * 4 + 1)] := B; V^[L.dep_004AA618((I div 2) * 4 + 2)] := C; end
     else begin V^[L.dep_004AA618((I div 2) * 4)] := A; V^[L.dep_004AA618((I div 2) * 4 + 2)] := B; V^[L.dep_004AA618((I div 2) * 4 + 3)] := C; end;
end;
end;
end;
end.
