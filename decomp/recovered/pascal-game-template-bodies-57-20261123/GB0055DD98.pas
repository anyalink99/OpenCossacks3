unit GB0055DD98;
interface
type
TW0055DD98_0 = class;
TV0055DD98 = class;
TW0055DD98_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV0055DD98 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0055DD98_0;
  function sub_0055DD98: Boolean;
end;
implementation
function TV0055DD98.sub_0055DD98: Boolean;
begin
  Result := (FC.F8 <> 0);
end;
end.
