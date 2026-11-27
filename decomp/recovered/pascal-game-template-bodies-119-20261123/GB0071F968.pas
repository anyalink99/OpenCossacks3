unit GB0071F968;
interface
type
TXHeightMap = array of array of Single;
TSArr = array of Single;
TItem = class(TObject)
  Pad0: array[4..$27] of Byte;
  F28: Single;
  F2C: Integer;
  F30: Single;
end;
TIArr = array of array of TItem;
TG = class(TObject)
  Pad0: array[4..$2B] of Byte;
  F2C: Integer;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0072F7F4(I: Integer): TG;
  function dep_0072F8C4(P: TItem): Integer;
end;
TB = class(TObject)
  Pad0: array[4..$5B] of Byte;
  F5C, F60: Integer;
end;
TX = class(TObject)
  F4: TB;
  F8: TL;
  Pad0: array[$C..$8B] of Byte;
  F8C: TIArr;
  Pad1: array[$90..$93] of Byte;
  F94: TSArr;
  procedure dep_0071E200(A, B: Integer; var X, Y: Integer);
  procedure sub_0071F968(H: TXHeightMap; W, N: Integer);
end;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_0072F7F4(I: Integer): TG; begin Result := nil; end;
function TL.dep_0072F8C4(P: TItem): Integer; begin Result := 0; end;
procedure TX.dep_0071E200(A, B: Integer; var X, Y: Integer); begin end;
procedure TX.sub_0071F968(H: TXHeightMap; W, N: Integer);
var
  I, K, Idx, X1, Y1: Integer;
  D, Sum, Mx, V, V2, Q: Single;
  Last: TItem;
  J, DX, DY, Max: Integer;
begin
  for I := 0 to F8.dep_00425DDC - 1 do
    F94[I] := F8.dep_0072F7F4(I).F2C;
  Max := 0;
  for I := F4.F5C to F4.F60 do
    for J := F4.F5C to F4.F60 do
      if Max < F8C[I][J].F2C then Max := F8C[I][J].F2C;
  Last := nil;
  Idx := -1;
  for K := Max - 1 downto 0 do
    for I := 0 to W - 1 do
      for J := 0 to N - 1 do
      begin
        dep_0071E200(I, J, X1, Y1);
        if F8C[X1][Y1] <> Last then
        begin
          Last := F8C[X1][Y1];
          Idx := F8.dep_0072F8C4(Last);
        end;
        if K < F94[Idx] then
        begin
          V := H[I][J];
          Mx := -3.4e38;
          Sum := 0;
          for DX := -1 to 1 do
            for DY := -1 to 1 do
              if (DX <> 0) or (DY <> 0) then
                if (I + DX >= 0) and (DX + I < W) and (J + DY >= 0) and (J + DY < N) then
                begin
                  V2 := H[DX + I][J + DY];
                  D := V - V2;
                  if D > F8C[X1][Y1].F28 then
                  begin
                    Sum := Sum + D;
                    if D > Mx then Mx := D;
                  end;
                end;
          if Mx <= F8C[X1][Y1].F28 then
            Q := 0
          else
          begin
              Q := (Mx - F8C[X1][Y1].F28) * F8C[X1][Y1].F30;
            for DX := -1 to 1 do
              for DY := -1 to 1 do
                if (DX <> 0) or (DY <> 0) then
                  if (I + DX >= 0) and (DX + I < W) and (J + DY >= 0) and (J + DY < N) then
                  begin
                    V2 := H[DX + I][J + DY];
                    D := V - V2;
                    if D > F8C[X1][Y1].F28 then
                    begin
                      V2 := Q * D / Sum + V2;
                      H[DX + I][J + DY] := V2;
                    end;
                  end;
          end;
          H[I][J] := H[I][J] - Q;
        end;
      end;
end;
end.
