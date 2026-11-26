unit GB00841D44;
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
  FC: TV3;
  F18: Byte;
  Pad1: array[0..$1C-$19-1] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  function dep_008394E8(A: TR): Boolean;
  function M(A: TR): Boolean;
end;
implementation
function TR.dep_00895DFC(var B: Byte; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895E58(var I: Integer; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895F10(var V: Single; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895F6C(var V: AnsiString; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_008977B8(var V: TV3; const S: AnsiString; N: Integer): Boolean; begin Result := False; end;
function TR.dep_008960F4(O: TObject; const S: AnsiString; N: Integer): Boolean; begin Result := False; end;
function TX.dep_008394E8(A: TR): Boolean; begin Result := False; end;
function TX.M(A: TR): Boolean;
begin
  Result := False;
  if dep_008394E8(A) then begin
    A.dep_008977B8(FC, 'DefaultScale', 3);
    A.dep_00895DFC(F18, 'RandomScale');
    A.dep_00895F10(F1C, 'MinScaleFactor');
    A.dep_00895F10(F20, 'MaxScaleFactor');
    A.dep_00895F10(F24, 'DefaultScaleFactor');
    Result := True;
  end;
end;
end.
