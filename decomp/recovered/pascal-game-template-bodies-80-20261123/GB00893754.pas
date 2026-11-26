//893754 144 _Unit360.sub_00893754 TX.sub_00893754
unit GB00893754;
interface
type
TX = class;
TD008929BC = class(TObject)
  constructor dep_008929BC(O: TX; const S: AnsiString);
  function dep_00892978: Integer;
end;
TD008929BCC = class of TD008929BC;
T24 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  procedure dep_0089DF80(I: Integer; O: TD008929BC);
end;
TX = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: Integer;
  Pad1: array[0..$24-$18-1] of Byte;
  F24: T24;
  function dep_008936E0(const S: AnsiString): TD008929BC;
  procedure dep_00893538;
  function sub_00893754(N: Integer; S: AnsiString): TD008929BC;
end;
var dep_008922B8: TD008929BCC;
implementation
constructor TD008929BC.dep_008929BC(O: TX; const S: AnsiString); begin end;
function TD008929BC.dep_00892978: Integer; begin Result := 0; end;
procedure T24.dep_0089DF80(I: Integer; O: TD008929BC); begin end;
function TX.dep_008936E0(const S: AnsiString): TD008929BC; begin Result := nil; end;
procedure TX.dep_00893538; begin end;
function TX.sub_00893754(N: Integer; S: AnsiString): TD008929BC;
begin
  if N > F24.FC then
    Result := dep_008936E0(S)
  else
  begin
    dep_00893538;
    Result := dep_008922B8.dep_008929BC(Self, S);
    F24.dep_0089DF80(N, Result);
    Inc(F14, Result.dep_00892978);
  end;
end;
end.
