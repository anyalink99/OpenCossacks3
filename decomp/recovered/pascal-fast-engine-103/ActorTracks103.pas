unit ActorTracks103;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
 TNode=class Gap004:array[0..11]of Byte;Identifier:Integer;end;
 TNodes=class Gap004:array[0..7]of Byte;Count:Integer;function GetItem(Index:Integer):TNode;end;
 TActor=class procedure NotifyNative(const Value:AnsiString);end;
 TSegment=class Gap004:array[0..7]of Byte;StartTime:Single;Gap010:array[0..23]of Byte;EndTime:Single;end;
 TSegments=class
  Gap004:array[0..19]of Byte;StartTime,EndTime:Single;
  function CountNative:Integer;function GetItem(Index:Integer):TSegment;
 end;
 TTrack=class
  Reserved004:Integer;Actor:TActor;Nodes:TNodes;Gap010:array[0..31]of Byte;Time:Single;
  Gap034:array[0..15]of Byte;CurrentIndex:Integer;Gap048:array[0..15]of Byte;IndexEvent:AnsiString;
  Reserved05C:Integer;FirstEvent:AnsiString;Gap064:array[0..135]of Byte;Segments:TSegments;
  Gap0F0:array[0..19]of Byte;Segment:TSegment;AlwaysSelect:Boolean;Gap109:array[0..2]of Byte;SegmentTime:Single;
  function NextIndex:Integer;
  function FindIndex(Identifier:Integer):Integer;
  procedure SelectSegment(Value:Single);
  procedure SetTime(Value:Single);
  function CountNative:Integer;
  function ModeNative:Byte;
  function FirstNative:Integer;
  function LastNative:Integer;
  procedure ChangedNative;
 end;
function RoundNative(Value:Single):Integer;
implementation
function TNodes.GetItem(Index:Integer):TNode;begin Result:=nil;end;
procedure TActor.NotifyNative(const Value:AnsiString);begin end;
function TSegments.CountNative:Integer;begin Result:=0;end;
function TSegments.GetItem(Index:Integer):TSegment;begin Result:=nil;end;
function TTrack.CountNative:Integer;begin Result:=0;end;
function TTrack.ModeNative:Byte;begin Result:=0;end;
function TTrack.FirstNative:Integer;begin Result:=0;end;
function TTrack.LastNative:Integer;begin Result:=0;end;
procedure TTrack.ChangedNative;begin end;
function RoundNative(Value:Single):Integer;begin Result:=0;end;
function TTrack.NextIndex:Integer;
begin
 case ModeNative of
  2,3:begin
   Result:=CurrentIndex+1;
   if Result>LastNative then begin
    Result:=Result-LastNative-1+FirstNative;
    if Result>LastNative then Result:=LastNative;
   end;
  end;
  0,1:begin Result:=CurrentIndex+1;if Result>LastNative then Result:=LastNative;end;
  4:begin
   Result:=CurrentIndex-1;
   if Result<FirstNative then begin
    Result:=LastNative-(FirstNative-Result-1);
    if Result<FirstNative then Result:=FirstNative;
   end;
  end;
 else Result:=CurrentIndex;
 end;
end;
function TTrack.FindIndex(Identifier:Integer):Integer;
var I:Integer;
begin
 for I:=0 to Nodes.Count-1 do
  if Nodes.GetItem(I).Identifier>0 then
   if Identifier=RoundNative(Nodes.GetItem(I).Identifier)then begin Result:=I;Exit;end;
 Result:=-1;
end;
procedure TTrack.SelectSegment(Value:Single);
var I:Integer;
begin
 SegmentTime:=Value;
 if AlwaysSelect or(Segment=nil)then begin
  if(Segments<>nil)and(Segments.CountNative>0)then begin
   for I:=Segments.CountNative-1 downto 0 do begin
    Segment:=Segments.GetItem(I);
    if Segment.StartTime<=SegmentTime then Exit;
   end;
   Segment:=Segments.GetItem(0);
  end else Segment:=nil;
 end;
end;
procedure TTrack.SetTime(Value:Single);
begin
 if Segments<>nil then begin
  if Value<Segments.StartTime then Value:=Segments.StartTime
  else if Value>Segments.EndTime then Value:=Segments.EndTime;
 end;
 Time:=Value;
 if Segment<>nil then
  if(Segment.StartTime<=Time)and(Segment.EndTime>Time)then SegmentTime:=Time;
end;
end.
