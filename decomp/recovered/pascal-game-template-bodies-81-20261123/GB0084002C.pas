unit GB0084002C;
//sym TX.sub_0084002C
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = class(TObject)
  procedure dep_00895F10(var V: Single; const N: AnsiString);
  procedure dep_00895E58(var V: Integer; const N: AnsiString);
  procedure dep_008977B8(var V: TVec3; const N: AnsiString; K: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: Integer;
  F14: Single;
  F18: TVec3;
  function dep_008394E8(R: TR): Boolean;
  function sub_0084002C(R: TR): Boolean;
end;
implementation
procedure TR.dep_00895F10(var V: Single; const N: AnsiString); begin end;
procedure TR.dep_00895E58(var V: Integer; const N: AnsiString); begin end;
procedure TR.dep_008977B8(var V: TVec3; const N: AnsiString; K: Integer); begin end;
function TX.dep_008394E8(R: TR): Boolean; begin Result := False; end;
function TX.sub_0084002C(R: TR): Boolean;
begin
  Result := False;
  if dep_008394E8(R) then begin
    R.dep_00895F10(FC, 'MoveStep');
    R.dep_00895E58(F10, 'MoveStepInterval');
    R.dep_00895F10(F14, 'EpsilonDistance');
    R.dep_008977B8(F18, 'VirtualDirection', 3);
    Result := True;
  end;
end;
end.
