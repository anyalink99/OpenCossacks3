unit GB004E636C;
interface
type
TP004E636C = class(TObject)
  constructor Create(B: Pointer);
end;
TV004E636C = class(TP004E636C)
  class procedure dep_004E64FC(const Ext: AnsiString; A: Integer; C: TClass);
  constructor Create;
end;
var dep_004E61D0: Pointer;
  dep_00902EB0: TV004E636C;
  dep_0043073C: TClass;
  dep_0043087C: TClass;
  dep_004309C0: TClass;
  dep_004D2E40: TClass;
implementation
constructor TP004E636C.Create(B: Pointer); begin end;
class procedure TV004E636C.dep_004E64FC(const Ext: AnsiString; A: Integer; C: TClass); begin end;
constructor TV004E636C.Create;
begin
  inherited Create(dep_004E61D0);
  dep_00902EB0 := Self;
  dep_004E64FC('wmf', 0, dep_0043073C);
  dep_004E64FC('emf', 0, dep_0043073C);
  dep_004E64FC('bmp', 0, dep_0043087C);
  dep_004E64FC('ico', 0, dep_004309C0);
  dep_004E64FC('jpg', 0, dep_004D2E40);
end;
end.
