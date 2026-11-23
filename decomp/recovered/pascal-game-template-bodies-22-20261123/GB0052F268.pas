unit GB0052F268;
interface
type
TV0052F268 = class;
TV0052F268 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure sub_0052F268;
end;
implementation
procedure TV0052F268.sub_0052F268;
begin
  FC := (FC + 1);
end;
end.
