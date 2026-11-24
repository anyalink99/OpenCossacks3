unit GB00568C8C;
interface
type
TW00568C8C_0 = class;
TV00568C8C = class;
TW00568C8C_2 = class;
TW00568C8C_3 = class;
TW00568C8C_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
TV00568C8C = class(TObject)
  Pad0: array[0..239] of Byte;
  FF4: Integer;
  function dep_00568C70: TW00568C8C_2;
  procedure sub_00568C8C(var A: AnsiString);
end;
TW00568C8C_2 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW00568C8C_3;
end;
TW00568C8C_3 = class(TObject)
  function dep_004F0BE4(P0: Integer): TW00568C8C_0;
end;
implementation
function TV00568C8C.dep_00568C70: TW00568C8C_2;
begin Result := nil; end;
function TW00568C8C_3.dep_004F0BE4(P0: Integer): TW00568C8C_0;
begin Result := nil; end;
procedure TV00568C8C.sub_00568C8C(var A: AnsiString);
begin
  A := dep_00568C70.F34.dep_004F0BE4(FF4).F10;
end;
end.
