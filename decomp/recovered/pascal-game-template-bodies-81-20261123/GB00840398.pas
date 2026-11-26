unit GB00840398;
//SYM TX.sub_00840398
interface
type
TR = class(TObject)
  procedure dep_00895F10(var V; const S: AnsiString);
  procedure dep_00895E58(var V; const S: AnsiString);
  procedure dep_008977B8(var V; const S: AnsiString; N: Integer);
end;
TX = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  function dep_008394E8(P: TR): Boolean;
  function sub_00840398(P: TR): Boolean;
end;
implementation
procedure TR.dep_00895F10(var V; const S: AnsiString); begin end;
procedure TR.dep_00895E58(var V; const S: AnsiString); begin end;
procedure TR.dep_008977B8(var V; const S: AnsiString; N: Integer); begin end;
function TX.dep_008394E8(P: TR): Boolean; begin Result := False; end;
function TX.sub_00840398(P: TR): Boolean;
begin
  Result := False;
  if dep_008394E8(P) then begin
    P.dep_00895F10(F10, 'TurnStep');
    P.dep_00895E58(FC, 'TurnStepInterval');
    P.dep_00895F10(F14, 'EpsilonAngle');
    P.dep_008977B8(F18, 'VirtualUp', 3);
    Result := True;
  end;
end;
end.
