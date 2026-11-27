unit GB0055C71C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TBS = set of 0..31;
TS8 = set of 0..7;
TGLProc1 = procedure(A: Cardinal); stdcall;
TGLS = class(TObject)
  Pad0: array[0..$8C-5] of Byte; F8C: TBS; Pad1: array[0..$128-$90-1] of Byte; F128: Byte; Pad2: array[0..2] of Byte;
  F12C: Integer; Pad3: Byte; F131: Byte; Pad4: Byte; F133: Byte;
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088EF90(B: Byte);
  procedure dep_0088FB34(B: Byte; F: Single);
  procedure dep_0088FB78(B, C: Byte);
  procedure dep_0088F8A8(A: Integer; B: Cardinal; C: Integer);
end;
TRec = record Pad0: array[0..$63] of Byte; F64: TGLS; end;
TOwn = class(TObject) Pad0: array[0..$40-5] of Byte; F40: TS8; Pad1: array[0..2] of Byte; F44: Single; F48: Byte;
  Pad2: array[0..$65-$49-1] of Byte; F65, F66: Byte; Pad3: array[0..$70-$67-1] of Byte; F70: Byte; end;
TTex = class(TObject) Pad0: array[0..3] of Byte; F8: Integer; end;
TBase = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02(var R: TRec); virtual;
end;
TImposter = class(TBase)
  Pad: Integer; F8: TOwn; FC: TTex; Pad0: array[0..$18-$10-1] of Byte; F18: Single; F1C: Boolean; Pad1: array[0..$88-$1D-1] of Byte;
  F88: Integer; F8C: Boolean; Pad2: array[0..2] of Byte; F90, FA0, FB0, FC0, FD0, FE0, FF0: TVec4; Pad3: array[0..$10C-$100-1] of Byte;
  F10C: Single; F110, F111, F112, F113, F114, F115: Boolean; Pad4: array[0..1] of Byte; F118: Integer; F11C, F11D: Byte;
  Pad5: array[0..1] of Byte; F120: TVec4;
  procedure dep_0055CE08(var R: TRec);
  procedure V02(var R: TRec); override;
end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC4C(A, B: Cardinal; C: Integer); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFE44(A, B, C: Cardinal); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004A3418(var V: TVec4);
function dep_004A29E8(const A: TVec4; var B: TVec4): Single;
function dep_004A2DB0(const A: TVec4; var B: TVec4; S: Single): TVec4;
function dep_004A6E64(V, L, H: Single): Single;
function dep_004A2888(const A, B: TVec4; S, T: Single): TVec4;
function dep_004A257C(const A, B: TVec4): TVec4;
var
  dep_008FBB90: ^Integer;
  dep_008FC6C8: Pointer;
  dep_008FC030: ^TVec4;
  dep_008F62A8: array[0..2] of Single;
  dep_008F62B4: array[0..1] of Integer;
  dep_008F62BC: array[0..3] of Integer;
implementation
procedure TGLS.dep_0088EFE8(B: Byte); begin end;
procedure TGLS.dep_0088EF90(B: Byte); begin end;
procedure TGLS.dep_0088FB34(B: Byte; F: Single); begin end;
procedure TGLS.dep_0088FB78(B, C: Byte); begin end;
procedure TGLS.dep_0088F8A8(A: Integer; B: Cardinal; C: Integer); begin end;
procedure TBase.V00; begin end; procedure TBase.V01; begin end; procedure TBase.V02(var R: TRec); begin end;
procedure TImposter.dep_0055CE08(var R: TRec); begin end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC4C(A, B: Cardinal; C: Integer); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFE44(A, B, C: Cardinal); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004A3418(var V: TVec4); begin end;
function dep_004A29E8(const A: TVec4; var B: TVec4): Single; begin Result := 0; end;
function dep_004A2DB0(const A: TVec4; var B: TVec4; S: Single): TVec4; begin end;
function dep_004A6E64(V, L, H: Single): Single; begin Result := 0; end;
function dep_004A2888(const A, B: TVec4; S, T: Single): TVec4; begin end;
function dep_004A257C(const A, B: TVec4): TVec4; begin end;
procedure TImposter.V02(var R: TRec);
var A, B, C, D, E: Single; M: array[0..15] of Single;
begin
  if F8.F70 = 2 then dep_0055CE08(R);
  F110 := 8 in R.F64.F8C;
  F111 := 4 in R.F64.F8C;
  F112 := 20 in R.F64.F8C;
  F113 := 0 in R.F64.F8C;
  F115 := Boolean(R.F64.F128);
  F118 := R.F64.F12C;
  F114 := 2 in R.F64.F8C;
  F11C := R.F64.F131;
  F11D := R.F64.F133;
  dep_004AFBBC($B00, @F120);
  if F8.F70 <> 2 then begin
    R.F64.dep_0088EFE8(8);
    R.F64.dep_0088EFE8(4);
  end else R.F64.dep_0088EF90(4);
  R.F64.dep_0088EF90(20);
  if 1 in F8.F40 then begin
    R.F64.dep_0088EF90(0);
    R.F64.dep_0088FB34(7, F8.F44);
  end else R.F64.dep_0088EFE8(0);
  if 0 in F8.F40 then begin
    R.F64.dep_0088EF90(2);
    R.F64.dep_0088FB78(6, 7);
  end else R.F64.dep_0088EFE8(2);
  R.F64.dep_0088F8A8(0, $DE1, FC.F8);
  dep_004AFC4C($DE1, $2801, dep_008F62BC[F8.F66]);
  dep_004AFC4C($DE1, $2800, dep_008F62B4[F8.F65]);
  if not F8C then begin
    F8C := True;
    if (F88 <> 0) and (F8.F66 > 1) then TGLProc1(dep_008FBB90^ + 0)($DE1);
  end;
  if F8.F70 <> 2 then
    if F1C then begin
      dep_004AFCA4(dep_008FC6C8);
      dep_004AFE44($2300, $2200, $2100);
    end else dep_004AFE44($2300, $2200, $1E01);
  dep_004AFBBC($BA6, @M);
  F90.X := M[0]; F90.Y := M[4]; F90.Z := M[8];
  dep_004A3418(F90);
  FA0.X := M[1]; FA0.Y := M[5]; FA0.Z := M[9];
  dep_004A3418(FA0);
  if 2 in F8.F40 then begin
    D := dep_004A29E8(FA0, dep_008FC030^);
    FA0 := dep_004A2DB0(FA0, dep_008FC030^, Abs(D));
    dep_004A3418(FA0);
    E := dep_004A6E64(1 / D, 1, 1.414) * F10C;
  end else E := F10C;
  A := Sqrt(F18);
  B := 1 / A;
  C := dep_008F62A8[F8.F48] * E * B;
  A := A * E;
  B := B * E;
  FC0 := dep_004A257C(dep_004A2888(F90, FA0, A, B + C), FB0);
  FD0 := dep_004A257C(dep_004A2888(F90, FA0, -A, B + C), FB0);
  FE0 := dep_004A257C(dep_004A2888(F90, FA0, -A, -B + C), FB0);
  FF0 := dep_004A257C(dep_004A2888(F90, FA0, A, -B + C), FB0);
  dep_004AFC6C(7);
end;
end.
