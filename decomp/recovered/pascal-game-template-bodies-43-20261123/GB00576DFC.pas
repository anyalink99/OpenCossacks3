unit GB00576DFC;
interface
type
TV00576DFC = class;
TV00576DFC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: array[0..0] of Integer;
  function sub_00576DFC(A: Integer): Integer;
end;
implementation
function TV00576DFC.sub_00576DFC(A: Integer): Integer;
begin
  Result := F8[(A and 127)];
end;
end.
