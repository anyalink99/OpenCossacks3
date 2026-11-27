unit GB00506E60;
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
  procedure sub_00506E60(I: Integer; V: PVecs; L: TL; var A, B, C: TVec);
end;
implementation
function TL.dep_004AA618(I: Integer): Integer; begin Result := 0; end;
procedure TX.sub_00506E60(I: Integer; V: PVecs; L: TL; var A, B, C: TVec);
begin
if L = nil then
begin
case F20 of
  0, 2: begin A := V^[I * 3]; B := V^[I * 3 + 1]; C := V^[I * 3 + 2]; end;
  1: begin A := V^[I]; B := V^[I + 1]; C := V^[I + 2]; end;
  3: begin A := V^[0]; B := V^[I + 1]; C := V^[I + 2]; end;
  4: if I mod 2 = 0 then begin A := V^[(I div 2) * 4]; B := V^[(I div 2) * 4 + 1]; C := V^[(I div 2) * 4 + 2]; end
     else begin A := V^[(I div 2) * 4]; B := V^[(I div 2) * 4 + 2]; C := V^[(I div 2) * 4 + 3]; end;
end;
end
else
begin
case F20 of
  0, 2: begin A := V^[L.dep_004AA618(I * 3)]; B := V^[L.dep_004AA618(I * 3 + 1)]; C := V^[L.dep_004AA618(I * 3 + 2)]; end;
  1: begin A := V^[L.dep_004AA618(I)]; B := V^[L.dep_004AA618(I + 1)]; C := V^[L.dep_004AA618(I + 2)]; end;
  3: begin A := V^[L.dep_004AA618(0)]; B := V^[L.dep_004AA618(I + 1)]; C := V^[L.dep_004AA618(I + 2)]; end;
  4: if I mod 2 = 0 then begin A := V^[L.dep_004AA618((I div 2) * 4)]; B := V^[L.dep_004AA618((I div 2) * 4 + 1)]; C := V^[L.dep_004AA618((I div 2) * 4 + 2)]; end
     else begin A := V^[L.dep_004AA618((I div 2) * 4)]; B := V^[L.dep_004AA618((I div 2) * 4 + 2)]; C := V^[L.dep_004AA618((I div 2) * 4 + 3)]; end;
end;
end;
end;
end.
