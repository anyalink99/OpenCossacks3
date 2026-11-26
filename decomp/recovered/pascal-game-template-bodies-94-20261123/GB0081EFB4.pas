unit GB0081EFB4;
interface
type
TQ = class(TObject)
  Pad: array[0..$30-5] of Byte;
  F30: array[Byte] of Single;
end;
TK = class(TObject)
  Pad: array[0..$14D-5] of Byte;
  F14D, F14E: Byte;
end;
TX = class(TObject)
  F4: TK;
  F8: Integer;
  FC: Pointer;
  procedure sub_0081EFB4(B: TX);
end;
function dep_004CA154(P: Pointer): TQ;
function dep_0081F8A4(P: TX): Single;
procedure dep_0051004C(A, B, C, D, E, F: Single);
implementation
function dep_004CA154(P: Pointer): TQ; begin Result := nil; end;
function dep_0081F8A4(P: TX): Single; begin Result := 0; end;
procedure dep_0051004C(A, B, C, D, E, F: Single); begin end;
procedure TX.sub_0081EFB4(B: TX);
var Q1, Q2: TQ; I, J: Byte;
begin
  Q1 := dep_004CA154(FC);
  Q2 := dep_004CA154(B.FC);
  I := F4.F14D;
  J := F4.F14E;
  dep_0051004C(Q1.F30[I], Q1.F30[J], dep_0081F8A4(Self), Q2.F30[I], Q2.F30[J], dep_0081F8A4(B));
end;
end.
