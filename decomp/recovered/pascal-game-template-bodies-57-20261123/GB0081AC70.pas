unit GB0081AC70;
interface
type
TW0081AC70_0 = class;
TW0081AC70_1 = class;
TW0081AC70_2 = class;
TW0081AC70_3 = class;
TV0081AC70 = class;
TW0081AC70_0 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Integer;
end;
TW0081AC70_1 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW0081AC70_2;
end;
TW0081AC70_2 = class(TObject)
  function dep_004F0BE4(P0: Integer): TW0081AC70_0;
end;
TW0081AC70_3 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: TW0081AC70_1;
end;
TV0081AC70 = class(TObject)
  Pad0: array[0..451] of Byte;
  F1C8: TW0081AC70_3;
  function sub_0081AC70(A: Integer): Boolean;
end;
implementation
function TW0081AC70_2.dep_004F0BE4(P0: Integer): TW0081AC70_0;
begin Result := nil; end;
function TV0081AC70.sub_0081AC70(A: Integer): Boolean;
begin
  Result := (F1C8.FAC.F34.dep_004F0BE4(A).F68 <> 0);
end;
end.
