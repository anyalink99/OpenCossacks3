unit GB0053F6D4;
interface
type
TV0053F6D4 = class;
TV0053F6D4 = class(TObject)
  Pad0: array[0..183] of Byte;
  FBC: Byte;
  function sub_0053F6D4: Boolean;
end;
implementation
function TV0053F6D4.sub_0053F6D4: Boolean;
begin
  Result := (FBC = 3);
end;
end.
