unit ProgressPartition91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TProgressSection91=class;TProgressPartition91=class;TProgressActor91=class;
 TProgressProperty91=class(TObject)Gap004:array[0..35]of Byte;Settings:Pointer;end;
 TProgressSettings91=class(TObject)
  Gap004:array[0..3]of Byte;Enabled:Boolean;Gap009:array[0..2]of Byte;Dynamic:Boolean;
  Gap00D:array[0..18]of Byte;Mode:Byte;Gap021:array[0..2]of Byte;Interval:Integer;
 end;
 TProgressActor91=class(TObject)
  Gap004:array[0..195]of Byte;Properties:TProgressProperty91;
  Gap0CC:array[0..211]of Byte;Section:TProgressSection91;
  procedure Progress(const Times:TProgressTimes);
 end;
 PProgressItems91=^TProgressItems91;TProgressItems91=array[0..$FFFFFF]of Pointer;
 TProgressList91=class(TObject)
  Reserved004:Integer;Items:PProgressItems91;Count:Integer;
  procedure Add(Value:TObject);procedure Delete(Index:Integer);procedure Remove(Value:TObject);
 end;
 TProgressRate91=class(TObject)function Rate:Single;end;
 TProgressSection91=class(TObject)
  Interval:Integer;Accumulator:Single;WorkCount:Integer;Actors:TProgressList91;Parent:TProgressPartition91;
  Times:TProgressTimes;NativeTail:Pointer;
  function Owner:TProgressRate91;function Immediate:Boolean;procedure Rebuild;
  function Count:Integer;
  function Item(Index:Integer):TProgressActor91;
  procedure Update(const Value:TProgressTimes);
  procedure AddActor(Actor:TProgressActor91);
  procedure RemoveIndex(Index:Integer);procedure RemoveActor(Actor:TProgressActor91);procedure Clear;
 end;
 TProgressPartition91=class(TObject)
  NativeOwner:TObject;Reassigning,RefreshEnabled:Boolean;Gap00A:array[0..1]of Byte;
  RefreshInterval:Integer;Accumulator:Single;Actors,Sections:TProgressList91;NativeTail:TObject;Step:Integer;
  function Owner:TProgressRate91;
  function Count:Integer;
  function Item(Index:Integer):TProgressSection91;
  procedure Update(const Value:TProgressTimes);
  procedure PruneEmpty;
  procedure RemoveSection(Index:Integer);
  function Find(Interval:Integer):TProgressSection91;
  function IndexOf(Interval:Integer):Integer;
  function GetOrCreate(Interval:Integer):TProgressSection91;
  function AddSection(Interval:Integer):TProgressSection91;
  procedure AppendSection(Interval:Integer);
  function ActorInterval(Actor:TProgressActor91):Integer;
 end;
function ProgressNativeOwner91(Owner:TObject):TProgressRate91;
function ProgressMaxInt91(A,B:Integer):Integer;
function ProgressFraction91(Value:Single):Single;
function ProgressTrunc91(Value:Single):Integer;
implementation
procedure TProgressActor91.Progress(const Times:TProgressTimes);begin raise Exception.Create('Native object progress boundary');end;
procedure TProgressList91.Add(Value:TObject);begin raise Exception.Create('Native list add');end;
procedure TProgressList91.Delete(Index:Integer);begin raise Exception.Create('Native list delete');end;
procedure TProgressList91.Remove(Value:TObject);begin raise Exception.Create('Native list remove');end;
function TProgressRate91.Rate:Single;begin raise Exception.Create('Native timing rate');end;
function TProgressSection91.Immediate:Boolean;begin raise Exception.Create('Native immediate mode');end;
procedure TProgressSection91.Rebuild;begin raise Exception.Create('Native section rebuild');end;
function TProgressSection91.Count:Integer;begin raise Exception.Create('Native section count');end;
function TProgressPartition91.Count:Integer;begin raise Exception.Create('Native partition count');end;
procedure TProgressPartition91.RemoveSection(Index:Integer);begin raise Exception.Create('Native section disposal');end;
function TProgressPartition91.AddSection(Interval:Integer):TProgressSection91;begin raise Exception.Create('Native section creation');end;
procedure TProgressPartition91.AppendSection(Interval:Integer);begin raise Exception.Create('Native section append');end;
function ProgressNativeOwner91(Owner:TObject):TProgressRate91;begin raise Exception.Create('Native timing owner lookup');end;
function ProgressMaxInt91(A,B:Integer):Integer;begin raise Exception.Create('Native integer max');end;
function ProgressFraction91(Value:Single):Single;begin raise Exception.Create('Native Single fraction');end;
function ProgressTrunc91(Value:Single):Integer;begin raise Exception.Create('Native Single truncation');end;
function TProgressSection91.Owner:TProgressRate91;begin Result:=Parent.Owner;end;
function TProgressPartition91.Owner:TProgressRate91;begin Result:=ProgressNativeOwner91(NativeOwner);end;
function TProgressSection91.Item(Index:Integer):TProgressActor91;
begin if(Index>=0)and(Index<Actors.Count)then Result:=TProgressActor91(Actors.Items^[Index])else Result:=nil;end;
procedure TProgressSection91.AddActor(Actor:TProgressActor91);
begin if Actor.Section<>nil then Actor.Section.RemoveActor(Actor);Actors.Add(Actor);Actor.Section:=Self;end;
procedure TProgressSection91.RemoveIndex(Index:Integer);
begin TProgressActor91(Actors.Items^[Index]).Section:=nil;Actors.Delete(Index);end;
procedure TProgressSection91.RemoveActor(Actor:TProgressActor91);
begin Actors.Remove(Actor);Actor.Section:=nil;end;
procedure TProgressSection91.Clear;
var I:Integer;begin for I:=Count-1 downto 0 do RemoveIndex(I);end;
function TProgressPartition91.Item(Index:Integer):TProgressSection91;
begin if(Index>=0)and(Index<Count)then Result:=TProgressSection91(Sections.Items^[Index])else Result:=nil;end;
procedure TProgressPartition91.PruneEmpty;
var I:Integer;begin for I:=Sections.Count-1 downto 0 do if Item(I).Count=0 then RemoveSection(I);end;
function TProgressPartition91.Find(Interval:Integer):TProgressSection91;
var I:Integer;begin Result:=nil;for I:=0 to Count-1 do if Item(I).Interval=Interval then begin Result:=Item(I);Break;end;end;
function TProgressPartition91.IndexOf(Interval:Integer):Integer;
var I:Integer;begin Result:=-1;for I:=0 to Count-1 do if Item(I).Interval=Interval then begin Result:=I;Break;end;end;
function TProgressPartition91.GetOrCreate(Interval:Integer):TProgressSection91;
begin Result:=Find(Interval);if Result=nil then Result:=AddSection(Interval);end;
function TProgressPartition91.ActorInterval(Actor:TProgressActor91):Integer;
var Settings:TProgressSettings91;
begin Settings:=TProgressSettings91(Actor.Properties.Settings);
 if Settings.Enabled and((Settings.Mode=1)or((Settings.Mode=2)and Settings.Dynamic))then Result:=Settings.Interval else Result:=0;
end;
procedure TProgressSection91.Update(const Value:TProgressTimes);
var Start,NewInterval:Integer;Fraction:Single;I:Integer;Actor:TProgressActor91;
begin
 if Interval>0 then begin
  Accumulator:=Accumulator+(Value.DeltaTime*1000)*Owner.Rate/Interval;
  Times.NewTime:=Value.NewTime;Times.DeltaTime:=Times.DeltaTime+Value.DeltaTime;
  if(Accumulator>1)or(WorkCount>0)then begin
   if(WorkCount=0)or(WorkCount>Actors.Count)then WorkCount:=Actors.Count;
   Start:=ProgressMaxInt91(0,WorkCount-Parent.Step);
   if Immediate then begin Start:=0;WorkCount:=Actors.Count;end;
   Fraction:=ProgressFraction91(Accumulator);ProgressTrunc91(Accumulator);
   if Parent.Reassigning then begin
    for I:=WorkCount-1 downto Start do begin
     Actor:=TProgressActor91(Actors.Items^[I]);NewInterval:=Parent.ActorInterval(Actor);
     if NewInterval<>Interval then begin RemoveIndex(I);Parent.GetOrCreate(NewInterval).AddActor(Actor);end;
     Actor.Progress(Times);
    end;
    if Start=0 then Parent.Reassigning:=False;
   end else for I:=WorkCount-1 downto Start do TProgressActor91(Actors.Items^[I]).Progress(Times);
   if Accumulator>1 then Accumulator:=Fraction;
   WorkCount:=Start;
   if WorkCount=0 then begin Times.DeltaTime:=0;if Actors.Count>0 then Rebuild;end;
  end;
 end;
end;
procedure TProgressPartition91.Update(const Value:TProgressTimes);
var I:Integer;
begin
 if RefreshEnabled then begin
  if RefreshInterval<=0 then Exit;
  Accumulator:=Accumulator+(Value.DeltaTime*1000)*Owner.Rate/RefreshInterval;
  if Accumulator>1 then begin PruneEmpty;Accumulator:=0;end;
 end;
 for I:=Count-1 downto 0 do Item(I).Update(Value);
end;
end.
