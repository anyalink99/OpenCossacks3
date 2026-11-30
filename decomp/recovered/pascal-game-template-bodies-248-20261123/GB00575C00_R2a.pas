unit GB00575C00_R2a;
interface
type
TD00574C24 = class(TObject)
  Pad: array[0..$E0-5] of Byte;
  FE0: TObject;
  constructor dep_00574C24(AOwner: TObject);
end;
TD00574C24C = class of TD00574C24;
TL = class(TObject)
  procedure dep_0089DD90(P: Pointer);
end;
TS = class(TObject)
  F4: TL;
  function sub_00575C00: TD00574C24;
end;
var dep_005743EC: TD00574C24C;
implementation
constructor TD00574C24.dep_00574C24(AOwner: TObject); begin end;
procedure TL.dep_0089DD90(P: Pointer); begin end;
function TS.sub_00575C00: TD00574C24;
begin
  Result := dep_005743EC.dep_00574C24(nil);
  F4.dep_0089DD90(Result);
  Result.FE0 := Self;
end;
end.
