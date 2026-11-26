unit GB00839E78;
interface
type
TR = class(TObject)
  function dep_00895DFC(var B: Byte; const S: AnsiString): Boolean;
  function dep_00895E58(var I: Integer; const S: AnsiString): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Byte;
  Pad1: array[0..$10-$D-1] of Byte;
  F10: Integer;
  function dep_0083959C(A: TR): Boolean;
  function M(A: TR): Boolean;
end;
implementation
function TR.dep_00895DFC(var B: Byte; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895E58(var I: Integer; const S: AnsiString): Boolean; begin Result := False; end;
function TX.dep_0083959C(A: TR): Boolean; begin Result := False; end;
function TX.M(A: TR): Boolean;
var B: Byte; I: Integer;
begin
  Result := False;
  if dep_0083959C(A) then begin
    if A.dep_00895DFC(B, 'VisibleAtDesignTime') then FC := B;
    if A.dep_00895E58(I, 'DesignPriority') then F10 := I;
    Result := True;
  end;
end;
end.
