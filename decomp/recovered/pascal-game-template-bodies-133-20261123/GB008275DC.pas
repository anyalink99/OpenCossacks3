unit GB008275DC;
interface
type
TR16 = record A, B, C, D: Integer; end;
PR16 = ^TR16;
TB = record
  F0, F4: Integer;
  F8: TR16;
end;
TE = class(TObject)
  function dep_004CA480: PR16;
  procedure dep_007C48B4(const B: TB; D: Single);
end;
TEA = array[0..0] of TE;
PEA = ^TEA;
T4 = class(TObject)
  F4: Integer;
  F8: PEA;
  FC: Integer;
end;
T17C = class(TObject)
  procedure dep_0055B948;
  procedure dep_0055B954(const B: TB);
  procedure dep_0055B988(const B: TB);
end;
T8 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
  F64: Integer;
  F68: Integer;
  F6C: Integer;
  F70: Integer;
  F74: Integer;
  F78: Integer;
  F7C: Integer;
  F80: Integer;
  F84: Integer;
  F88: Integer;
  F8C: Integer;
  F90: Integer;
  F94: Integer;
  F98: Integer;
  F9C: Integer;
  FA0: Integer;
  FA4: Integer;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: Integer;
  FC8: Integer;
  FCC: Integer;
  FD0: Integer;
  FD4: Integer;
  FD8: Integer;
  FDC: Integer;
  FE0: Integer;
  FE4: Integer;
  FE8: Integer;
  FEC: Integer;
  FF0: Integer;
  FF4: Integer;
  FF8: Integer;
  FFC: Integer;
  F100: Integer;
  F104: Integer;
  F108: Integer;
  F10C: Integer;
  F110: Integer;
  F114: Integer;
  F118: Integer;
  F11C: Integer;
  F120: Integer;
  F124: Integer;
  F128: Integer;
  F12C: Integer;
  F130: Integer;
  F134: Integer;
  F138: Integer;
  F13C: Integer;
  F140: Integer;
  F144: Integer;
  F148: Integer;
  F14C: Integer;
  F150: Integer;
  F154: Integer;
  F158: Integer;
  F15C: Integer;
  F160: Integer;
  F164: Integer;
  F168: Integer;
  F16C: Integer;
  F170: Integer;
  F174: Integer;
  F178: Integer;
  F17C: T17C;
  procedure dep_00566078(const B: TB; N: Integer);
  procedure dep_00566E78(const B: TB);
end;
TCC = class(TObject)
  procedure dep_004F00DC(const B: TB);
  procedure dep_004F025C(const B: TB);
end;
TC = class(TObject)
  F4: T4;
  F8: T8;
  FC: TCC;
end;
procedure sub_008275DC(A: Pointer; const B: TB; C: TObject);
function dep_004A396C(const P1, P2: TR16): Single;
implementation
function TE.dep_004CA480: PR16; begin Result := nil; end;
procedure TE.dep_007C48B4(const B: TB; D: Single); begin end;
procedure T17C.dep_0055B948; begin end;
procedure T17C.dep_0055B954(const B: TB); begin end;
procedure T17C.dep_0055B988(const B: TB); begin end;
procedure T8.dep_00566078(const B: TB; N: Integer); begin end;
procedure T8.dep_00566E78(const B: TB); begin end;
procedure TCC.dep_004F00DC(const B: TB); begin end;
procedure TCC.dep_004F025C(const B: TB); begin end;
function dep_004A396C(const P1, P2: TR16): Single; begin Result := 0; end;
procedure sub_008275DC(A: Pointer; const B: TB; C: TObject);
var I: Integer; E: TE;
begin
  with TC(C) do
  begin
    FC.dep_004F00DC(B);
    F8.F17C.dep_0055B948;
    F8.dep_00566078(B, F4.FC);
  end;
  for I := TC(C).F4.FC - 1 downto 0 do
  begin
    E := TC(C).F4.F8^[I];
    E.dep_007C48B4(B, dep_004A396C(B.F8, E.dep_004CA480^));
  end;
  with TC(C) do
  begin
    F8.F17C.dep_0055B954(B);
    F8.dep_00566E78(B);
    F8.F17C.dep_0055B988(B);
    FC.dep_004F025C(B);
  end;
end;
end.
