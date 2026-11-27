unit GB00720054;
interface
type
TS = class(TObject)
  procedure dep_0059B934(A, B: Integer; V: Single);
end;
TT = class(TObject)
  procedure dep_0082EE04(A, B: Integer; V: Single);
end;
TE = class(TObject)
  Pad0: array[4..$A7] of Byte;
  FA8: TS;
  FAC: TS;
  FB0: TS;
  FB4: TS;
  FB8: TS;
  FBC: TS;
  FC0: TS;
  FC4: TS;
  FC8: TT;
  Pad1: array[$CC..$117] of Byte;
  F118: Single;
end;
TG = class(TObject)
  Pad0: array[4..$C7] of Byte;
  FC8: TT;
  Pad1: array[$CC..$D3] of Byte;
  FD4: Integer;
  FD8: Integer;
  Pad2: array[$DC..$E7] of Byte;
  FE8: TE;
end;
TX = class(TObject)
  Pad0: array[4..$2B] of Byte;
  F2C: Boolean;
  Pad1: array[$2D..$97] of Byte;
  F98: array of array of Single;
  function dep_0071D89C: TG;
  procedure sub_00720054;
end;
function dep_00439FEC(X: Extended): Integer;
implementation
procedure TS.dep_0059B934(A, B: Integer; V: Single); begin end;
procedure TT.dep_0082EE04(A, B: Integer; V: Single); begin end;
function TX.dep_0071D89C: TG; begin Result := nil; end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
procedure TX.sub_00720054;
var
  W, H: Integer;
  G: TG;
  E: TE;
  I, J, N: Integer;
begin
  G := dep_0071D89C;
  W := G.FD4;
  H := G.FD8;
  N := dep_00439FEC(dep_0071D89C.FE8.F118);
  if F2C then
  begin
    E := G.FE8;
    for I := 0 to W do
      for J := 0 to H do
        G.FC8.dep_0082EE04(I, H - J, F98[N + 1 + I][N + 1 + J]);
    for I := 0 to N do
      for J := 0 to N do
        E.FA8.dep_0059B934(J, I, F98[I][J]);
    for I := 0 to W do
      for J := 0 to N do
        E.FAC.dep_0059B934(J, I, F98[N + 1 + I][J]);
    for I := 0 to N do
      for J := 0 to N do
        E.FB0.dep_0059B934(J, I, F98[W + N + 2 + I][J]);
    for I := 0 to N do
      for J := 0 to H do
        E.FB4.dep_0059B934(J, I, F98[I][N + 1 + J]);
    for I := 0 to N do
      for J := 0 to H do
        E.FB8.dep_0059B934(J, I, F98[W + N + 2 + I][N + 1 + J]);
    for I := 0 to N do
      for J := 0 to N do
        E.FBC.dep_0059B934(J, I, F98[I][H + N + 2 + J]);
    for I := 0 to W do
      for J := 0 to N do
        E.FC0.dep_0059B934(J, I, F98[N + 1 + I][H + N + 2 + J]);
    for I := 0 to N do
      for J := 0 to N do
        E.FC4.dep_0059B934(J, I, F98[W + N + 2 + I][H + N + 2 + J]);
  end
  else
    for I := 0 to W do
      for J := 0 to H do
        G.FC8.dep_0082EE04(I, H - J, F98[I][J]);
end;
end.
