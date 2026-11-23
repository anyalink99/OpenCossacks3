unit GB0087A3FC;
interface
type TD0087999C = class(TObject) constructor dep_0087999C(P0: Integer); end; TD0087999CC = class of TD0087999C;
type
TV0087A3FC = class;
TV0087A3FC = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  Pad1: array[0..247] of Byte;
  F118: TD0087999C;
  procedure sub_0087A3FC;
end;
var dep_00879428: TD0087999CC;
procedure dep_00412B18(var P0);
implementation
constructor TD0087999C.dep_0087999C(P0: Integer);
begin end;
procedure dep_00412B18(var P0);
begin end;
procedure TV0087A3FC.sub_0087A3FC;
begin
  if F118 <> nil then begin
F1C := 0;
dep_00412B18(F118);
end;
  F118 := dep_00879428.dep_0087999C(128);
end;
end.
