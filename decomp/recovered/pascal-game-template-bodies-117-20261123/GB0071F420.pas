unit GB0071F420;
interface
type
TSArr = array[0..0] of Single; PSArr = ^TSArr;
TSRows = array[0..0] of PSArr; PSRows = ^TSRows;
TCell = class(TObject) Pad0: array[4..$13] of Byte; F14: Single; end;
TCArr = array[0..0] of TCell; PCArr = ^TCArr;
TCRows = array[0..0] of PCArr; PCRows = ^TCRows;
TMapI = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: Integer;
  Pad1: array[$20..$57] of Byte;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
end;
TCont = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0072F8C4(C: TCell): Integer;
end;
TX = class(TObject)
  F4: TMapI;
  F8: TCont;
  Pad0: array[$C..$7F] of Byte;
  F80: array of array of Single;
  Pad1: array[$84..$8B] of Byte;
  F8C: PCRows;
  F90: array of Single;
  F94: PSArr;
  procedure sub_0071F420(SX, SY: Integer);
end;
function dep_00439FEC(E: Extended): Integer;
implementation
function dep_00439FEC(E: Extended): Integer; begin Result := 0; end;
function TCont.dep_00425DDC: Integer; begin Result := 0; end;
function TCont.dep_0072F8C4(C: TCell): Integer; begin Result := 0; end;
procedure TX.sub_0071F420(SX, SY: Integer);
var
  Lo, Hi, MinV, MaxV, T: Single;
  Idx, Z0, Z1: Integer;
  A, B, C, D: Integer;
  M: TMapI;
  X, Z, X0, I, J: Integer;
begin
  M := F4;
  for A := M.F5C div M.F1C to M.F60 div M.F1C do
    for B := M.F5C div M.F1C to M.F60 div M.F1C do begin
      for X := 0 to F8.dep_00425DDC - 1 do begin
        F90[X] := 3.4E38;
        F94[X] := -3.4E38;
      end;
      for C := M.F5C mod M.F1C to M.F60 mod M.F1C do
        for D := M.F5C mod M.F1C to M.F60 mod M.F1C do begin
          X := M.F1C * A + C;
          Z := M.F1C * B + D;
          Idx := F8.dep_0072F8C4(F8C[X][Z]);
          if Idx > -1 then begin
            X0 := dep_00439FEC((X - F4.F5C) * SX / F4.F58);
            Z0 := dep_00439FEC((Z - F4.F5C) * SY / F4.F58);
            if X < F4.F58 - 1 then X := dep_00439FEC((X - F4.F5C + 1) * SX / F4.F58 - 1)
            else X := SX;
            if Z < F4.F58 - 1 then Z1 := dep_00439FEC((Z - F4.F5C + 1) * SY / F4.F58 - 1)
            else Z1 := SY;
            for I := X0 to X do
              for J := Z0 to Z1 do begin
                if F80[I][J] < F90[Idx] then F90[Idx] := F80[I][J];
                if F80[I][J] > F94[Idx] then F94[Idx] := F80[I][J];
              end;
          end;
        end;
      Lo := 0;
      for C := M.F5C mod M.F1C to M.F60 mod M.F1C do
        for D := M.F5C mod M.F1C to M.F60 mod M.F1C do begin
          X := M.F1C * A + C;
          Z := M.F1C * B + D;
          Idx := F8.dep_0072F8C4(F8C[X][Z]);
          if Idx > -1 then begin
            Hi := F8C[X][Z].F14;
            X0 := dep_00439FEC((X - F4.F5C) * SX / F4.F58);
            Z0 := dep_00439FEC((Z - F4.F5C) * SY / F4.F58);
            MinV := F90[Idx];
            MaxV := F94[Idx];
            if X <= F4.F60 then X := dep_00439FEC((X - F4.F5C + 1) * SX / F4.F58 - 1)
            else X := SX;
            if Z <= F4.F60 then Z1 := dep_00439FEC((Z - F4.F5C + 1) * SY / F4.F58 - 1)
            else Z1 := SY;
            for I := X0 to X do
              for J := Z0 to Z1 do begin
                T := (F80[I][J] - MinV) / (MaxV - MinV);
                F80[I][J] := (Hi - Lo) * T + Lo;
              end;
          end;
        end;
    end;
end;
end.
