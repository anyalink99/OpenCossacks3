unit GC007B19F4;
interface
type
TG4 = class(TObject)
  procedure dep_0079AC5C(O: TObject);
end;
TG3 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TG4;
end;
TG2 = class(TObject)
  procedure dep_0079AEE8(O: TObject);
end;
TG1 = class(TObject)
  Pad0: array[0..$130-5] of Byte;
  F130: TG2;
  function dep_00742070: TG3;
end;
TG0 = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TG1;
end;
var dep_008FA508: TG0;
implementation
procedure TG4.dep_0079AC5C(O: TObject); begin end;
procedure TG2.dep_0079AEE8(O: TObject); begin end;
function TG1.dep_00742070: TG3; begin Result := nil; end;
end.
