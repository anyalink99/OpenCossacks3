unit GB0084F774;
//sym TXCliffBlock.HeightGet
interface
type
TVec3 = record X, Y, Z: Single; end;
TMat = record D: array[0..15] of Single; end;
TB = class(TObject)
  procedure dep_00509758(var A, B: TVec3);
end;
TQ = class(TObject)
  Pad: array[0..$20-5] of Byte;
  F20: Single;
end;
TXCliffBlock = class(TObject)
  Pad: array[0..$50-5] of Byte;
  F50: TQ;
  Pad2: array[0..$A4-$54-1] of Byte;
  FA4: TB;
  Pad3: array[0..$C0-$A8-1] of Byte;
  FC0: Single;
  function dep_004CC268: TMat;
  function HeightGet: Single;
end;
function dep_004A4910(const V: TVec3; const M: TMat): TVec3;
implementation
procedure TB.dep_00509758(var A, B: TVec3); begin end;
function TXCliffBlock.dep_004CC268: TMat; begin end;
function dep_004A4910(const V: TVec3; const M: TMat): TVec3; begin end;
function TXCliffBlock.HeightGet: Single;
var
  A, B: TVec3;
begin
  Result := 0;
  if FA4 <> nil then begin
    FA4.dep_00509758(A, B);
    A := dep_004A4910(A, dep_004CC268);
    B := dep_004A4910(B, dep_004CC268);
    Result := (B.Z - A.Z) * F50.F20 + FC0;
  end;
  if Result <= 0 then Result := 1;
end;
end.
