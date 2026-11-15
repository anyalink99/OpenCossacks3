unit FowQueries98;
interface
uses FowWorld98,FowGrid98;
type TScriptEntry98=class Name:AnsiString;end;
TScriptRoot98=class function FindNative(const Name:AnsiString):TScriptEntry98;end;
TFowQueries98=class(TFowGrid98)
function CellAt(X,Z:Single):TLosCell98;
procedure SetScriptName(const Value:AnsiString);
end;
function ScriptRootNative:TScriptRoot98;
function TruncNative(Value:Single):Integer;
implementation
function ScriptRootNative:TScriptRoot98;begin Result:=nil;end;
function TruncNative(Value:Single):Integer;begin Result:=0;end;
function TScriptRoot98.FindNative(const Name:AnsiString):TScriptEntry98;begin Result:=nil;end;
procedure TFowQueries98.SetScriptName(const Value:AnsiString);
begin if Value<>'' then Script:=ScriptRootNative.FindNative(Value)else Script:=nil;end;
function TFowQueries98.CellAt(X,Z:Single):TLosCell98;
var HalfWidth,HalfHeight,I,J:Integer;CellWidth,CellHeight:Single;
begin
HalfWidth:=World.WidthNative div 2;HalfHeight:=World.HeightNative div 2;
CellWidth:=World.WidthNative/Width;CellHeight:=World.HeightNative/Height;
I:=TruncNative((HalfWidth+X)/CellWidth);
J:=TruncNative((HalfHeight+Z)/CellHeight);
if(I>=0)and(I<Width)and(J>=0)and(J<Height)then Result:=Cells^[I+Width*J]else Result:=nil;
end;
end.
