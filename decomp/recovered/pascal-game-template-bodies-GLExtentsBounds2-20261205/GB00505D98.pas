unit GB00505D98;
interface
type
PInteger = ^Integer;
TVec3 = array[0..2] of Single;
PVec3 = ^TVec3;
TMat = array[0..3, 0..3] of Single;
PMats = ^TMats;
TMats = array[0..1023] of TMat;
PVec3s = ^TVec3s;
TVec3s = array[0..65535] of TVec3;
TE = record
  F0: Integer;
  F4: Single;
end;
PEs = ^TEs;
TEs = array[0..65535] of TE;
PPEs = ^TPEs;
TPEs = array[0..65535] of PEs;
{$A1}
TFC = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PVec3s;
end;
TB = class(TObject)
  function dep_004F7CC8: PMats;
end;
T60 = class(TObject)
  function dep_004F8404(I: Integer): TB;
end;
TX = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TFC;
  Pad1: array[0..$60-$10-1] of Byte;
  F60: T60;
  F64: PPEs;
  Pad2: array[0..$70-$68-1] of Byte;
  F70: Integer;
  procedure sub_00505D98(P1: Integer; var Mn: TVec3; var Mx: TVec3);
end;
{$A8}
const
  { GLScene's extent seeds (GLVectorFileObjects TMeshObject.GetExtents: names, type and values; 1e50 overflows Single
    to +/-Inf as natively). GLScene declares them local to GetExtents; declared at unit level here so that the
    compile publishes them (COORDINATOR Q-DATA11-1); values, type and placement proved by the compile. }
  cBigValue: Single = 1e50;
  cSmallValue: Single = -1e50;
var
  dep_008FC308: PVec3;
procedure dep_004A2188(var R: TVec3; X, Y, Z: Single);
function dep_004A4910(const V: TVec3; const M: TMat): TVec3;
procedure dep_004A2694(var R: TVec3; const V: TVec3; var F: Single);
implementation
procedure dep_004A2188(var R: TVec3; X, Y, Z: Single); begin end;
function dep_004A4910(const V: TVec3; const M: TMat): TVec3; begin end;
procedure dep_004A2694(var R: TVec3; const V: TVec3; var F: Single); begin end;
function TB.dep_004F7CC8: PMats; begin Result := nil; end;
function T60.dep_004F8404(I: Integer): TB; begin Result := nil; end;
procedure TX.sub_00505D98(P1: Integer; var Mn: TVec3; var Mx: TVec3);
var
  L: Integer;
  M: PMats;
  S: Single;
  V, W: TVec3;
  J, K: Integer;
begin
  J := J;
  dep_004A2188(Mn, cBigValue, cBigValue, cBigValue);
  dep_004A2188(Mx, cSmallValue, cSmallValue, cSmallValue);
  for L := FC.F8 - 1 downto 0 do
  begin
    V := dep_008FC308^;
    for J := 0 to F70 - 1 do
      with F64^[L]^[J] do
      begin
        if PInteger(@F4)^ = 0 then Break;
        M := F60.dep_004F8404(F0).dep_004F7CC8;
        dep_004A2694(V, dep_004A4910(FC.F24^[L], M^[P1]), F4);
      end;
    W := V;
    for K := 0 to 2 do
    begin
      S := W[K];
      if S < Mn[K] then Mn[K] := S;
      if S > Mx[K] then Mx[K] := S;
    end;
  end;
end;
end.
