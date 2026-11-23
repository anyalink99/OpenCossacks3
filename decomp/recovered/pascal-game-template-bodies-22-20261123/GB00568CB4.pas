unit GB00568CB4;
interface
type
TV00568CB4 = class;
TW00568CB4_1 = class;
TW00568CB4_2 = class;
TV00568CB4 = class(TObject)
  Pad0: array[0..239] of Byte;
  FF4: Integer;
  function dep_00568C70: TW00568CB4_2;
  procedure sub_00568CB4(A: Integer);
end;
TW00568CB4_1 = class(TObject)
  function dep_004F0DB4(P0: Integer): Integer;
end;
TW00568CB4_2 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW00568CB4_1;
end;
implementation
function TV00568CB4.dep_00568C70: TW00568CB4_2;
begin Result := nil; end;
function TW00568CB4_1.dep_004F0DB4(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00568CB4.sub_00568CB4(A: Integer);
begin
  FF4 := dep_00568C70.F34.dep_004F0DB4(A);
end;
end.
