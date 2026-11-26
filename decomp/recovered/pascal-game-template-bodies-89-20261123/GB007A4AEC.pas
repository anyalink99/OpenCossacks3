unit GB007A4AEC;
interface
type
TB = class(TObject)
  constructor Create(AOwner: TObject); virtual;
end;
TBC = class of TB;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TX = class(TObject)
  F4: TL;
  function sub_007A4AEC(C: TBC): TB;
end;
implementation
constructor TB.Create(AOwner: TObject); begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TX.sub_007A4AEC(C: TBC): TB;
var R: TB;
begin
  R := C.Create(Self);
  F4.dep_0089DD90(R);
  Result := R;
end;
end.
