unit FowSpread98;
interface
uses FowGrid98,FowPropagation98;
type TFowSpread98=class(TFowGrid98)
procedure SpreadVertical(X,Y:Integer);
end;
function MinNative(A,B:Integer):Integer;
implementation
function MinNative(A,B:Integer):Integer;begin Result:=0;end;
procedure TFowSpread98.SpreadVertical(X,Y:Integer);
var I,J,K:Integer;Center,Source,Dest:TLosCell98;
begin Center:=Cells^[Width*Y+X];
for I:=Y to MinNative(Height-2,Center.Strength+Y)do begin
J:=Width*I+X;K:=Width*(I+1)+X;
Source:=Cells^[J];Dest:=Cells^[K];
if Source.Strength<=Dest.Strength then Break;
Dest.SourceIndex:=Source.SourceIndex;
Dest.Strength:=MaxNative(0,Cells^[Dest.SourceIndex].Strength-RoundNative(Sqrt(Sqr(Dest.SourceIndex mod Width-K mod Width)+Sqr(Dest.SourceIndex div Width-K div Width))));
end;
for I:=Y downto MaxNative(1,Y-Center.Strength)do begin
J:=Width*I+X;K:=Width*(I-1)+X;
Source:=Cells^[J];Dest:=Cells^[K];
if Source.Strength<=Dest.Strength then Break;
Dest.SourceIndex:=Source.SourceIndex;
Dest.Strength:=MaxNative(0,Cells^[Dest.SourceIndex].Strength-RoundNative(Sqrt(Sqr(Dest.SourceIndex mod Width-K mod Width)+Sqr(Dest.SourceIndex div Width-K div Width))));
end;
end;
end.
