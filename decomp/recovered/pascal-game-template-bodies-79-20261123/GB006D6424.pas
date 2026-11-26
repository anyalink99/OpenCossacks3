unit GB006D6424;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TOb = class(TObject)
  function dep_004CA428: TVec4;
  function dep_004CA7DC: Single;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$15-$4-1] of Byte;
  F15: Boolean;
  F16: Boolean;
  Pad1: array[0..$18-$17-1] of Byte;
  F18: Single;
  F1C: Boolean;
  Pad2: array[0..$20-$1D-1] of Byte;
  F20: Single;
  Pad3: array[0..$34-$24-1] of Byte;
  F34: Single;
  F38: Single;
  function dep_004CC5C8: TOb;
  function sub_006D6424(P: TOb): Single;
end;
{$A8}
function dep_004A39B0(const A, B: TVec4): Single;
function dep_004A3930(const A, B: TVec4): Single;
implementation
function TOb.dep_004CA428: TVec4; begin end;
function TOb.dep_004CA7DC: Single; begin Result := 0; end;
function TX.dep_004CC5C8: TOb; begin Result := nil; end;
function dep_004A39B0(const A, B: TVec4): Single; begin Result := 0; end;
function dep_004A3930(const A, B: TVec4): Single; begin Result := 0; end;
function TX.sub_006D6424(P: TOb): Single;
var O: TOb;
begin
  O := dep_004CC5C8;
  if (O <> nil) and (P <> nil) then
  begin
    if F15 then
      Result := dep_004A39B0(O.dep_004CA428, P.dep_004CA428)
    else
      Result := dep_004A3930(O.dep_004CA428, P.dep_004CA428);
    if F16 then Result := Result - P.dep_004CA7DC * F18;
    if F1C then Result := Result - O.dep_004CA7DC * F20;
    if Result < F34 then Result := F34;
  end
  else
    Result := F38 * F38;
end;
end.
