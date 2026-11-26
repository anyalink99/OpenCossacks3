//4FBB94 159 OSWVectorFileObjects.sub_004FBB94 TX.sub_004FBB94
unit GB004FBB94;
{$G+}
interface
uses GC004FBB94;
type
TX = class(TObject)
  Pad0: array[0..$AC-$4-1] of Byte;
  FAC, FB0, FB4, FB8: Cardinal;
  procedure sub_004FBB94;
end;
implementation
procedure TX.sub_004FBB94;
begin
  if dep_00901B6A then
  begin
    if FAC <> 0 then dep_009023A8(1, @FAC);
    if FB0 <> 0 then dep_009023A8(1, @FB0);
    if FB4 <> 0 then dep_009023A8(1, @FB4);
    if FB8 <> 0 then dep_009023A8(1, @FB8);
    FAC := 0;
    FB0 := 0;
    FB4 := 0;
    FB8 := 0;
  end;
end;
end.
