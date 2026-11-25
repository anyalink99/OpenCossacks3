unit GB006166A4;
interface
type
TW1 = class(TObject)
  function dep_00617AA0(const Name: AnsiString): AnsiString;
end;
TV006166A4 = class(TObject)
  F4: Byte;
  F5: Byte;
  F6: Byte;
  F7: Byte;
  F8: Byte;
  F9: Byte;
  Pad0: array[0..1] of Byte;
  FC: AnsiString;
  Pad1: array[0..15] of Byte;
  F20: AnsiString;
  Pad2: array[0..3] of Byte;
  F28: TW1;
  function sub_006166A4(const Name: AnsiString): AnsiString;
end;
var
  dep_008FA324: array[0..2] of AnsiString;
  dep_008FA330: array[0..3] of AnsiString;
  dep_008FA340: array[0..5] of AnsiString;
  dep_008FA358: array[0..1] of AnsiString;
  dep_008FA360: array[0..1] of AnsiString;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function TW1.dep_00617AA0(const Name: AnsiString): AnsiString;
begin Result := ''; end;
function TV006166A4.sub_006166A4(const Name: AnsiString): AnsiString;
begin
  if dep_0040BE30(Name, 'CondEval') then Result := dep_008FA324[F4]
  else if dep_0040BE30(Name, 'CondTyp') then Result := dep_008FA330[F5]
  else if dep_0040BE30(Name, 'CondComp') then Result := dep_008FA340[F6]
  else if dep_0040BE30(Name, 'CondNeg') then Result := dep_008FA358[F7]
  else if dep_0040BE30(Name, 'CondLogNext') then Result := dep_008FA360[F8]
  else if dep_0040BE30(Name, 'CondLogChildren') then Result := dep_008FA360[F9]
  else if dep_0040BE30(Name, 'StackKey') then Result := FC
  else if dep_0040BE30(Name, 'ValStr') then Result := F20
  else Result := F28.dep_00617AA0(Name);
end;
end.
