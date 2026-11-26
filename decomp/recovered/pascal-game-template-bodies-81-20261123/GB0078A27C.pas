unit GB0078A27C;
interface
type
TQ = class(TObject) public
  F4: AnsiString; FPad: array[0..$97] of Byte; FA0: TObject;
end;
TD00789BE4 = class(TQ) constructor dep_00789BE4; end;
TD00789BE4C = class of TD00789BE4;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TS = class(TObject) public
  F4: TL;
  function dep_0078A374: Integer;
  function sub_0078A27C: TQ;
end;
var dep_00789794: TD00789BE4C;
function dep_0040C758(V: Integer): AnsiString;
implementation
constructor TD00789BE4.dep_00789BE4; begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TS.dep_0078A374: Integer; begin Result := 0; end;
function dep_0040C758(V: Integer): AnsiString; begin Result := ''; end;
function TS.sub_0078A27C: TQ;
begin
  Result := dep_00789794.dep_00789BE4;
  F4.dep_0089DD90(Result);
  Result.FA0 := Self;
  Result.F4 := 'army' + dep_0040C758(dep_0078A374);
end;
end.
