unit GB00553344;
interface
type
TMat = array[0..15] of Single;
TX = class(TObject)
  Pad0: array[0..$F0-5] of Byte;
  FF0: Integer;
  FF4: Single;
  Pad1: array[0..$124-$F8-1] of Byte;
  F124: Integer;
  F128: Integer;
  F12C: Integer;
  Pad2: array[0..$14C-$130-1] of Byte;
  F14C: Integer;
  function dep_00551BD8: Integer;
  function dep_00551BA0: Integer;
  procedure dep_00552E8C(X, Y: Integer; S: Single; var M: TMat);
  procedure sub_00553344;
end;
var dep_008F6208: Integer;
function dep_004A6E64(V, A, B: Single): Single;
procedure dep_004A2C34(const A, B: TMat; var C: TMat; T: Single);
procedure dep_004AFD7C(P: Pointer); stdcall;
implementation
function TX.dep_00551BD8: Integer; begin Result := 0; end;
function TX.dep_00551BA0: Integer; begin Result := 0; end;
procedure TX.dep_00552E8C(X, Y: Integer; S: Single; var M: TMat); begin end;
function dep_004A6E64(V, A, B: Single): Single; begin Result := 0; end;
procedure dep_004A2C34(const A, B: TMat; var C: TMat; T: Single); begin end;
procedure dep_004AFD7C(P: Pointer); stdcall; begin end;
procedure TX.sub_00553344;
var W, A, B: Integer; T: Single; M1, M2, M3: TMat; Y, X, M: Integer;
begin
  X := FF0 div F14C;
  Y := dep_00551BD8 div F14C;
  M := F14C;
  if F124 > -1 then begin
    A := (M - 1 + F128) div M;
    B := (F12C - (M - 1)) div M;
    M := F124 div M;
    W := dep_00551BA0 div F14C;
    T := dep_004A6E64((B - (M + FF4)) / (B - A), 0, 1);
    dep_00552E8C(X, Y, FF4, M1);
    dep_00552E8C(M, W, FF4, M2);
    dep_004A2C34(M1, M2, M3, T);
    Inc(dep_008F6208);
  end else
    dep_00552E8C(X, Y, FF4, M3);
  dep_004AFD7C(@M3);
end;
end.
