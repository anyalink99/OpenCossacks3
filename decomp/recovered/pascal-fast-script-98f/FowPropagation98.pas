unit FowPropagation98;
interface
uses FowGrid98;
type TFowPropagation98=class(TFowGrid98)
procedure Horizontal(X,Y:Integer);
procedure Vertical(X,Y:Integer);
end;
function RoundNative(Value:Single):Integer;
function MaxNative(A,B:Integer):Integer;
implementation
function RoundNative(Value:Single):Integer;begin Result:=0;end;
function MaxNative(A,B:Integer):Integer;begin Result:=0;end;
procedure TFowPropagation98.Horizontal(X,Y:Integer);
var I,J:Integer;Source,Dest:TLosCell98;
begin if X<=Width-2 then begin
I:=Width*Y+X;J:=Width*Y+X+1;
Source:=Cells^[I];Dest:=Cells^[J];
if Source.Strength>Dest.Strength then begin
Dest.SourceIndex:=Source.SourceIndex;
Dest.Strength:=MaxNative(0,Cells^[Dest.SourceIndex].Strength-RoundNative(Sqrt(Sqr(Dest.SourceIndex mod Width-J mod Width)+Sqr(Dest.SourceIndex div Width-J div Width))));
end;
I:=Width*Y+(Width-X-1);J:=Width*Y+(Width-X-2);
Source:=Cells^[I];Dest:=Cells^[J];
if Source.Strength>Dest.Strength then begin
Dest.SourceIndex:=Source.SourceIndex;
Dest.Strength:=MaxNative(0,Cells^[Dest.SourceIndex].Strength-RoundNative(Sqrt(Sqr(Dest.SourceIndex mod Width-J mod Width)+Sqr(Dest.SourceIndex div Width-J div Width))));
end;
end;end;
procedure TFowPropagation98.Vertical(X,Y:Integer);
var I,J:Integer;Source,Dest:TLosCell98;
begin if Y<=Height-2 then begin
I:=Width*Y+X;J:=Width*(Y+1)+X;
Source:=Cells^[I];Dest:=Cells^[J];
if Source.Strength>Dest.Strength then begin
Dest.SourceIndex:=Source.SourceIndex;
Dest.Strength:=MaxNative(0,Cells^[Dest.SourceIndex].Strength-RoundNative(Sqrt(Sqr(Dest.SourceIndex mod Width-J mod Width)+Sqr(Dest.SourceIndex div Width-J div Width))));
end;
I:=Width*(Height-Y-1)+X;J:=Width*(Height-Y-2)+X;
Source:=Cells^[I];Dest:=Cells^[J];
if Source.Strength>Dest.Strength then begin
Dest.SourceIndex:=Source.SourceIndex;
Dest.Strength:=MaxNative(0,Cells^[Dest.SourceIndex].Strength-RoundNative(Sqrt(Sqr(Dest.SourceIndex mod Width-J mod Width)+Sqr(Dest.SourceIndex div Width-J div Width))));
end;
end;end;
end.
