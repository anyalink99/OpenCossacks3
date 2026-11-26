unit GB006230A8;
interface
type
TV = record X, Y, Z: Single; end;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  Pad0: array[0..$50-5] of Byte;
  F50: Integer;
  F54: Integer;
  F58: Boolean;
  F59: Boolean;
  F5A: Boolean;
  Pad1: Byte;
  F5C: TV;
  Pad2: array[0..$70-$68-1] of Byte;
  F70: Single;
  F74: Integer;
  F78: Boolean;
  constructor Create;
end;
function dep_004A2144(X, Y, Z: Single): TV;
implementation
function dep_004A2144(X, Y, Z: Single): TV; begin end;
constructor TP.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  F50 := 0;
  F54 := 0;
  F58 := True;
  F59 := False;
  F5A := False;
  F5C := dep_004A2144(0, 0, 0);
  F70 := -1;
  F74 := 0;
  F78 := False;
end;
end.
