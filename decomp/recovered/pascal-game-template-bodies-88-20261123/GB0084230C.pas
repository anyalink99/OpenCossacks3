unit GB0084230C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TR = class(TObject)
  procedure dep_00896550(var V: TVec4; const N: AnsiString; C: Integer);
  procedure dep_00895DFC(var B: Boolean; const N: AnsiString);
  procedure dep_00895F10(var V: Single; const N: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TVec4;
  F1C: TVec4;
  F2C: Boolean;
  Pad1: array[0..2] of Byte;
  F30: Single;
  F34: Single;
  F38: Boolean;
  Pad2: array[0..2] of Byte;
  F3C: Single;
  F40: Single;
  F44: Boolean;
  Pad3: array[0..2] of Byte;
  F48: Single;
  F4C: Single;
  function dep_0083959C(P: TR): Boolean;
  function sub_0084230C(P: TR): Boolean;
end;
implementation
procedure TR.dep_00896550(var V: TVec4; const N: AnsiString; C: Integer); begin end;
procedure TR.dep_00895DFC(var B: Boolean; const N: AnsiString); begin end;
procedure TR.dep_00895F10(var V: Single; const N: AnsiString); begin end;
function TX.dep_0083959C(P: TR): Boolean; begin Result := False; end;
function TX.sub_0084230C(P: TR): Boolean;
begin
  Result := False;
  if dep_0083959C(P) then begin
    P.dep_00896550(FC, 'DefaultDirection', 3);
    P.dep_00896550(F1C, 'DefaultUp', 3);
    P.dep_00895DFC(F2C, 'RandomPitchAngle');
    P.dep_00895F10(F30, 'DefaultPitchAngle');
    P.dep_00895F10(F34, 'DeltaPitchAngle');
    P.dep_00895DFC(F38, 'RandomRollAngle');
    P.dep_00895F10(F3C, 'DefaultRollAngle');
    P.dep_00895F10(F40, 'DeltaRollAngle');
    P.dep_00895DFC(F44, 'RandomTurnAngle');
    P.dep_00895F10(F48, 'DefaultTurnAngle');
    P.dep_00895F10(F4C, 'DeltaTurnAngle');
    Result := True;
  end;
end;
end.
