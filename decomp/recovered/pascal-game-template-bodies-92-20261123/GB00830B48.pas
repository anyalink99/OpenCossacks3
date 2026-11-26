unit GB00830B48;
interface
type
TRec = packed record
  A: array[0..1, 0..1] of Byte;
  Pad: array[0..8] of Byte;
end;
TRow = array[0..65535] of TRec;
PRow = ^TRow;
TRows = array[0..65535] of PRow;
PRows = ^TRows;
TP = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: PRows;
  procedure Outer;
end;
implementation
procedure TP.Outer;
  function sub_00830B48(X, Y: Integer): Byte;
  begin
    Result := F20^[X shr 1]^[Y shr 1].A[X and 1, Y and 1];
  end;
begin
  sub_00830B48(0, 0);
end;
end.
