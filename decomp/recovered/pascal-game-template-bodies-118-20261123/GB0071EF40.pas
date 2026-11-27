unit GB0071EF40;
interface
type
TXHeightMap = array of array of Single;
TSA = array[0..0] of Single;
PSA = ^TSA;
TC = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34, F38: Single;
end;
TCA = array[0..0] of TC;
PCA = ^TCA;
TCAA = array[0..0] of PCA;
PCAA = ^TCAA;
TL8 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0072F8C4(C: TC): Integer;
end;
TF4 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  Pad1: array[0..$58-$20-1] of Byte;
  F58, F5C, F60: Integer;
end;
TS = class(TObject)
  F4: TF4;
  F8: TL8;
  Pad0: array[0..$8C-$C-1] of Byte;
  F8C: PCAA;
  F90, F94: array of Single;
  procedure sub_0071EF40(P1: TXHeightMap; P2: Integer; A: Integer);
end;
function dep_00439FEC(X: Extended): Integer;
implementation
function TL8.dep_00425DDC: Integer; begin Result := 0; end;
function TL8.dep_0072F8C4(C: TC): Integer; begin Result := 0; end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
procedure TS.sub_0071EF40(P1: TXHeightMap; P2: Integer; A: Integer);
var Hi, Lo, T, SX, SY: Single; I, J, K, Q, R, L34: Integer; X, S, M: Integer;
begin
  for K := 0 to F8.dep_00425DDC - 1 do begin
    F90[K] := 3.4e38;
    F94[K] := -3.4e38;
  end;
  SX := P2 / F4.F58;
  SY := A / F4.F58;
  with F4 do
    for I := F5C div F1C to F60 div F1C do
      for J := F5C div F1C to F60 div F1C do begin
        for K := 0 to F8.dep_00425DDC - 1 do begin
          F90[K] := 3.4e38;
          F94[K] := -3.4e38;
        end;
        for Q := F5C mod F1C to F60 mod F1C do
          for R := F5C mod F1C to F60 mod F1C do begin
            X := F1C * I + Q;
            L34 := F1C * J + R;
            S := F8.dep_0072F8C4(F8C^[X]^[L34]);
            if S > -1 then
              for K := dep_00439FEC((X - F4.F5C) * SX) to dep_00439FEC((X - F4.F5C + 1) * SX) - 1 do
                for M := dep_00439FEC((L34 - F4.F5C) * SY) to dep_00439FEC((L34 - F4.F5C + 1) * SY) - 1 do begin
                  if P1[K][M] < F90[S] then F90[S] := P1[K][M];
                  if P1[K][M] > F94[S] then F94[S] := P1[K][M];
                end;
          end;
        for Q := F5C mod F1C to F60 mod F1C do
          for R := F5C mod F1C to F60 mod F1C do begin
            X := F1C * I + Q;
            L34 := F1C * J + R;
            S := F8.dep_0072F8C4(F8C^[X]^[L34]);
            if S > -1 then begin
              Hi := F8C^[X]^[L34].F38;
              Lo := F8C^[X]^[L34].F34;
              if Hi - Lo > 1e-6 then
                for K := dep_00439FEC((X - F4.F5C) * SX) to dep_00439FEC((X - F4.F5C + 1) * SX) - 1 do
                  for M := dep_00439FEC((L34 - F4.F5C) * SY) to dep_00439FEC((L34 - F4.F5C + 1) * SY) - 1 do begin
                    T := (P1[K][M] - F90[S]) / (F94[S] - F90[S]);
                    P1[K][M] := (Hi - Lo) * T + Lo;
                  end;
            end;
          end;
      end;
end;
end.
