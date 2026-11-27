unit GB006D4C78;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record A, B, C, D: Single; end;
PGLR = ^TGLR;
TFl = set of 0..7;
TGLR = record
  Pad00: array[0..3] of Byte;
  Pad0: array[0..135] of Byte;
  F8C: TFl;
  F8D: TFl;
  Pad1: array[0..134] of Byte;
  F115: Byte;
  Pad2: array[0..17] of Byte;
  F128: Byte;
  Pad3: array[0..2] of Byte;
  F12C: Single;
  Pad4: array[0..0] of Byte;
  F131: Byte;
  Pad5: array[0..0] of Byte;
  F133: Byte;
  Pad6: array[0..27] of Byte;
  F150: Integer;
  F154: Integer;
end;
TP = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: Integer;
  Pad1: array[0..11] of Byte;
  F64: PGLR;
  Pad2: array[0..151] of Byte;
  F100: Byte;
  Pad3: array[0..0] of Byte;
  F102: Byte;
  F103: Byte;
end;
TO17 = class(TObject)
  function dep_004ECBB8(const P; Q: TObject): TObject;
end;
TO18 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TObject;
  procedure dep_004F00DC(P: TP);
end;
TV = class(TObject)
  Pad0: array[0..12] of Byte;
  F11: Byte;
  Pad1: array[0..5] of Byte;
  F18: TO18;
  F1C: TVec4;
  F2C: TVec4;
  F3C: TVec4;
  F4C: TVec4;
  F5C: Single;
  F60: Integer;
  F64: TVec3;
  F70: Single;
  F74: Byte;
  F75: Byte;
  F76: Boolean;
  F77: Boolean;
  F78: Boolean;
  F79: Boolean;
  F7A: Boolean;
  F7B: Boolean;
  F7C: Boolean;
  F7D: Boolean;
  F7E: Boolean;
  F7F: Boolean;
  F80: Boolean;
  F81: Boolean;
  F82: Boolean;
  F83: Boolean;
  F84: Boolean;
  F85: Boolean;
  F86: Boolean;
  F87: Boolean;
  F88: Byte;
  F89: Byte;
  F8A: Byte;
  F8B: Byte;
  F8C: Byte;
  F8D: Byte;
  Pad2: array[0..1] of Byte;
  F90: Single;
  F94: Single;
  F98: Single;
  F9C: Single;
  FA0: Boolean;
  Pad3: array[0..2] of Byte;
  FA4: TVec4;
  FB4: TVec4;
  FC4: TVec4;
  FD4: TVec4;
  FE4: TVec4;
  FF4: TVec4;
  F104: TVec4;
  F114: TVec4;
  F124: Integer;
  F128: Integer;
  F12C: Boolean;
  Pad4: array[0..2] of Byte;
  F130: Integer;
  F134: Integer;
  F138: TVec4;
  F148: Integer;
  function dep_006D5830: Boolean;
  function dep_006D5844: Boolean;
  procedure M(P: TP);
end;
procedure dep_0088F148(var O: TGLR; A: Byte);
procedure dep_0088F0F0(var O: TGLR; A: Byte);
procedure dep_0088FB14(var O: TGLR; A: Byte);
procedure dep_0088FB78(var O: TGLR; A, B: Byte);
procedure dep_0088FB34(var O: TGLR; A: Byte; S: Single);
function dep_0088F750(var O: TGLR; N: Cardinal): TVec4;
function dep_0088F764(var O: TGLR; N: Cardinal): TVec4;
function dep_0088F778(var O: TGLR; N: Cardinal): TVec4;
function dep_0088F78C(var O: TGLR; N: Cardinal): TVec4;
function dep_0088F7B4(var O: TGLR; N: Cardinal): Integer;
procedure dep_0088FC8C(var O: TGLR; A, B: Cardinal);
procedure dep_0088F608(var O: TGLR; N: Cardinal; const V: TVec4);
procedure dep_0088F650(var O: TGLR; N: Cardinal; const V: TVec4);
procedure dep_0088F5C0(var O: TGLR; N: Cardinal; const V: TVec4);
procedure dep_0088F698(var O: TGLR; N: Cardinal; const V: TVec4);
procedure dep_0088F6E0(var O: TGLR; N: Cardinal; S: Single);
procedure dep_0088F720(var O: TGLR; N: Cardinal; V: Integer);
function dep_004EF158(O: TObject): TO17;
procedure dep_004BE924(O: TObject);
procedure dep_004BE9F8(B: Byte);
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
implementation
procedure dep_0088F148(var O: TGLR; A: Byte); begin end;
procedure dep_0088F0F0(var O: TGLR; A: Byte); begin end;
procedure dep_0088FB14(var O: TGLR; A: Byte); begin end;
procedure dep_0088FB78(var O: TGLR; A, B: Byte); begin end;
procedure dep_0088FB34(var O: TGLR; A: Byte; S: Single); begin end;
function dep_0088F750(var O: TGLR; N: Cardinal): TVec4; begin end;
function dep_0088F764(var O: TGLR; N: Cardinal): TVec4; begin end;
function dep_0088F778(var O: TGLR; N: Cardinal): TVec4; begin end;
function dep_0088F78C(var O: TGLR; N: Cardinal): TVec4; begin end;
function dep_0088F7B4(var O: TGLR; N: Cardinal): Integer; begin Result := 0; end;
procedure dep_0088FC8C(var O: TGLR; A, B: Cardinal); begin end;
procedure dep_0088F608(var O: TGLR; N: Cardinal; const V: TVec4); begin end;
procedure dep_0088F650(var O: TGLR; N: Cardinal; const V: TVec4); begin end;
procedure dep_0088F5C0(var O: TGLR; N: Cardinal; const V: TVec4); begin end;
procedure dep_0088F698(var O: TGLR; N: Cardinal; const V: TVec4); begin end;
procedure dep_0088F6E0(var O: TGLR; N: Cardinal; S: Single); begin end;
procedure dep_0088F720(var O: TGLR; N: Cardinal; V: Integer); begin end;
function TO17.dep_004ECBB8(const P; Q: TObject): TObject; begin Result := nil; end;
procedure TO18.dep_004F00DC(P: TP); begin end;
function TV.dep_006D5830: Boolean; begin Result := False; end;
function TV.dep_006D5844: Boolean; begin Result := False; end;
function dep_004EF158(O: TObject): TO17; begin Result := nil; end;
procedure dep_004BE924(O: TObject); begin end;
procedure dep_004BE9F8(B: Byte); begin end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure TV.M(P: TP);
begin
  F84 := False;
  if P.F102 <> 0 then Exit;
  if dep_006D5830 then
  begin
    F148 := P.F64.F115;
    dep_0088FB14(P.F64^, 3);
    F18.dep_004F00DC(P);
  end;
  if F83 then
  begin
    F85 := (4 in P.F64.F8C);
    if (4 in P.F64.F8C) then
      case F75 of
        0: if P.F100 = 0 then dep_0088F148(P.F64^, 4);
        2: dep_0088F148(P.F64^, 4);
      end
    else
      case F75 of
        0: if P.F100 <> 0 then dep_0088F0F0(P.F64^, 4);
        1: dep_0088F0F0(P.F64^, 4);
      end;
    F84 := True;
  end;
  if F7C and (P.F103 = 0) then
  begin
    F86 := (2 in P.F64.F8C);
    F87 := (0 in P.F64.F8C);
    F88 := P.F64.F131;
    F89 := P.F64.F133;
    F8A := P.F64.F128;
    F90 := P.F64.F12C;
    case F74 of
      0: begin dep_0088F148(P.F64^, 2); dep_0088F148(P.F64^, 0); end;
      1: begin dep_0088F0F0(P.F64^, 2); dep_0088F0F0(P.F64^, 0); dep_0088FB78(P.F64^, 6, 7); end;
      2: begin dep_0088F0F0(P.F64^, 2); dep_0088F0F0(P.F64^, 0); dep_0088FB78(P.F64^, 6, 1); end;
      3: begin dep_0088F148(P.F64^, 2); dep_0088F148(P.F64^, 0); dep_0088F0F0(P.F64^, 0); dep_0088FB34(P.F64^, 7, 0.5); end;
      4: begin dep_0088F148(P.F64^, 2); dep_0088F148(P.F64^, 0); dep_0088F0F0(P.F64^, 0); dep_0088FB34(P.F64^, 7, 1); end;
      5: begin dep_0088F0F0(P.F64^, 2); dep_0088F0F0(P.F64^, 0); dep_0088FB78(P.F64^, 4, 0); end;
    end;
    F84 := True;
  end;
  if F81 then
  begin
    FA0 := (7 in P.F64.F8C);
    if FA0 then
    begin
      dep_0088F148(P.F64^, 7);
      Inc(P.F54);
      F84 := True;
    end;
  end;
  FA4 := dep_0088F750(P.F64^, $404);
  FB4 := dep_0088F764(P.F64^, $404);
  FC4 := dep_0088F778(P.F64^, $404);
  FD4 := dep_0088F78C(P.F64^, $404);
  FE4 := dep_0088F750(P.F64^, $405);
  FF4 := dep_0088F764(P.F64^, $405);
  F104 := dep_0088F778(P.F64^, $405);
  F114 := dep_0088F78C(P.F64^, $405);
  F124 := dep_0088F7B4(P.F64^, $404);
  F128 := dep_0088F7B4(P.F64^, $405);
  if (F7E and not (0 in P.F64.F8D)) or F82 then
  begin
      F12C := (3 in P.F64.F8C);
      F134 := P.F64.F150;
      F130 := P.F64.F154;
      dep_004AFBBC($B00, @F138);
      dep_0088F0F0(P.F64^, 3);
      dep_0088FC8C(P.F64^, $408, $1602);
      dep_004AFCA4(@F64);
      F94 := P.F64.F12C;
      F8B := P.F64.F128;
      if ((2 in P.F64.F8C)) and ((0 in P.F64.F8C)) and (P.F103 = 0) and (0.1 + F94 > F70) then
        dep_0088FB34(P.F64^, F8B, F70 - 0.1);
      F84 := True;
  end
  else
  begin
    if F76 then
    begin
      if F7F then dep_0088F608(P.F64^, $404, F1C);
      if F80 then dep_0088F608(P.F64^, $405, F1C);
      F84 := True;
    end;
    if F77 then
    begin
      if F7F then dep_0088F650(P.F64^, $404, F2C);
      if F80 then dep_0088F650(P.F64^, $405, F2C);
      F98 := P.F64.F12C;
      F8C := P.F64.F128;
      if ((2 in P.F64.F8C)) and ((0 in P.F64.F8C)) and (P.F103 = 0) and (0.1 + F98 > F2C.D) then
        dep_0088FB34(P.F64^, F8C, F2C.D - 0.1);
      F84 := True;
    end;
    if F78 then
    begin
      if F7F then dep_0088F5C0(P.F64^, $404, F3C);
      if F80 then dep_0088F5C0(P.F64^, $405, F3C);
      F84 := True;
    end;
    if F79 then
    begin
      if F7F then dep_0088F698(P.F64^, $404, F4C);
      if F80 then dep_0088F698(P.F64^, $405, F4C);
      F84 := True;
    end;
    if F7A then
    begin
      if F7F then dep_0088F6E0(P.F64^, $404, F5C);
      if F80 then dep_0088F6E0(P.F64^, $405, F5C);
      F9C := P.F64.F12C;
      F8D := P.F64.F128;
      if ((2 in P.F64.F8C)) and ((0 in P.F64.F8C)) and (P.F103 = 0) and (0.1 + F9C > F5C) then
        dep_0088FB34(P.F64^, F8D, F5C - 0.1);
      F84 := True;
    end;
    if F7B then
    begin
      if F7F then dep_0088F720(P.F64^, $404, F60);
      if F80 then dep_0088F720(P.F64^, $405, F60);
      F84 := True;
    end;
    if F7D then
    begin
      F12C := (3 in P.F64.F8C);
      F134 := P.F64.F150;
      F130 := P.F64.F154;
      dep_004AFBBC($B00, @F138);
      dep_0088F0F0(P.F64^, 3);
      dep_0088FC8C(P.F64^, $408, $1602);
      dep_004AFCA4(@F64);
      F94 := P.F64.F12C;
      F8B := P.F64.F128;
      if ((2 in P.F64.F8C)) and ((0 in P.F64.F8C)) and (P.F103 = 0) and (0.1 + F94 > F70) then
        dep_0088FB34(P.F64^, F8B, F70 - 0.1);
      F84 := True;
    end;
  end;
  if dep_006D5844 then
  begin
    dep_004BE924(dep_004EF158(F18.F18).dep_004ECBB8(Pointer(P)^, F18));
    dep_004BE9F8(F11);
  end;
end;
end.
