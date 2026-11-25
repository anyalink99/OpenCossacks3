unit GB007AE178;
interface
type
TVec = record X, Y, Z: Single; end;
TV007AE178 = class(TObject)
  Pad0: array[0..603] of Byte;
  F260: Single;
  F264: Single;
  Pad1: array[0..151] of Byte;
  F300: TVec;
  F30C: TVec;
  Pad2: array[0..7] of Byte;
  F320: Single;
  Pad3: array[0..131] of Byte;
  F3A8: Single;
  procedure sub_007AE178;
end;
procedure dep_004A328C(var V: TVec);
function dep_004A368C(const V: TVec; A: Single): TVec;
function dep_004A2338(const A, B: TVec): TVec;
function dep_004A2504(const A, B: TVec): TVec;
function dep_004A2B6C(A, B, C: Single): Single;
implementation
procedure dep_004A328C(var V: TVec); begin end;
function dep_004A368C(const V: TVec; A: Single): TVec; begin end;
function dep_004A2338(const A, B: TVec): TVec; begin end;
function dep_004A2504(const A, B: TVec): TVec; begin end;
function dep_004A2B6C(A, B, C: Single): Single; begin Result := 0; end;
procedure TV007AE178.sub_007AE178;
var S: Single; V, Q: TVec;
begin
  if F3A8 > 0 then begin
    V := F300;
    V.Y := 0;
    dep_004A328C(V);
    Q := dep_004A368C(V, -F3A8);
    F30C := dep_004A2338(F30C, Q);
    S := dep_004A2B6C(F260, F264, F320);
    Q := dep_004A368C(V, -S);
    F30C := dep_004A2504(F30C, Q);
    F3A8 := S;
  end else
    F3A8 := dep_004A2B6C(F260, F264, F320);
end;
end.
