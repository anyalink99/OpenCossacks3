unit GB00841E28;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = class(TObject)
  procedure dep_008977B8(var V: TVec3; const N: AnsiString; C: Integer);
  function dep_00895DFC(var V: Boolean; const N: AnsiString): Boolean;
  procedure dep_00895F10(var V: Single; const N: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TVec3;
  F18: Boolean;
  Pad1: array[0..2] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  function dep_0083959C(P: TR): Boolean;
  function M0(P: TR): Boolean;
end;
implementation
procedure TR.dep_008977B8(var V: TVec3; const N: AnsiString; C: Integer); begin end;
function TR.dep_00895DFC(var V: Boolean; const N: AnsiString): Boolean; begin Result := False; end;
procedure TR.dep_00895F10(var V: Single; const N: AnsiString); begin end;
function TX.dep_0083959C(P: TR): Boolean; begin Result := False; end;
function TX.M0(P: TR): Boolean;
begin
  Result := False;
  if dep_0083959C(P) then begin
    P.dep_008977B8(FC, 'DefaultScale', 3);
    P.dep_00895DFC(F18, 'RandomScale');
    P.dep_00895F10(F1C, 'MinScaleFactor');
    P.dep_00895F10(F20, 'MaxScaleFactor');
    P.dep_00895F10(F24, 'DefaultScaleFactor');
    Result := True;
  end;
end;
end.
