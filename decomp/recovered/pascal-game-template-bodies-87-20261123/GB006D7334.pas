unit GB006D7334;
interface
type
TXAlphaFadeAroundEffect = class(TObject)
  procedure dep_006D64F8;
  function dep_006D67DC: Integer;
  function sub_006D7334(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TXAlphaFadeAroundEffect.dep_006D64F8; begin end;
function TXAlphaFadeAroundEffect.dep_006D67DC: Integer; begin Result := 0; end;
function TXAlphaFadeAroundEffect.sub_006D7334(const S: AnsiString): Integer;
begin
  if dep_0040BE30(S, 'ClearObjects') then dep_006D64F8
  else if dep_0040BE30(S, 'GetCount') then Result := dep_006D67DC
  else Result := 0;
end;
end.