unit GB00839600;
//sym TX.slot1
interface
type
TR = class(TObject)
  procedure dep_00895F6C(var S: AnsiString; const N: AnsiString);
  procedure dep_00895E58(var V: Integer; const N: AnsiString);
  procedure dep_00895DFC(var V: Boolean; const N: AnsiString);
end;
TX = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC, F10, F14: AnsiString;
  F18: Integer;
  F1C: AnsiString;
  F20: Integer;
  F24, F25, F26: Boolean;
  function dep_008394E8(P: TR): Boolean;
  function slot1(P: TR): Boolean;
end;
implementation
procedure TR.dep_00895F6C(var S: AnsiString; const N: AnsiString); begin end;
procedure TR.dep_00895E58(var V: Integer; const N: AnsiString); begin end;
procedure TR.dep_00895DFC(var V: Boolean; const N: AnsiString); begin end;
function TX.dep_008394E8(P: TR): Boolean; begin Result := False; end;
function TX.slot1(P: TR): Boolean;
begin
  Result := False;
  if dep_008394E8(P) then begin
    P.dep_00895F6C(FC, 'CustomName');
    P.dep_00895F6C(F10, 'RaceName');
    P.dep_00895F6C(F14, 'BaseName');
    P.dep_00895F6C(F1C, 'PlayerName');
    P.dep_00895E58(F18, 'PlayerID');
    P.dep_00895E58(F20, 'Priority');
    P.dep_00895DFC(F24, 'PlayableObject');
    P.dep_00895DFC(F25, 'StaticObject');
    P.dep_00895DFC(F26, 'TargetObject');
    Result := True;
  end;
end;
end.
