unit GB008242A8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TV4 = array[0..3] of TVec3;
TBox = record A: array[0..11] of Single; end;
TR16 = record X0, Y0, X1, Y1: Single; end;
TS3 = array[0..2] of Single;
TB2 = record A, B: TVec3; end;
TR128 = record A: array[0..31] of Integer; end;
TPV = class(TObject)
  function dep_004A6D10(I: Integer): Integer;
  function dep_004A6D18(I: Integer): Integer;
end;
TM = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$9C-$65-1] of Byte;
  F9C: Single;
  function dep_004CA480: Pointer;
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TM;
  function dep_0081F930: TB2;
  function dep_0081F95C: TR128;
end;
TL = class(TObject)
  F4, F8, FC: Integer;
  procedure dep_0089E0F0(N: Integer);
  function dep_0089DF30(I: Integer): TE;
  procedure dep_0089DD90(O: TObject);
end;
TCell = class(TObject)
  function dep_008207F8: TR16;
  procedure dep_00820C18(L: TL; X, Y: Integer; Z: Integer);
end;
TCA = array[0..0] of TCell;
PCA = ^TCA;
TCAA = array[0..0] of PCA;
PCAA = ^TCAA;
T50 = class(TObject)
  function dep_004D1B94(X, Y: Integer): TVec3;
end;
T5C = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: T50;
end;
TA0 = class(TObject)
  function dep_00716420(X, Y: Integer): TVec3;
end;
TS = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
  Pad1: array[0..$A0-$60-1] of Byte;
  FA0: TA0;
  Pad2: array[0..$BC-$A4-1] of Byte;
  FBC: PCAA;
  Pad3: array[0..$14D-$C0-1] of Byte;
  F14D, F14E: Byte;
  Pad4: array[0..$1D8-$14F-1] of Byte;
  F1D8: TL;
  function dep_00822048(S: Single): Integer;
  function dep_008220C4(S: Single): Integer;
  function dep_00823FA0(X0, Y0, X1, Y1: Integer; const R: TR128; B: Boolean): Boolean;
  procedure sub_008242A8(P1, P2: TPV; A1, A2: Integer; A3: TL; A4: Integer);
end;
function dep_004A2504(const A, B: TVec3): TVec3;
procedure dep_004A2A60(const A, B: TVec3; var R: TVec3);
procedure dep_004A328C(var V: TVec3);
function dep_00829FC0(const A, B: TV4): TBox;
procedure dep_00828E3C(const B: TBox; var Mn, Mx: TS3);
function dep_00829120(const B: TBox; var F: Byte; S1, S2, S3, S4: Single): Boolean;
procedure dep_004A21A0(var R: TVec3; P: Pointer);
function dep_004A5954(const A, B, C: TVec3): Single;
function dep_004A31FC(const A: TVec3): Single;
function dep_004A6BEC(A, B: Single): Single;
implementation
function TPV.dep_004A6D10(I: Integer): Integer; begin Result := 0; end;
function TPV.dep_004A6D18(I: Integer): Integer; begin Result := 0; end;
function TM.dep_004CA480: Pointer; begin Result := nil; end;
function TE.dep_0081F930: TB2; begin end;
function TE.dep_0081F95C: TR128; begin end;
procedure TL.dep_0089E0F0(N: Integer); begin end;
function TL.dep_0089DF30(I: Integer): TE; begin Result := nil; end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TCell.dep_008207F8: TR16; begin end;
procedure TCell.dep_00820C18(L: TL; X, Y: Integer; Z: Integer); begin end;
function T50.dep_004D1B94(X, Y: Integer): TVec3; begin end;
function TA0.dep_00716420(X, Y: Integer): TVec3; begin end;
function TS.dep_00822048(S: Single): Integer; begin Result := 0; end;
function TS.dep_008220C4(S: Single): Integer; begin Result := 0; end;
function TS.dep_00823FA0(X0, Y0, X1, Y1: Integer; const R: TR128; B: Boolean): Boolean; begin Result := False; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A2A60(const A, B: TVec3; var R: TVec3); begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_00829FC0(const A, B: TV4): TBox; begin end;
procedure dep_00828E3C(const B: TBox; var Mn, Mx: TS3); begin end;
function dep_00829120(const B: TBox; var F: Byte; S1, S2, S3, S4: Single): Boolean; begin Result := False; end;
procedure dep_004A21A0(var R: TVec3; P: Pointer); begin end;
function dep_004A5954(const A, B, C: TVec3): Single; begin Result := 0; end;
function dep_004A31FC(const A: TVec3): Single; begin Result := 0; end;
function dep_004A6BEC(A, B: Single): Single; begin Result := 0; end;
procedure TS.sub_008242A8(P1, P2: TPV; A1, A2: Integer; A3: TL; A4: Integer);
var X0, X1, LC, L10, L14, L18, I: Integer; D, R: Single; F: Byte;
  A, B: TV4; Box: TBox; RC: TR16; Mn, Mx: TS3; BB: TB2; R128: TR128; Pos, V2: TVec3; Pl: record Q: TR16; N: TVec3; end;
  K, J, Y0, Y1: Integer; E: TE;
begin
  while False and (@I = nil) do ;
  if A3 = nil then Exit;
  if FBC = nil then Exit;
  F1D8.dep_0089E0F0(0);
  LC := P1.dep_004A6D10(A1);
  L10 := P1.dep_004A6D18(A1);
  L14 := P2.dep_004A6D10(A2);
  L18 := P2.dep_004A6D18(A2);
  with F5C.F50 do begin
    A[0] := dep_004D1B94(LC, L14);
    A[1] := dep_004D1B94(L10, L14);
    A[2] := dep_004D1B94(L10, L18);
    A[3] := dep_004D1B94(LC, L18);
  end;
  with FA0 do begin
    B[0] := dep_00716420(LC, L14);
    B[1] := dep_00716420(L10, L14);
    B[2] := dep_00716420(L10, L18);
    B[3] := dep_00716420(LC, L18);
  end;
  for K := 0 to 3 do B[K].Z := -B[K].Z;
  V2 := B[2];
  dep_004A2A60(dep_004A2504(B[3], B[2]), dep_004A2504(A[2], B[2]), Pl.N);
  dep_004A328C(Pl.N);
  Box := dep_00829FC0(A, B);
  dep_00828E3C(Box, Mn, Mx);
  X0 := dep_00822048(Mn[F14D]);
  Y0 := dep_008220C4(Mn[F14E]);
  X1 := dep_00822048(Mx[F14D]);
  Y1 := dep_008220C4(Mx[F14E]);
  for I := Y0 to Y1 do
    for J := X0 to X1 do begin
      RC := FBC^[J]^[I].dep_008207F8;
      if dep_00829120(Box, F, RC.X0, RC.X1, RC.Y0, RC.Y1) then
        FBC^[J]^[I].dep_00820C18(F1D8, 0, 1, A4);
    end;
  for K := F1D8.FC - 1 downto 0 do F1D8.dep_0089DF30(K).FC.F9C := 0;
  for K := F1D8.FC - 1 downto 0 do begin
    E := F1D8.dep_0089DF30(K);
    if E.FC.F9C = 0 then begin
      E.FC.F9C := 1;
      if E.FC.F64 then begin
        dep_004A21A0(Pos, E.FC.dep_004CA480);
        D := dep_004A5954(Pos, V2, Pl.N);
        BB := E.dep_0081F930;
        R := dep_004A6BEC(dep_004A31FC(BB.A), dep_004A31FC(BB.B));
        if -R <= D then begin
          R128 := E.dep_0081F95C;
          if dep_00823FA0(LC, L14, L10, L18, R128, True) then
            A3.dep_0089DD90(E.FC);
        end;
      end;
    end;
  end;
end;
end.
