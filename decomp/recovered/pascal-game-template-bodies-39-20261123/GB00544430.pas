unit GB00544430;
interface
type TD00544210 = class(TObject) constructor dep_00544210; end; TD00544210C = class of TD00544210;
type
TW00544430_0 = class;
TV00544430 = class;
TW00544430_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
end;
TV00544430 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW00544430_0;
  procedure sub_00544430;
end;
var dep_00543B74: TD00544210C;
procedure dep_0054428C(P0: TObject);
implementation
constructor TD00544210.dep_00544210;
begin end;
procedure dep_0054428C(P0: TObject);
begin end;
procedure TV00544430.sub_00544430;
var L0: TW00544430_0;
begin
  L0 := TW00544430_0(dep_00543B74.dep_00544210);
  L0.F18 := 'NULL';
  dep_0054428C(L0);
  F1C := L0;
end;
end.
