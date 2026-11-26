unit GB005BB6A8;
interface
type
TX = class(TObject)
  Pad0: array[0..$210-5] of Byte;
  F210: Byte;
  Pad1: array[0..$220-$211-1] of Byte;
  F220: Double;
  procedure sub_005BB6A8;
end;
procedure dep_00891630(var L: Int64);
var dep_00904368: Int64;
implementation
procedure dep_00891630(var L: Int64); begin end;
procedure TX.sub_005BB6A8;
var L: Int64;
begin
  if F210 = 1 then begin
    dep_00891630(L);
    F220 := L / dep_00904368;
  end;
end;
end.
