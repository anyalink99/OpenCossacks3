unit GB00553484;
interface
type
TMatrix = array[0..15] of Single;
TMatArr = array[0..1000] of TMatrix;
PMatArr = ^TMatArr;
PInteger = ^Integer;
TL = class(TObject)
  function dep_004F7CC8: PMatArr;
end;
TV00553484 = class(TObject)
  Pad0: array[0..$F0-5] of Byte;
  FF0: Integer;
  FF4: Single;
  Pad1: array[0..$124-$F8-1] of Byte;
  F124: Integer;
  F128: Integer;
  F12C: Integer;
  Pad2: array[0..$144-$130-1] of Byte;
  F144: TL;
  Pad3: array[0..$14C-$148-1] of Byte;
  F14C: Integer;
  procedure sub_00553484;
end;
var dep_008F6204: Integer;
function dep_004A6E64(X, Lo, Hi: Single): Single;
procedure dep_004A2C34(const M1, M2: TMatrix; T: Single; var R: TMatrix);
procedure dep_004AFD7C(P: Pointer); stdcall;
implementation
function TL.dep_004F7CC8: PMatArr; begin Result := nil; end;
function dep_004A6E64(X, Lo, Hi: Single): Single; begin Result := 0; end;
procedure dep_004A2C34(const M1, M2: TMatrix; T: Single; var R: TMatrix); begin end;
procedure dep_004AFD7C(P: Pointer); stdcall; begin end;
procedure TV00553484.sub_00553484;
var A, B: Integer; T: Single; M: TMatrix; K, D, E: Integer; P, Q: ^TMatrix;
begin
  if F124 > -1 then
  begin
    A := FF0 div F14C;
    B := (F14C - 1 + F128) div F14C;
    D := (F12C - (F14C - 1)) div F14C;
    K := F124 div F14C;
    T := dep_004A6E64((D - (K + FF4)) / (D - B), 0, 1);
    P := @F144.dep_004F7CC8^[A];
    Q := @F144.dep_004F7CC8^[K];
    dep_004A2C34(P^, Q^, T, M);
    dep_004AFD7C(@M);
    Inc(dep_008F6204);
  end
  else
    dep_004AFD7C(@F144.dep_004F7CC8^[FF0 div F14C]);
end;
end.
