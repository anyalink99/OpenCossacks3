unit GB00872DE4;
interface
type
TV00872DE4 = class;
TV00872DE4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Double;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  procedure sub_00872DE4;
end;
function dep_00873690(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer; P6: Integer): Single; stdcall;
implementation
function dep_00873690(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer; P6: Integer): Single; stdcall;
begin Result := 0; end;
procedure TV00872DE4.sub_00872DE4;
begin
  F1C := 1;
  F8 := dep_00873690(2000, 1, 1, 12, 0, 0, 0);
  F10 := 0;
  F14 := 1128792064;
  F18 := 1128792064;
end;
end.
