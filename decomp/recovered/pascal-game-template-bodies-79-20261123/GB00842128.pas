unit GB00842128;
interface
type
TP = class(TObject)
  procedure dep_00896550(var A; const S: AnsiString; N: Integer);
  procedure dep_00895DFC(var A; const S: AnsiString);
  procedure dep_00895F10(var A; const S: AnsiString);
end;
TV = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: array[0..3] of Single;
  F1C: array[0..3] of Single;
  F2C, F30, F34, F38, F3C, F40, F44, F48, F4C: Integer;
  function dep_008394E8(P: TP): Boolean;
  function sub_00842128(P: TP): Boolean;
end;
implementation
procedure TP.dep_00896550(var A; const S: AnsiString; N: Integer); begin end;
procedure TP.dep_00895DFC(var A; const S: AnsiString); begin end;
procedure TP.dep_00895F10(var A; const S: AnsiString); begin end;
function TV.dep_008394E8(P: TP): Boolean; begin end;
function TV.sub_00842128(P: TP): Boolean;
begin
  Result := False;
  if dep_008394E8(P) then begin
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
