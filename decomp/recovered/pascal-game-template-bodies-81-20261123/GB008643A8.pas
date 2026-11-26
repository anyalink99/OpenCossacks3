unit GB008643A8;
interface
type
TQ = class(TObject)
  function dep_008653AC(P: TObject): AnsiString;
end;
TS = class(TObject) public
  FPad: array[0..$13] of Byte; F18: TQ;
  function sub_008643A8(P: TObject): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TQ.dep_008653AC(P: TObject): AnsiString; begin Result := ''; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TS.sub_008643A8(P: TObject): Boolean;
begin
  Result := (F18.dep_008653AC(P) = '1') or dep_0040BE30(F18.dep_008653AC(P), 'true');
end;
end.
