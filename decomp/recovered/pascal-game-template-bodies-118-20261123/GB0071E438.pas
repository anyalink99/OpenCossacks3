unit GB0071E438;
interface
type
TVec3 = record X, Y, Z: Single; end;
TSA = array[0..0] of Single;
PSA = ^TSA;
TC = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Single;
  Pad1: array[0..$18-$14-1] of Byte;
  F18: Single;
end;
TCA = array[0..0] of TC;
PCA = ^TCA;
TCAA = array[0..0] of PCA;
PCAA = ^TCAA;
T3C = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Single;
end;
TL8 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0072F8C4(C: TC): Integer;
  function dep_0072F7F4(I: Integer): T3C;
end;
TPts = class(TObject)
  F4, F8: Integer;
  procedure dep_004A96C4;
  procedure dep_004A9C10(const V: TVec3);
  function dep_004A9D98(I: Integer): TVec3;
  procedure dep_004A9E64(I: Integer; const V: TVec3);
  procedure dep_004A96E8(I: Integer);
end;
TF4 = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58, F5C, F60: Integer;
end;
TS = class(TObject)
  F4: TF4;
  F8: TL8;
  FC: TPts;
  Pad0: array[0..$8C-$10-1] of Byte;
  F8C: PCAA;
  F90: array of Single;
  function dep_00728200(N: Integer): Integer;
  function dep_007281BC: Single;
  procedure dep_0071E200(A, B: Integer; var X, Y: Integer);
  procedure sub_0071E438(P1, P2: Integer);
end;
function dep_00439FEC(X: Extended): Integer;
function dep_004A69D8(X: Extended): Extended;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_004A3910(const A, B: TVec3): Single;
function dep_004A27D0(const A, B: TVec3; S, T: Single): TVec3;
function dep_0043A02C(X, Y: Extended): Extended;
implementation
function TL8.dep_00425DDC: Integer; begin Result := 0; end;
function TL8.dep_0072F8C4(C: TC): Integer; begin Result := 0; end;
function TL8.dep_0072F7F4(I: Integer): T3C; begin Result := nil; end;
procedure TPts.dep_004A96C4; begin end;
procedure TPts.dep_004A9C10(const V: TVec3); begin end;
function TPts.dep_004A9D98(I: Integer): TVec3; begin end;
procedure TPts.dep_004A9E64(I: Integer; const V: TVec3); begin end;
procedure TPts.dep_004A96E8(I: Integer); begin end;
function TS.dep_00728200(N: Integer): Integer; begin Result := 0; end;
function TS.dep_007281BC: Single; begin Result := 0; end;
procedure TS.dep_0071E200(A, B: Integer; var X, Y: Integer); begin end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
function dep_004A69D8(X: Extended): Extended; begin Result := 0; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A27D0(const A, B: TVec3; S, T: Single): TVec3; begin end;
function dep_0043A02C(X, Y: Extended): Extended; begin Result := 0; end;
procedure TS.sub_0071E438(P1, P2: Integer);
var I, J, L10: Integer; L14, L18, L1C, L20, L24, L28, L2C: Single;
  X, K, M, Q: Integer;
begin
  FC.dep_004A96C4;
  L2C := 0;
  for I := F4.F5C to F4.F60 do
    for J := F4.F5C to F4.F60 do begin
      L24 := (I - F4.F5C) * P1 / F4.F58;
      L28 := (J - F4.F5C) * P2 / F4.F58;
      X := F8.dep_0072F8C4(F8C^[I]^[J]);
      if X > -1 then begin
        K := dep_00439FEC(P1 * F8C^[I]^[J].F10 * P2 / Sqr(F4.F58) + L2C);
        L2C := dep_004A69D8(P1 * F8C^[I]^[J].F10 * P2 / Sqr(F4.F58) + L2C);
        for M := 0 to K - 1 do begin
          L14 := dep_00728200(P1) / F4.F58 + L24;
          L18 := dep_00728200(P2) / F4.F58 + L28;
          L1C := 0;
          FC.dep_004A9C10(dep_004A2144(L14, L18, L1C));
        end;
      end;
    end;
  for K := 0 to F8.dep_00425DDC - 1 do F90[K] := -1;
  for Q := FC.F8 - 1 downto 0 do
    for L10 := FC.F8 - 1 downto Q + 1 do begin
      dep_0071E200(dep_00439FEC(FC.dep_004A9D98(Q).X), dep_00439FEC(FC.dep_004A9D98(Q).Y), I, J);
      X := F8.dep_0072F8C4(F8C^[I]^[J]);
      dep_0071E200(dep_00439FEC(FC.dep_004A9D98(L10).X), dep_00439FEC(FC.dep_004A9D98(L10).Y), I, J);
      if F8.dep_0072F8C4(F8C^[I]^[J]) = Integer(X) then
        if dep_004A3910(FC.dep_004A9D98(Q), FC.dep_004A9D98(L10)) < F8.dep_0072F7F4(X).F3C then begin
          FC.dep_004A9E64(Q, dep_004A27D0(FC.dep_004A9D98(Q), FC.dep_004A9D98(L10), 0.5, 0.5));
          FC.dep_004A96E8(L10);
          Break;
        end;
    end;
  for Q := 0 to FC.F8 - 1 do begin
    dep_0071E200(dep_00439FEC(FC.dep_004A9D98(Q).X), dep_00439FEC(FC.dep_004A9D98(Q).Y), I, J);
    X := F8.dep_0072F8C4(F8C^[I]^[J]);
    if F90[X] < 0 then begin
      L1C := 1;
      F90[X] := 1;
    end else begin
      L20 := dep_007281BC;
      L1C := dep_0043A02C(L20, F8C^[I]^[J].F18);
    end;
    FC.dep_004A9E64(Q, dep_004A2144(FC.dep_004A9D98(Q).X, FC.dep_004A9D98(Q).Y, L1C));
  end;
end;
end.
