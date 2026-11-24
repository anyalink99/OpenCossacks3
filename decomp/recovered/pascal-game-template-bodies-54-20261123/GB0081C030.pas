unit GB0081C030;
interface
type
TV0081C030 = class;
TV0081C030 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: Boolean;
  procedure dep_0081BE78;
  function sub_0081C030: Boolean;
end;
implementation
procedure TV0081C030.dep_0081BE78;
begin end;
function TV0081C030.sub_0081C030: Boolean;
begin
  if not FC8 then begin
dep_0081BE78;
end;
  Result := FC8;
end;
end.
