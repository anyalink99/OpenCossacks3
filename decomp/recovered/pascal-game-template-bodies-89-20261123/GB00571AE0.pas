unit GB00571AE0;
{$G+}
interface
uses GC00571AE0;
type
TX = class(TObject)
  F4: Integer;
  F8: Cardinal;
  FC: TObject;
  procedure sub_00571AE0;
end;
procedure dep_00412B18(var Obj);
implementation
procedure dep_00412B18(var Obj); begin end;
procedure TX.sub_00571AE0;
begin
  if F8 <> 0 then dep_0090353C(1, F8);
  F8 := 0;
  if FC <> nil then dep_00412B18(FC);
end;
end.
