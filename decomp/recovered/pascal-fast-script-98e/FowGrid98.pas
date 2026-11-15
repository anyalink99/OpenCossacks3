unit FowGrid98;
interface
type
 TLosCell98=class
  Reserved004:Integer;Time:Int64;Strength,SourceIndex,PreviousStrength,RunEnd:Integer;
  function Visibility:Single;
 end;
 TFadeCell98=class
  Reserved004:Integer;Time:Int64;Current,Previous,Target:Single;
 end;
 TLosCells98=array[0..$0FFFFFFF]of TLosCell98;PLosCells98=^TLosCells98;
 TFadeCells98=array[0..$0FFFFFFF]of TFadeCell98;PFadeCells98=^TFadeCells98;
 TReferenceList98=class
  procedure Slot0;virtual;procedure Slot1;virtual;procedure AssignNative(Value:TReferenceList98);virtual;
 end;
 TFowGrid98=class
  Count,Width,Height:Integer;Cells:PLosCells98;Phase:Integer;
  Reserved018:array[0..15]of Byte;
  Elapsed:Double;MeasureTime:Byte;Reserved031:array[0..6]of Byte;
  Setting038,Setting03C:Integer;Groups,Objects:TReferenceList98;Script:Pointer;DefaultRadius:Integer;
  Time:Int64;GroupCursor,ObjectCursor,Budget:Integer;
  procedure FreeCells;
  procedure SetCount(Value:Integer);
  procedure Assign(Value:TFowGrid98);
  procedure UpdateAll;
  function UpdateStep:Boolean;
  procedure ResizeNative(NewWidth,NewHeight:Integer);
  procedure CollectNative(Limit:Integer);
  procedure HorizontalNative(X,Y:Integer);
  procedure VerticalNative(X,Y:Integer);
 end;
 TFadeGrid98=class
  Count,Width,Height:Integer;Cells:PFadeCells98;
  procedure FreeCells;
  procedure SetCount(Value:Integer);
 end;
procedure CounterNative(var Value:Int64);
procedure FrequencyNative(var Value:Int64);
implementation
procedure CounterNative(var Value:Int64);begin end;
procedure FrequencyNative(var Value:Int64);begin end;
procedure TReferenceList98.Slot0;begin end;
procedure TReferenceList98.Slot1;begin end;
procedure TReferenceList98.AssignNative(Value:TReferenceList98);begin end;
procedure TFowGrid98.ResizeNative(NewWidth,NewHeight:Integer);begin end;
procedure TFowGrid98.CollectNative(Limit:Integer);begin end;
procedure TFowGrid98.HorizontalNative(X,Y:Integer);begin end;
procedure TFowGrid98.VerticalNative(X,Y:Integer);begin end;
function TLosCell98.Visibility:Single;
begin if PreviousStrength>0 then Result:=0 else Result:=1;end;
procedure TFowGrid98.FreeCells;
var I:Integer;
begin I:=Count-1;while I>=0 do begin Cells^[I].Free;Dec(I);end;end;
procedure TFowGrid98.SetCount(Value:Integer);
begin if Value<>Count then begin ReallocMem(Cells,Value*4);Count:=Value;end;end;
procedure TFowGrid98.Assign(Value:TFowGrid98);
var I:Integer;Cell:TLosCell98;
begin if Value<>nil then begin ResizeNative(Value.Width,Value.Height);
for I:=0 to Value.Count-1 do begin Cell:=Cells^[I];
Cell.Time:=Value.Cells^[I].Time;
Cell.Strength:=Value.Cells^[I].Strength;
Cell.SourceIndex:=Value.Cells^[I].SourceIndex;
Cell.PreviousStrength:=Value.Cells^[I].PreviousStrength;
Cell.RunEnd:=Value.Cells^[I].RunEnd;
end;
Setting038:=Value.Setting038;Setting03C:=Value.Setting03C;Script:=Value.Script;DefaultRadius:=Value.DefaultRadius;Budget:=Value.Budget;Groups.AssignNative(Value.Groups);Objects.AssignNative(Value.Objects);
end;end;
procedure TFadeGrid98.FreeCells;
var I:Integer;
begin I:=Count-1;while I>=0 do begin Cells^[I].Free;Dec(I);end;end;
procedure TFadeGrid98.SetCount(Value:Integer);
begin if Value<>Count then begin ReallocMem(Cells,Value*4);Count:=Value;end;end;
procedure TFowGrid98.UpdateAll;
var X,Y:Integer;StartTick,EndTick,Frequency:Int64;
begin
if MeasureTime<>0 then begin FrequencyNative(Frequency);CounterNative(StartTick);end;
CollectNative(MaxInt);
for Y:=0 to Height-1 do for X:=0 to Width-1 do HorizontalNative(X,Y);
for Y:=0 to Height-1 do for X:=0 to Width-1 do VerticalNative(X,Y);
if MeasureTime<>0 then begin CounterNative(EndTick);Elapsed:=(EndTick-StartTick)/Frequency;end;
end;
function TFowGrid98.UpdateStep:Boolean;
var X,Y:Integer;StartTick,EndTick,Frequency:Int64;
begin
if MeasureTime<>0 then begin FrequencyNative(Frequency);CounterNative(StartTick);end;
if Phase>2 then Phase:=0;
case Phase of
0:CollectNative(Budget);
1:for Y:=0 to Height-1 do for X:=0 to Width-1 do HorizontalNative(X,Y);
2:for Y:=0 to Height-1 do for X:=0 to Width-1 do VerticalNative(X,Y);
end;
if(Phase>0)or((GroupCursor=0)and(ObjectCursor=0))then Inc(Phase);
if MeasureTime<>0 then begin CounterNative(EndTick);Elapsed:=(EndTick-StartTick)/Frequency;end;
Result:=Phase>2;
end;
end.
