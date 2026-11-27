unit GB0059B13C;
interface
type
TVec = record X, Y, Z: Single; end;
TXArrowBrush = class(TObject)
  Pad0: array[4..$D7] of Byte;
  FD8: TVec;
  FE4: TVec;
  function GetAngle: Single;
end;
procedure dep_004A2188(var V: TVec; X, Y, Z: Single);
procedure dep_004A2504(const A, B: TVec; var R: TVec);
function dep_004A3264(const V: TVec): Single;
function dep_004A368C(const V: TVec; S: Single): TVec;
function dep_004A3528(const A, B: TVec): Single;
function dep_004A67B8(S: Single): Single;
function dep_004A6520(S: Single): Single;
procedure dep_004A2A60(const A, B: TVec; var R: TVec);
implementation
procedure dep_004A2188(var V: TVec; X, Y, Z: Single); begin end;
procedure dep_004A2504(const A, B: TVec; var R: TVec); begin end;
function dep_004A3264(const V: TVec): Single; begin Result := 0; end;
function dep_004A368C(const V: TVec; S: Single): TVec; begin end;
function dep_004A3528(const A, B: TVec): Single; begin Result := 0; end;
function dep_004A67B8(S: Single): Single; begin Result := 0; end;
function dep_004A6520(S: Single): Single; begin Result := 0; end;
procedure dep_004A2A60(const A, B: TVec; var R: TVec); begin end;
function TXArrowBrush.GetAngle: Single;
var L: Single; A, D, C: TVec;
begin
  dep_004A2188(A, 0, 0, 1);
  dep_004A2504(FD8, FE4, D);
  D.Y := 0;
  L := dep_004A3264(D);
  if 1E-5 < L then
  begin
    Result := dep_004A6520(dep_004A67B8(dep_004A3528(A, dep_004A368C(D, 1 / Sqrt(L)))));
    dep_004A2A60(D, A, C);
    if C.Y >= 0 then
      Result := 360 - Result;
  end
  else
    Result := 0;
end;
end.
