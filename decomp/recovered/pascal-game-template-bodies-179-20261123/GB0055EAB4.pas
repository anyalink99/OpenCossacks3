unit GB0055EAB4;
{$G+}
interface
uses GC0055EAB4;
type
TVector3 = record X, Y, Z: Single; end;
PVector3 = ^TVector3;
TV4 = record X, Y, Z, W: Single; end;
TVArr = array[0..0] of TVector3;
PVArr = ^TVArr;
TBuf = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: PVArr;
end;
TAnim = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
end;
TSet = class(TObject)
  function dep_0055E8FC(A: Single): TAnim;
end;
TCfg = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: Byte;
  Pad1: array[0..$78-$71-1] of Byte;
  F78: TSet;
  Pad2: array[0..$88-$7C-1] of Byte;
  F88: Word;
  Pad3: array[0..$90-$8A-1] of Byte;
  F90: Single;
  F94: Single;
end;
{$A4}
TImposter = class(TObject)
  F4: Integer;
  F8: TCfg;
  Pad0: array[0..$7C-$C-1] of Byte;
  F7C: TBuf;
  F80: TBuf;
  F84: TBuf;
  Pad1: array[0..$C0-$88-1] of Byte;
  FC0: TV4;
  FD0: TV4;
  FE0: TV4;
  FF0: TV4;
  F100: TVector3;
  procedure Update(const M: TV4; const P: TVector3; S: Single; Index: Integer);
end;
function dep_004A31C8(A, B: Single): Extended;
function dep_004A6848(A, B: Single): Extended;
function dep_004A6AA0(A: Single): Integer;
function dep_004A6A5C(A: Single): Integer;
procedure dep_004A6F88(Dividend: Integer; Divisor: Word; var Result, Remainder: Word);
procedure dep_004A2968(const V1, V2: TV4; const F: Single; var R: TV4);
implementation
function TSet.dep_0055E8FC(A: Single): TAnim; begin Result := nil; end;
function dep_004A31C8(A, B: Single): Extended; begin Result := 0; end;
function dep_004A6848(A, B: Single): Extended; begin Result := 0; end;
function dep_004A6AA0(A: Single): Integer; begin Result := 0; end;
function dep_004A6A5C(A: Single): Integer; begin Result := 0; end;
procedure dep_004A6F88(Dividend: Integer; Divisor: Word; var Result, Remainder: Word); begin end;
procedure dep_004A2968(const V1, V2: TV4; const F: Single; var R: TV4); begin end;
procedure TImposter.Update(const M: TV4; const P: TVector3; S: Single; Index: Integer);
var
  R, Q: Word;
  W, H, A: Single;
  O: TAnim;
  Y1, X1, Y0, X0: Single;
  C: TCfg;
  K, J: Integer;
  V: TV4;
  T: TVector3;
begin
  C := F8;
  O := C.F78.dep_0055E8FC(P.Y / dep_004A31C8(P.X, P.Z));
  A := dep_004A6848(P.Z, P.X) + dep_008F4BDC;
  A := A - dep_004A6AA0(A * dep_008F4BF8) * 2 * Pi;
  K := dep_004A6A5C(O.FC * A * dep_008F4BF8);
  if K < 0 then K := 0
  else if K >= O.FC then K := O.FC - 1;
  K := K + O.F14;
  W := C.F90;
  H := C.F94;
  dep_004A6F88(K, C.F88, Q, R);
  X0 := R * W;
  Y0 := Q * H;
  X1 := X0 + W;
  Y1 := Y0 + H;
  J := Index * 4;
  T.X := X1;
  T.Y := Y1;
  T.Z := 0;
  F80.F24^[J] := T;
  dep_004A2968(M, FC0, S, V);
  F7C.F24^[J] := PVector3(@V)^;
  T.X := X0;
  T.Y := Y1;
  T.Z := 0;
  F80.F24^[J + 1] := T;
  dep_004A2968(M, FD0, S, V);
  F7C.F24^[J + 1] := PVector3(@V)^;
  T.X := X0;
  T.Y := Y0;
  T.Z := 0;
  F80.F24^[J + 2] := T;
  dep_004A2968(M, FE0, S, V);
  F7C.F24^[J + 2] := PVector3(@V)^;
  T.X := X1;
  T.Y := Y0;
  T.Z := 0;
  F80.F24^[J + 3] := T;
  dep_004A2968(M, FF0, S, V);
  F7C.F24^[J + 3] := PVector3(@V)^;
  J := J;
  if F8.F70 = 2 then
  begin
    F84.F24^[J] := F100;
    F84.F24^[J + 1] := F100;
    F84.F24^[J + 2] := F100;
    F84.F24^[J + 3] := F100;
  end;
end;
end.
