unit GB00840450;
interface
type
TV3 = record X, Y, Z: Single; end;
TR = class(TObject)
  function dep_00895DFC(var B: Byte; const S: AnsiString): Boolean;
  function dep_00895E58(var I: Integer; const S: AnsiString): Boolean;
  function dep_00895F10(var V: Single; const S: AnsiString): Boolean;
  function dep_00895F6C(var V: AnsiString; const S: AnsiString): Boolean;
  function dep_008977B8(var V: TV3; const S: AnsiString; N: Integer): Boolean;
  function dep_008960F4(O: TObject; const S: AnsiString; N: Integer): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Single;
  F14: Single;
  F18: TV3;
  function dep_0083959C(A: TR): Boolean;
  function M(A: TR): Boolean;
end;
implementation
function TR.dep_00895DFC(var B: Byte; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895E58(var I: Integer; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895F10(var V: Single; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895F6C(var V: AnsiString; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_008977B8(var V: TV3; const S: AnsiString; N: Integer): Boolean; begin Result := False; end;
function TR.dep_008960F4(O: TObject; const S: AnsiString; N: Integer): Boolean; begin Result := False; end;
function TX.dep_0083959C(A: TR): Boolean; begin Result := False; end;
function TX.M(A: TR): Boolean;
begin
  Result := False;
  if dep_0083959C(A) then begin
    A.dep_00895F10(F10, 'TurnStep');
    A.dep_00895E58(FC, 'TurnStepInterval');
    A.dep_00895F10(F14, 'EpsilonAngle');
    A.dep_008977B8(F18, 'VirtualUp', 3);
    Result := True;
  end;
end;
end.
