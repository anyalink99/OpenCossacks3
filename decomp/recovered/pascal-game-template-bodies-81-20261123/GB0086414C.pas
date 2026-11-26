unit GB0086414C;
interface
type
TQ = class(TObject)
  function dep_008653E4(P: TObject): AnsiString;
end;
TS = class(TObject) public
  FPad: array[0..$13] of Byte; F18: TQ;
  function sub_0086414C(P: TObject): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TQ.dep_008653E4(P: TObject): AnsiString; begin Result := ''; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TS.sub_0086414C(P: TObject): Boolean;
var S: AnsiString;
begin
  S := F18.dep_008653E4(P);
  Result := (S = '1') or dep_0040BE30(S, 'true');
end;
end.
