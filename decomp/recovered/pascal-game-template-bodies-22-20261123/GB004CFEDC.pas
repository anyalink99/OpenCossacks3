unit GB004CFEDC;
interface
type
TV004CFEDC = class;
TV004CFEDC = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  procedure sub_004CFEDC;
end;
implementation
procedure TV004CFEDC.sub_004CFEDC;
begin
  F34 := (F34 + 1);
end;
end.
