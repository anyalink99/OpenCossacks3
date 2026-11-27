unit GB00796FE4d;
interface
type
TVec3 = record X, Y, Z: Single; end;
TCol = class(TObject)
  function dep_0084B714(const S, T: TVec3; Len: Single; var O, H: TVec3): Byte;
end;
TP = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: TCol;
end;
TS = class(TObject)
  function sub_00796FE4(P: TP; const V, A, B: TVec3; var O: TVec3): Boolean;
end;
procedure dep_004A2504(const A, B: TVec3; var R: TVec3);
function dep_004A3264(const V: TVec3): Single;
function dep_004A368C(const V: TVec3; F: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
function TCol.dep_0084B714(const S, T: TVec3; Len: Single; var O, H: TVec3): Byte; begin Result := 0; end;
procedure dep_004A2504(const A, B: TVec3; var R: TVec3); begin end;
function dep_004A3264(const V: TVec3): Single; begin Result := 0; end;
function dep_004A368C(const V: TVec3; F: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function TS.sub_00796FE4(P: TP; const V, A, B: TVec3; var O: TVec3): Boolean;
var
  Len: Single;
  S, T, H, D: TVec3;
  DP: Pointer;
  procedure dep_00796F18;
  var
    Q: TObject;
  begin
    Q := Self;
    if Q = nil then Len := 0;
  end;
begin
  dep_004A2504(A, V, D);
  Len := dep_004A3264(D);
  if 1E-5 < Len then
    Len := Sqrt(Len)
  else
  begin
    Result := False;
    O := V;
    Exit;
  end;
  S := V;
  T := B;
  DP := @B;
  DP := @B;
  Result := P.F10C.dep_0084B714(S, T, Len, O, H) <> 0;
  if not Result then
  begin
    D := dep_004A2338(V, dep_004A368C(B, Len));
    O := D;
  end;
  dep_00796F18;
end;
end.
