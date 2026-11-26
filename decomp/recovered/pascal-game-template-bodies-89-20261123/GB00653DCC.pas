unit GB00653DCC;
interface
type
TVec = record X, Y, Z: Single; end;
TVO = object
  X, Y, Z: Single;
  procedure dep_004A21B4(const V: TVec);
end;
T44 = class(TObject)
  function dep_00890D28: TVec;
end;
T4 = class(TObject)
  procedure dep_007D7524(P: Integer; var V: TVO; const W: TVec; A, B, C, D, E, F: Integer);
end;
T5C = class(TObject)
  F4: T4;
end;
T4C = class(TObject)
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
  F5C: T5C;
end;
TOb = class(TObject)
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
  F44: T44;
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
  F17C: Integer;
  F180: Integer;
  F184: Integer;
  F188: Integer;
  F18C: Integer;
  F190: Integer;
  F194: Integer;
  F198: Integer;
  F19C: Integer;
  F1A0: Integer;
  F1A4: Integer;
  function dep_007CFAFC(var V: TVO; const W: TVec; B: Byte; C, D, E: Integer): Integer;
end;
TM = class(TObject)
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
  F4C: T4C;
  function dep_00706090(Id: Integer): TOb;
end;
function dep_00705944: TM;
function dep_004A2188(X, Y, Z: Single): TVec;
function sub_00653DCC(Id: Integer; X, Z: Single; Flag: Boolean; B: Byte): Integer; stdcall;
implementation
procedure TVO.dep_004A21B4(const V: TVec); begin end;
function T44.dep_00890D28: TVec; begin end;
procedure T4.dep_007D7524(P: Integer; var V: TVO; const W: TVec; A, B, C, D, E, F: Integer); begin end;
function TOb.dep_007CFAFC(var V: TVO; const W: TVec; B: Byte; C, D, E: Integer): Integer; begin Result := 0; end;
function TM.dep_00706090(Id: Integer): TOb; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function dep_004A2188(X, Y, Z: Single): TVec; begin end;
function sub_00653DCC(Id: Integer; X, Z: Single; Flag: Boolean; B: Byte): Integer; stdcall;
var O: TOb; R: TVec; L: TVO; A: TVec;
begin
  O := dep_00705944.dep_00706090(Id);
  if O <> nil then
  begin
    A := O.F44.dep_00890D28;
    L.dep_004A21B4(A);
    R := dep_004A2188(X, 0, Z);
    if Flag then
    begin
      dep_00705944.F4C.F5C.F4.dep_007D7524(O.FD0, L, R, 1, 0, 0, 60, 0, 0);
      Result := O.F1A4;
    end
    else
      Result := O.dep_007CFAFC(L, R, B, 0, 0, 60);
  end
  else
    Result := 0;
end;
end.
