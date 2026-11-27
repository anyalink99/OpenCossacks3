unit GB004D0808;
// sym: TX.sub_004D0808
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TX = class(TObject)
  Pad: array[4..$37] of Byte;
  F38: TObject;
  function sub_004D0808(A, B: Integer; Hit, Nrm: PVec4): TObject;
end;
implementation
function TX.sub_004D0808(A, B: Integer; Hit, Nrm: PVec4): TObject;
var
  H: TVec4;
  HA: Integer absolute H;
  AA: Integer absolute A;
  BA: Integer absolute B;
  N: PVec4;
  Dist: Single;
  Best: TObject;
  R: TVec4;
  procedure dep_004D0714(L: TObject);
  begin
    H.X := 0; N := nil; Dist := 0; Best := nil; R.X := 0; A := 0; B := 0; Hit := nil; Nrm := nil;
  end;
begin
  Dist := 1E20;
  Best := nil;
  if Nrm <> nil then N := @R else N := nil;
  dep_004D0714(F38);
  Result := Best;
end;
end.
