unit GB0062198C;
interface
type
TXTurnObjectBehaviour = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  function sub_0062198C(const S: AnsiString): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TXTurnObjectBehaviour.sub_0062198C(const S: AnsiString): Boolean;
begin
  if dep_0040BE30(S, 'Enabled') then Result := F18 else Result := False;
end;
end.