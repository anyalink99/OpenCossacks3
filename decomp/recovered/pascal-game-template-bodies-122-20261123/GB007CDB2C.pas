unit GB007CDB2C;
interface
type
TW = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: AnsiString;
  Pad1: array[0..76] of Byte;
  F85: Boolean;
  Pad1b: array[0..5] of Byte;
  F8C: Byte;
  Pad2: array[0..2] of Byte;
  F90: Single;
  F94: Byte;
  F95: Byte;
  Pad3: array[0..1] of Byte;
  F98: Single;
  F9C: Byte;
  F9D: Byte;
  Pad4: array[0..1] of Byte;
  FA0: Single;
  FA4: Byte;
  procedure dep_0083DEEC(P: TObject);
end;
TC8 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW;
end;
TCC = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: Boolean;
end;
TAC = class(TObject)
  Pad0: array[0..407] of Byte;
  F19C: Integer;
end;
TX = class;
T198 = class(TObject)
  procedure dep_0082BC98(P: TX);
end;
TX = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Pointer;
  FAC: TAC;
  Pad1: array[0..3] of Byte;
  FB4: TX;
  Pad2: array[0..15] of Byte;
  FC8: TC8;
  FCC: TCC;
  Pad3: array[0..131] of Byte;
  F154: Integer;
  F158: Integer;
  Pad4: array[0..11] of Byte;
  F168: Integer;
  F16C: Integer;
  Pad5: array[0..39] of Byte;
  F198: T198;
  F19C: Boolean;
  function dep_007CCFF8: Boolean;
  function dep_007CD02C: Boolean;
  function dep_007CC808(P: TX; S: Single): Byte;
  procedure M(P1: Pointer; P2: TX);
end;
var
  dep_008FC930: ^AnsiString;
function dep_0078EB78(A, B: Pointer): Boolean;
function dep_0078EBD8(A, B: Pointer): Boolean;
implementation
procedure TW.dep_0083DEEC(P: TObject); begin end;
procedure T198.dep_0082BC98(P: TX); begin end;
function TX.dep_007CCFF8: Boolean; begin Result := False; end;
function TX.dep_007CD02C: Boolean; begin Result := False; end;
function TX.dep_007CC808(P: TX; S: Single): Byte; begin Result := 0; end;
function dep_0078EB78(A, B: Pointer): Boolean; begin Result := False; end;
function dep_0078EBD8(A, B: Pointer): Boolean; begin Result := False; end;
procedure TX.M(P1: Pointer; P2: TX);
var B: TX; W: TW;
begin
  F168 := -1;
  F16C := -1;
  B := P2;
  B.F168 := -1;
  B.F16C := -1;
  if dep_007CCFF8 then begin
    if not B.dep_007CCFF8 then Inc(B.F154);
  end else if B.dep_007CCFF8 then Inc(F154);
  if dep_007CD02C then begin
    if not B.dep_007CD02C then begin
      Inc(B.F158);
      if (P2.FAC <> nil) and FC8.F1C.F85 then Inc(P2.FAC.F19C);
    end;
  end else if B.dep_007CD02C then begin
    Inc(F158);
    if (FAC <> nil) and P2.FC8.F1C.F85 then Inc(FAC.F19C);
  end;
  if F19C and FCC.F48 and P2.F19C then F198.dep_0082BC98(P2);
  W := FC8.F1C;
  if W.F34 = dep_008FC930^ then Exit;
  FB4 := P2;
  if (W.F8C <> 4) and ((FA8 = P2.FA8) or dep_0078EB78(FA8, P2.FA8)) then begin
    if (W.F94 <> 0) and P2.FCC.F48 then Exit;
    case W.F8C of
      5: W.dep_0083DEEC(Self);
      0: if dep_007CC808(P2, W.F90) = 0 then W.dep_0083DEEC(Self);
      1: if dep_007CC808(P2, W.F90) = 1 then W.dep_0083DEEC(Self);
      2: if dep_007CC808(P2, W.F90) = 2 then W.dep_0083DEEC(Self);
      3: if dep_007CC808(P2, W.F90) = 3 then W.dep_0083DEEC(Self);
    end;
  end else if (W.F95 <> 4) and (P2.FA8 <> FA8) and dep_0078EBD8(FA8, P2.FA8) then begin
    if (W.F9C <> 0) and P2.FCC.F48 then Exit;
    case W.F95 of
      5: W.dep_0083DEEC(Self);
      0: if dep_007CC808(P2, W.F98) = 0 then W.dep_0083DEEC(Self);
      1: if dep_007CC808(P2, W.F98) = 1 then W.dep_0083DEEC(Self);
      2: if dep_007CC808(P2, W.F98) = 2 then W.dep_0083DEEC(Self);
      3: if dep_007CC808(P2, W.F98) = 3 then W.dep_0083DEEC(Self);
    end;
  end else if W.F9D <> 4 then begin
    if (W.FA4 <> 0) and P2.FCC.F48 then Exit;
    case W.F9D of
      5: W.dep_0083DEEC(Self);
      0: if dep_007CC808(P2, W.FA0) = 0 then W.dep_0083DEEC(Self);
      1: if dep_007CC808(P2, W.FA0) = 1 then W.dep_0083DEEC(Self);
      2: if dep_007CC808(P2, W.FA0) = 2 then W.dep_0083DEEC(Self);
      3: if dep_007CC808(P2, W.FA0) = 3 then W.dep_0083DEEC(Self);
    end;
  end;
end;
end.
