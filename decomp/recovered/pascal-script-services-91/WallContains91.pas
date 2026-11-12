unit WallContains91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,WallIntersection91;
type
 TWallWorldSize91=class(TObject)Reserved:Integer;Width,Height:Integer;end;
 TWallWorld91=class(TObject)Gap004:array[0..87]of Byte;Size:TWallWorldSize91;end;
 TWallContains91=class(TObject)
  World:TWallWorld91;
  function SegmentIntersect(First,Last:TVector3;var Hit:TVector3):Boolean;
  function Contains(Point:TVector3):Boolean;
 end;
implementation
function TWallContains91.SegmentIntersect(First,Last:TVector3;var Hit:TVector3):Boolean;begin raise Exception.Create('Installed wall intersection boundary');end;
function TWallContains91.Contains(Point:TVector3):Boolean;
var Width,Height,I,J:Integer;Target,Hit:TVector3;
begin
 Result:=True;Width:=World.Size.Width;Height:=World.Size.Height;
 for I:=0 to 2 do
  for J:=0 to 2 do
   if(I<>1)or(J<>1)then begin
    Target:=WallPoint91(-Width div 2+I*Width div 2,0,-Height div 2+J*Height div 2);
    if not SegmentIntersect(Point,Target,Hit)then begin Result:=False;Exit;end;
   end;
end;
end.
