unit GB0079AFAC;
interface
type
TV0079AFAC = class;
TV0079AFAC = class(TObject) Pad0: array[0..7] of Byte; FA: array of Pointer; function sub_0079AFAC: Integer; end;
implementation
function TV0079AFAC.sub_0079AFAC: Integer;
begin Result := High(FA) + 1; end;
end.
