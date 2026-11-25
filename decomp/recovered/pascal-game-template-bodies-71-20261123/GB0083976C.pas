//sym TV0083976C.sub_0083976C
unit GB0083976C;
interface
type
TR = class(TObject)
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895E58(var I: Integer; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
end;
TV0083976C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Integer;
  F1C: AnsiString;
  F20: Integer;
  F24: Boolean;
  F25: Boolean;
  F26: Boolean;
  function dep_0083959C(R: TR): Boolean;
  function sub_0083976C(R: TR): Boolean;
end;
implementation
function TR.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895E58(var I: Integer; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean; begin Result := False; end;
function TV0083976C.dep_0083959C(R: TR): Boolean; begin Result := False; end;
function TV0083976C.sub_0083976C(R: TR): Boolean;
var S: AnsiString; I: Integer; B: Boolean;
begin
  Result := False;
  if dep_0083959C(R) then begin
    if R.dep_00895F6C(S, 'CustomName') then FC := S;
    if R.dep_00895F6C(S, 'RaceName') then F10 := S;
    if R.dep_00895F6C(S, 'BaseName') then F14 := S;
    if R.dep_00895F6C(S, 'PlayerName') then F1C := S;
    if R.dep_00895E58(I, 'PlayerID') then F18 := I;
    if R.dep_00895E58(I, 'Priority') then F20 := I;
    if R.dep_00895DFC(B, 'PlayableObject') then F24 := B;
    if R.dep_00895DFC(B, 'StaticObject') then F25 := B;
    if R.dep_00895DFC(B, 'TargetObject') then F26 := B;
    Result := True;
  end;
end;
end.
