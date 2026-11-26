unit GB008936E0;
interface
type
TX = class;
TD008929BC = class(TObject)
  constructor dep_008929BC(O: TX; S: AnsiString);
  function dep_00892978: Integer;
end;
TD008929BCC = class of TD008929BC;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  Pad1: array[0..$24-$18-1] of Byte;
  F24: TObject;
  procedure dep_00893538;
  function sub_008936E0(S: AnsiString): TD008929BC;
end;
var
  dep_008922B8: TD008929BCC;
procedure dep_0089DD90(O: TObject; P: TObject);
implementation
constructor TD008929BC.dep_008929BC(O: TX; S: AnsiString); begin end;
function TD008929BC.dep_00892978: Integer; begin Result := 0; end;
procedure TX.dep_00893538; begin end;
procedure dep_0089DD90(O: TObject; P: TObject); begin end;
function TX.sub_008936E0(S: AnsiString): TD008929BC;
begin
  dep_00893538;
  Result := dep_008922B8.dep_008929BC(Self, S);
  dep_0089DD90(F24, Result);
  Inc(F14, Result.dep_00892978);
end;
end.
