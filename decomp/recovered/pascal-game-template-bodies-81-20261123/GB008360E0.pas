unit GB008360E0;
interface
type
TI = class(TObject)
  F4: AnsiString;
  procedure dep_00836008;
end;
TD008358B4 = class(TI) constructor dep_008358B4(AOwner: TObject); end;
TD008358B4C = class of TD008358B4;
TX = class(TObject)
  function sub_008360E0(S: AnsiString): TI;
end;
var
  dep_0083340C: TD008358B4C;
implementation
procedure TI.dep_00836008; begin end;
constructor TD008358B4.dep_008358B4(AOwner: TObject); begin end;
function TX.sub_008360E0(S: AnsiString): TI;
begin
  if S = '' then S := '<noname>';
  Result := dep_0083340C.dep_008358B4(Self);
  Result.F4 := S;
  Result.dep_00836008;
end;
end.
