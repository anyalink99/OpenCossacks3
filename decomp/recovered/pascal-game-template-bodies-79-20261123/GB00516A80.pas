unit GB00516A80;
interface
type
TV00516A80 = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: Boolean;
  Pad1: array[0..$32-$15-1] of Byte;
  F32: Boolean;
  Pad2: array[0..$34-$33-1] of Byte;
  F34: Single;
  F38: Single;
  F3C: Byte;
  procedure dep_00516B70(A, B, C: Integer);
  procedure sub_00516A80(D: Double);
end;
implementation
procedure TV00516A80.dep_00516B70(A, B, C: Integer); begin end;
procedure TV00516A80.sub_00516A80(D: Double);
var L: Double;
begin
  if not F32 and F14 then
    case F3C of
      1:
        begin
          if 0.01 < F34 then L := D / F34 else L := 1;
          F38 := F38 + L;
          if F38 >= 1 then
          begin
            F38 := 1;
            F3C := 0;
          end;
        end;
      2:
        begin
          if 0.01 < F34 then L := D / F34 else L := 1;
          F38 := F38 - L;
          if F38 <= 0 then
          begin
            F38 := 0;
            F3C := 0;
            dep_00516B70(0, 0, 0);
          end;
        end;
    else
      F38 := 1;
    end;
end;
end.
