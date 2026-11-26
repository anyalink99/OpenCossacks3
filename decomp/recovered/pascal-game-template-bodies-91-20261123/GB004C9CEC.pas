unit GB004C9CEC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TA = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Single;
end;
TB = class(TObject)
  Pad0: array[0..$13C-5] of Byte;
  F13C: TA;
end;
TC = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TB;
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TC;
  function dep_004CA218: TVec4;
  procedure sub_004C9CEC(const A: TVec4; B: Integer);
end;
procedure dep_004C94A8(const A: TVec4; B: Integer; S: Single);
implementation
function TX.dep_004CA218: TVec4; begin end;
procedure dep_004C94A8(const A: TVec4; B: Integer; S: Single); begin end;
procedure TX.sub_004C9CEC(const A: TVec4; B: Integer);
begin
  dep_004C94A8(A, B, F5C.F50.F13C.FA4 / dep_004CA218.X);
end;
end.
