unit GB008400EC;
interface
type
TR = class(TObject)
  procedure dep_00895F10(var V: Single; const N: AnsiString);
  procedure dep_00895E58(var V: Integer; const N: AnsiString);
  procedure dep_008977B8(var V: Integer; const N: AnsiString; K: Integer);
end;
TXMoveProperty = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: Integer;
  F14: Single;
  F18: Integer;
  function dep_0083959C(P: TR): Boolean;
  function sub_008400EC(P: TR): Boolean;
end;
implementation
procedure TR.dep_00895F10(var V: Single; const N: AnsiString); begin end;
procedure TR.dep_00895E58(var V: Integer; const N: AnsiString); begin end;
procedure TR.dep_008977B8(var V: Integer; const N: AnsiString; K: Integer); begin end;
function TXMoveProperty.dep_0083959C(P: TR): Boolean; begin Result := False; end;
function TXMoveProperty.sub_008400EC(P: TR): Boolean;
begin
  Result := False;
  if dep_0083959C(P) then begin
    P.dep_00895F10(FC, 'MoveStep');
    P.dep_00895E58(F10, 'MoveStepInterval');
    P.dep_00895F10(F14, 'EpsilonDistance');
    P.dep_008977B8(F18, 'VirtualDirection', 3);
    Result := True;
  end;
end;
end.