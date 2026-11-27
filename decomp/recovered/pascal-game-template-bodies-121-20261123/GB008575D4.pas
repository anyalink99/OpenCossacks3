unit GB008575D4;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
PBool = ^Boolean;
TMatrix = record M: array[0..15] of Single; end;
TPlane = array[0..3] of Double;
TRect4 = record L, T, R, B: Integer; end;
TCam = class(TObject)
  Pad0: array[0..$9F] of Byte;
  FA4: Single;
  FA8: Single;
  Pad1: array[0..$1F] of Byte;
  FCC: Single;
  FD0: Single;
  procedure dep_004CE9F4(V: Single);
  procedure dep_004CEA30(V: Single);
  procedure dep_004CE890(V: Single);
  procedure dep_004CE23C(const R: TRect4; N: Integer; A: Integer; var C; B: Integer; const M: TMatrix; D: Integer);
end;
TOwn = class(TObject)
  Pad0: array[0..$47] of Byte;
  F4C: TCam;
end;
TRnd = class(TObject)
  Pad0: array[0..$87] of Byte;
  F8C: set of 0..31;
  Pad1: array[0..$7F] of Byte;
  F110: Integer;
  function dep_0088F2B8: TObject;
  procedure dep_0088F318(O: TObject);
  procedure dep_0088F2D0(O: TObject);
  function dep_0088F9F4: Boolean;
  procedure dep_0088F9B4;
  procedure dep_0088F9D4;
  procedure dep_0088EF90(B: Byte);
  procedure dep_0088F0E0(B: Byte; V: Boolean);
end;
TCtxR = record
  F0: TOwn;
  Pad0: array[0..$37] of Byte;
  F3C: Integer;
  F40: Integer;
  Pad1: array[0..$1F] of Byte;
  F64: TRnd;
end;
PCtx = ^TCtxR;
TL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV008575D4 = class(TObject)
  Pad0: array[0..$43] of Byte;
  F48: TObject;
  F4C: TL;
  Pad1: array[0..$4] of Byte;
  F55: Boolean;
  Pad2: array[0..$D9] of Byte;
  F130: Boolean;
  Pad3: array[0..$6] of Byte;
  F138: TPlane;
  F158: Integer;
  F15C: Integer;
  Pad4: array[0..$B] of Byte;
  F16C: Integer;
  Pad5: array[0..$3] of Byte;
  F174: Single;
  Pad6: array[0..$B] of Byte;
  F184: Boolean;
  Pad7: array[0..$B] of Byte;
  F191: Boolean;
  function dep_00855FE0: Boolean;
  function dep_00855FE8: Boolean;
  procedure dep_008574A4(A, B: Integer);
  procedure dep_00855EC4;
  procedure dep_00855DC4(var C: TCtxR);
  procedure sub_008575D4(var C: TCtxR);
end;
var dep_008FC6B8: PBool; dep_008FC6BC: PVec3; dep_008FC308: PVec3;
procedure dep_004AFD14(P: Cardinal; V: Pointer); stdcall;
procedure dep_004AFC84(P: Cardinal; V: Pointer); stdcall;
procedure dep_004AFB1C(P: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
function dep_004A84A0(A, B: PVec3): TMatrix;
implementation
procedure dep_004AFD14(P: Cardinal; V: Pointer); stdcall; begin end;
procedure dep_004AFC84(P: Cardinal; V: Pointer); stdcall; begin end;
procedure dep_004AFB1C(P: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
function dep_004A84A0(A, B: PVec3): TMatrix; begin end;
procedure TCam.dep_004CE9F4(V: Single); begin end;
procedure TCam.dep_004CEA30(V: Single); begin end;
procedure TCam.dep_004CE890(V: Single); begin end;
procedure TCam.dep_004CE23C(const R: TRect4; N: Integer; A: Integer; var C; B: Integer; const M: TMatrix; D: Integer); begin end;
function TRnd.dep_0088F2B8: TObject; begin Result := nil; end;
procedure TRnd.dep_0088F318(O: TObject); begin end;
procedure TRnd.dep_0088F2D0(O: TObject); begin end;
function TRnd.dep_0088F9F4: Boolean; begin Result := False; end;
procedure TRnd.dep_0088F9B4; begin end;
procedure TRnd.dep_0088F9D4; begin end;
procedure TRnd.dep_0088EF90(B: Byte); begin end;
procedure TRnd.dep_0088F0E0(B: Byte; V: Boolean); begin end;
function TV008575D4.dep_00855FE0: Boolean; begin Result := False; end;
function TV008575D4.dep_00855FE8: Boolean; begin Result := False; end;
procedure TV008575D4.dep_008574A4(A, B: Integer); begin end;
procedure TV008575D4.dep_00855EC4; begin end;
procedure TV008575D4.dep_00855DC4(var C: TCtxR); begin end;
procedure TV008575D4.sub_008575D4(var C: TCtxR);
var Flag: Boolean; S0, S4, S8, SC: Single; B10: Boolean; M: TMatrix; R: TRect4; M68: TPlane;
  O: TObject;
begin
  if F184 and not F191 then Exit;
  if not F55 then Exit;
  if not dep_008FC6B8^ then Exit;
  if not dep_00855FE0 then Exit;
  if not dep_00855FE8 then Exit;
  dep_008574A4(F158, F15C);
  if F4C.F8 = 0 then
  begin
    dep_00855EC4;
    O := C.F64.dep_0088F2B8;
    if O <> nil then C.F64.dep_0088F318(O);
    dep_00855DC4(C);
    if O <> nil then C.F64.dep_0088F2D0(O);
  end;
  Flag := C.F64.dep_0088F9F4;
  dep_004AFD14($3000, @M68);
  B10 := 23 in C.F64.F8C;
  dep_004AFDCC;
  M := dep_004A84A0(dep_008FC308, dep_008FC6BC);
  R.L := 0;
  R.T := 0;
  R.R := F158;
  R.B := F15C;
  with C.F0.F4C do
  begin
    S0 := FCC;
    S4 := FD0;
    dep_004CE9F4(F158 / C.F3C * S0);
  end;
  C.F0.F4C.dep_004CEA30(F15C / C.F40 * S4);
  with C.F0.F4C do
  begin
    SC := FA4;
    S8 := FA8;
    dep_004CE890(F174);
  end;
  C.F64.dep_0088F2D0(F48);
  if F130 then
  begin
    dep_004AFB1C($100);
    C.F64.dep_0088F9B4;
    dep_004AFC84($3000, @F138);
    C.F64.dep_0088EF90($17);
  end;
  C.F64.F110 := 1;
  C.F0.F4C.dep_004CE23C(R, $60, F16C, C, 1, M, 1);
  C.F64.F110 := 0;
  if F130 then
  begin
    if Flag then C.F64.dep_0088F9D4 else C.F64.dep_0088F9B4;
    C.F64.dep_0088F0E0($17, B10);
    dep_004AFC84($3000, @M68);
  end;
  C.F64.dep_0088F318(F48);
  with C.F0.F4C do
  begin
    FA8 := S8;
    dep_004CE890(SC);
  end;
  C.F0.F4C.dep_004CE9F4(S0);
  C.F0.F4C.dep_004CEA30(S4);
  dep_004AFDBC;
end;
end.
