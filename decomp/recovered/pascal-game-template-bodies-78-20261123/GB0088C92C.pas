unit GB0088C92C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TS = record S: Single; end;
TK = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec4;
end;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TK;
  Pad1: array[0..$14-$10-1] of Byte;
  F14: Single;
  F18: Single;
  F1C: Single;
end;
TItemArr = array[0..1000] of TItem;
PItemArr = ^TItemArr;
TL = class(TObject)
  F4: PItemArr;
end;
TC = class(TObject)
  function dep_00425DDC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: TC;
  F8C: TL;
  Pad1: array[0..$94-$90-1] of Byte;
  F94: TK;
  Pad2: array[0..$A0-$98-1] of Byte;
  FA0: Boolean;
  Pad3: array[0..$A4-$A1-1] of Byte;
  FA4: TS;
  FA8: Single;
  FAC: Single;
  FB0: Single;
  procedure sub_0088C92C(var P: Single; var R: TVec4);
end;
procedure dep_004A2DF4(const A, B: TVec4; var R: TVec4; T: Single);
implementation
function TC.dep_00425DDC: Integer; begin Result := 0; end;
procedure dep_004A2DF4(const A, B: TVec4; var R: TVec4; T: Single); begin end;
procedure TX.sub_0088C92C(var P: Single; var R: TVec4);
var T: Single; A: PItemArr; N, K, I: Integer; E, Q: TItem;
begin
  with F88 do N := dep_00425DDC - 1;
  if N < 0 then
    R := F94.F18
  else begin
    A := F8C.F4;
    if N > 0 then begin
      K := -1;
      for I := 0 to N do
        if A[I].F14 < P then K := I;
      if K < N then Inc(K);
    end else
      K := 0;
    if K = 0 then begin
      E := A[K];
      T := P * E.F18;
      dep_004A2DF4(F94.F18, E.FC.F18, R, T);
    end else begin
      E := A[K];
      Q := A[K - 1];
      T := (P - Q.F14) * Q.F1C;
      dep_004A2DF4(Q.FC.F18, E.FC.F18, R, T);
    end;
  end;
  if FA0 then begin
    with FA4 do begin
      R.X := R.X + (FA8 - R.X) * S;
      R.Y := R.Y + (FAC - R.Y) * S;
      R.Z := R.Z + (FB0 - R.Z) * S;
    end;
  end;
end;
end.
