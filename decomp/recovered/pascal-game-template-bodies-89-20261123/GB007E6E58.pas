//@TS.sub_007E6E58
unit GB007E6E58;
interface
type
TL = class(TObject)
  procedure dep_0089DD90(P: Pointer);
end;
TS = class(TObject)
  F4: TL;
  procedure dep_007E6CC4(P: TObject);
  function sub_007E6E58: TObject;
end;
var dep_007E61A4: TClass;
implementation
procedure TL.dep_0089DD90(P: Pointer); begin end;
procedure TS.dep_007E6CC4(P: TObject); begin end;
function TS.sub_007E6E58: TObject;
var R: TObject;
begin
  Self := Self;
  Self := Self;
  R := dep_007E61A4.Create;
  dep_007E6CC4(R);
  F4.dep_0089DD90(R);
  Result := R;
end;
end.
