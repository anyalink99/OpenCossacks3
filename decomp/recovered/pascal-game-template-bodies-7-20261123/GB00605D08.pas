unit GB00605D08;
interface
type
TV00605D08 = class;
TW00605D08 = class;
TV00605D08 = class(TObject) Pad0: array[0..7] of Byte; FL: TW00605D08; Pad1: array[0..3] of Byte; FI: Integer; function sub_00605D08: Pointer; end;
TW00605D08 = class(TObject)  function dep_0060590C(I: Integer): Pointer; end;
implementation
function TW00605D08.dep_0060590C(I: Integer): Pointer;
begin Result := nil; end;
function TV00605D08.sub_00605D08: Pointer;
begin if FI >= 0 then Result := FL.dep_0060590C(FI) else Result := nil; end;
end.
