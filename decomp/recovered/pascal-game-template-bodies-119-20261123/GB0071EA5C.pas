unit GB0071EA5C;
interface
type
TSArr = array[0..0] of Single; PSArr = ^TSArr;
TRows = array[0..0] of PSArr; PRows = ^TRows;
TPar = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: Integer;
  FC: Single;
  F10: Single;
end;
TX = class(TObject)
  F4: TPar;
  Pad0: array[8..$7B] of Byte;
  F7C: array of array of Single;
  function dep_00728228(R: Single): Single;
  procedure sub_0071EA5C;
end;
implementation
function TX.dep_00728228(R: Single): Single; begin Result := 0; end;
procedure TX.sub_0071EA5C;
var
  I, J, N, Cnt: Integer;
  R: Single;
  S, X, Y: Integer;
begin
  for I := 0 to F4.F8 do
    for J := 0 to F4.F8 do
      F7C[I][J] := 0;
  with F4 do
  begin
    R := FC;
    S := F8;
  end;
  F7C[0][0] := dep_00728228(R);
  F7C[0][S] := dep_00728228(R);
  F7C[S][0] := dep_00728228(R);
  F7C[S][S] := dep_00728228(R);
  while S > 1 do
  begin
    N := F4.F8 div S;
    for I := 0 to N - 1 do
      for J := 0 to N - 1 do
      begin
        X := S div 2 + I * S;
        Y := S div 2 + J * S;
        F7C[X][Y] := (F7C[X - S div 2][Y - S div 2] + F7C[X + S div 2][Y - S div 2] +
          F7C[X - S div 2][Y + S div 2] + F7C[X + S div 2][Y + S div 2]) / 4;
        F7C[X][Y] := dep_00728228(R) + F7C[X][Y];
      end;
    for I := 0 to N * 2 do
      for J := 0 to N * 2 do
        if (I + J) mod 2 <> 0 then
        begin
          X := I * S div 2;
          Y := J * S div 2;
          Cnt := 0;
          if X - S div 2 >= 0 then
          begin
            F7C[X][Y] := F7C[X][Y] + F7C[X - S div 2][Y];
            Inc(Cnt);
          end;
          if X + S div 2 <= F4.F8 then
          begin
            F7C[X][Y] := F7C[X][Y] + F7C[X + S div 2][Y];
            Inc(Cnt);
          end;
          if Y - S div 2 >= 0 then
          begin
            F7C[X][Y] := F7C[X][Y] + F7C[X][Y - S div 2];
            Inc(Cnt);
          end;
          if Y + S div 2 <= F4.F8 then
          begin
            F7C[X][Y] := F7C[X][Y] + F7C[X][Y + S div 2];
            Inc(Cnt);
          end;
          F7C[X][Y] := dep_00728228(R) + F7C[X][Y] / Cnt;
        end;
    S := S div 2;
    R := R * F4.F10;
  end;
end;
end.
