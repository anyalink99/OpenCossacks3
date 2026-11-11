unit AnimationCatalog88;
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes,SysUtils,MaterialDefinitions88;
type
 TCycleView=class;TCyclesView=class;TCycleCatalogView=class;
 TNativeObjectListView=class(TObject)
  function Item(Index:Integer):TCycleView;
 end;
 TCycleView=class(TObject)
  Owner:TCyclesView;Name:AnsiString;Weight:Integer;CachedIndex:Integer;
  Kind:Byte;Reserved015:array[0..2]of Byte;Duration:Single;FirstFrame:Integer;
  ClipName,AnimationName:AnsiString;ResolvedAnimation:Pointer;SoundName:AnsiString;
  CachedSound:Integer;Loop:Boolean;Reserved035:array[0..2]of Byte;
  procedure SetWeight(Value:Integer);procedure SetName(const Value:AnsiString);
  procedure SetKind(Value:Byte);procedure SetAnimationName(const Value:AnsiString);
  function ResolveResource:Pointer;
 end;
 TCyclesView=class(TCycleView)
  SourceName,DestinationName:AnsiString;CachedWeight,LibraryIndex:Integer;
  Catalog:TCycleCatalogView;Items:TNativeObjectListView;Flags:Byte;IsAlias:Boolean;
  procedure ReadNode(Node:TDefinitionNode);
  function Count:Integer;function Item(Index:Integer):TCycleView;
  function TotalWeight:Integer;
  function PickWeighted(var RepeatCount:Integer):Integer;
 end;
 TCycleMatrix=array of array of TCyclesView;
 TCycleCatalogView=class(TObject)
  Matrix:TCycleMatrix;Names:TStrings;NamesDirty:Boolean;
  Reserved00D:array[0..2]of Byte;FileName:AnsiString;
  function Count:Integer;function Item(Index:Integer):TCyclesView;
  function Transition(Source,Destination:Integer):TCyclesView;
  function Find(const Name:AnsiString):TCyclesView;
  function FindIndex(const Name:AnsiString):Integer;
  procedure RebuildNames;
  procedure Clear;
  function Add:TCyclesView;
  function GetOrCreate(const Source,Destination:AnsiString):TCyclesView;
  procedure ReadNode(Node:TDefinitionNode);
 end;
 TActorMotionView=class(TObject)
  Reserved004:array[0..$33]of Byte;FirstFrame:Integer;
  Reserved03C:array[0..15]of Byte;StartEvent,FinishEvent:AnsiString;
  procedure SetDuration(const Value:Single);
  procedure SetResource(Value:Pointer);
  procedure SetNotify(Value:Boolean);
  procedure SetModeIndex(Value:Integer);
 end;
 TSoundNameTableView=class(TObject)
  function Find(const Name:AnsiString):Integer;
  function GetName(Index:Integer):AnsiString;
 end;
 TSoundNameOwnerView=class(TObject)
  Reserved004:array[0..11]of Byte;Names:TSoundNameTableView;
 end;
 TActorAudioView=class(TObject)
  Reserved004:array[0..35]of Byte;NameOwner:TSoundNameOwnerView;
 end;
 TGameActorView=class(TObject)
  Reserved004:array[0..$9F]of Byte;AnimationState:Pointer;
  Reserved0A8:array[0..31]of Byte;Audio:TActorAudioView;Motion:TActorMotionView;
  Reserved0D0:array[0..71]of Byte;OnFrame:TNotifyEvent;
  procedure SetAnimation(Index:Integer;Looped,Notify:Boolean);
  procedure SetSoundIndex(Index:Integer);
 end;
 TAnimationControllerView=class(TObject)
  Flags:Byte;Reserved005:array[0..2]of Byte;Actor:TGameActorView;
  Catalog:TCycleCatalogView;Current:TCyclesView;CurrentItem,CurrentRepeat:Integer;
  Mode:Byte;Reserved01D:array[0..2]of Byte;AmbientSound,StartSound:AnsiString;
  TransitionCycle:TCyclesView;TransitionItem,TransitionRepeat:Integer;StopSound:AnsiString;
  OnFrame:TNotifyEvent;CachedAnimation,AmbientIndex,StartIndex,StopIndex:Integer;
  procedure SaveToStream(Stream:TStream);
  procedure SetAmbientSound(const Value:AnsiString);procedure SetStartSound(const Value:AnsiString);
  procedure SetStopSound(const Value:AnsiString);
  function CurrentName:AnsiString;function TransitionName:AnsiString;
  function ActiveCycle:TCyclesView;function ActiveItem:Integer;function ActiveRepeat:Integer;
  procedure ApplyCycle(Item:TCycleView);
  procedure SeekTransition(Index:Integer);procedure SeekCurrent(Index:Integer);
  procedure FinishCurrent;procedure FinishTransition;
  procedure PlayNative(Index:Integer;Looped,Notify:Boolean);
  function ResolveAlias(Cycle:TCyclesView):TCyclesView;
  function CurrentAnimation:Integer;function TransitionAnimation:Integer;
  procedure RequestPools;
  procedure QueueCycle(Cycle:TCyclesView;RepeatPolicy,NotifyPolicy:Byte);
  procedure SetCycle(Cycle:TCyclesView;RepeatPolicy,LoopPolicy,TransitionPolicy,NotifyPolicy:Byte);
  procedure SetCycleDirect(Cycle:TCyclesView;RepeatPolicy,LoopPolicy:Byte);
  procedure CopyFrom(Source:TAnimationControllerView);
  procedure QueueByName(const Name:AnsiString;RepeatPolicy,NotifyPolicy:Byte);
  procedure SetByName(const Name:AnsiString;RepeatPolicy,LoopPolicy,TransitionPolicy,NotifyPolicy:Byte);
  procedure SetDirectByName(const Name:AnsiString;RepeatPolicy,LoopPolicy:Byte);
 end;
var AnimationSeed:Integer;
function NextFraction:Single;function NextHalfFraction:Single;
function RandomLimit(Limit:Integer):Integer;procedure SetAnimationSeed(Value:Integer);
implementation
function TCycleView.ResolveResource:Pointer;begin raise Exception.Create('Retained native cycle resource lookup');end;
procedure TActorMotionView.SetDuration(const Value:Single);begin raise Exception.Create('Retained native motion duration setter');end;
procedure TActorMotionView.SetResource(Value:Pointer);begin raise Exception.Create('Retained native motion resource setter');end;
procedure TActorMotionView.SetNotify(Value:Boolean);begin raise Exception.Create('Retained native motion notify setter');end;
procedure TActorMotionView.SetModeIndex(Value:Integer);begin raise Exception.Create('Retained native motion mode setter');end;
function TSoundNameTableView.Find(const Name:AnsiString):Integer;begin raise Exception.Create('Retained native sound lookup');end;
function TSoundNameTableView.GetName(Index:Integer):AnsiString;begin raise Exception.Create('Retained native sound-name reader');end;
procedure TGameActorView.SetSoundIndex(Index:Integer);begin raise Exception.Create('Retained native actor sound setter');end;
// These retained ABI boundaries are linked by explicit names, never installed.
function TNativeObjectListView.Item(Index:Integer):TCycleView;begin raise Exception.Create('Retained native object-list boundary');end;
function TCyclesView.Count:Integer;begin raise Exception.Create('Retained native cycle-count boundary');end;
procedure TGameActorView.SetAnimation(Index:Integer;Looped,Notify:Boolean);begin raise Exception.Create('Retained native actor boundary');end;
procedure TAnimationControllerView.ApplyCycle(Item:TCycleView);
var Names:TSoundNameTableView;Name:AnsiString;
begin
 if Item.Kind=2 then with Actor.Motion do begin
  StartEvent:='';FinishEvent:='';SetDuration(Item.Duration);FirstFrame:=Item.FirstFrame;
  FinishEvent:=Item.ClipName;SetResource(Item.ResolveResource);SetNotify(True);
 end
 else if Item.Kind=1 then with Actor.Motion do begin
  StartEvent:='';FinishEvent:='';SetDuration(Item.Duration);FirstFrame:=Item.FirstFrame;
  SetNotify(Item.Loop);FinishEvent:=Item.ClipName;SetModeIndex(0);
 end
 else if Item.Kind=3 then begin
  Names:=Actor.Audio.NameOwner.Names;
  if Item.CachedSound<0 then Item.CachedSound:=Names.Find(Item.SoundName)
  else begin
   Name:=Names.GetName(Item.CachedSound);
   if not SameText(Item.SoundName,Name)then Item.CachedSound:=Names.Find(Item.SoundName);
  end;
  Actor.SetSoundIndex(Item.CachedSound);
 end;
end;
function TAnimationControllerView.CurrentAnimation:Integer;begin raise Exception.Create('Retained native animation lookup boundary');end;
function TAnimationControllerView.TransitionAnimation:Integer;begin raise Exception.Create('Retained native transition lookup boundary');end;
procedure TAnimationControllerView.RequestPools;begin raise Exception.Create('Retained native resource pools boundary');end;
procedure TCycleView.SetWeight(Value:Integer);
begin Weight:=Value;if Owner<>nil then Owner.CachedWeight:=-1;end;
procedure TCycleView.SetName(const Value:AnsiString);
begin Name:=Value;CachedIndex:=-1;end;
procedure TCycleView.SetKind(Value:Byte);
begin Kind:=Value;CachedIndex:=-1;if Owner<>nil then begin Owner.CachedWeight:=-1;if Owner.IsAlias then Kind:=0;end;end;
procedure TCycleView.SetAnimationName(const Value:AnsiString);
begin AnimationName:=Value;ResolvedAnimation:=nil;end;
function TCyclesView.Item(Index:Integer):TCycleView;
begin if(Index>=0)and(Index<Count)then Result:=Items.Item(Index)else Result:=nil;end;
function TCyclesView.TotalWeight:Integer;
var I:Integer;
begin if CachedWeight<0 then begin CachedWeight:=0;for I:=Count-1 downto 0 do if Item(I).Kind=0 then Inc(CachedWeight,Item(I).Weight);end;Result:=CachedWeight;end;
function TCycleCatalogView.Count:Integer;
begin Result:=Length(Matrix);end;
function TCycleCatalogView.Item(Index:Integer):TCyclesView;
begin if(Index>=0)and(Index<Count)then Result:=Matrix[Index,Index]else Result:=nil;end;
function TCycleCatalogView.Transition(Source,Destination:Integer):TCyclesView;
begin if(Source>=0)and(Source<Count)and(Destination>=0)and(Destination<Count)then Result:=Matrix[Source,Destination]else Result:=nil;end;
function TCycleCatalogView.Find(const Name:AnsiString):TCyclesView;
var I:Integer;
begin I:=FindIndex(Name);if I<0 then Result:=nil else Result:=Item(I);end;
function TCycleCatalogView.FindIndex(const Name:AnsiString):Integer;
var I:Integer;
begin if Name=''then begin Result:=-1;Exit;end;if NamesDirty then RebuildNames;I:=Names.IndexOf(Name);if I<0 then Result:=-1 else Result:=Integer(Names.Objects[I]);end;
procedure TCycleCatalogView.RebuildNames;
var I:Integer;
begin Names.BeginUpdate;Names.Clear;for I:=Count-1 downto 0 do Names.AddObject(Item(I).SourceName,TObject(I));Names.EndUpdate;NamesDirty:=False;end;
procedure TAnimationControllerView.SetAmbientSound(const Value:AnsiString);
begin if not SameText(Value,AmbientSound)then begin AmbientSound:=Value;AmbientIndex:=-1;end;end;
procedure TAnimationControllerView.SetStartSound(const Value:AnsiString);
begin if not SameText(Value,StartSound)then begin StartSound:=Value;StartIndex:=-1;end;end;
procedure TAnimationControllerView.SetStopSound(const Value:AnsiString);
begin if not SameText(Value,StopSound)then begin StopSound:=Value;StopIndex:=-1;end;end;
function TAnimationControllerView.CurrentName:AnsiString;
begin if Current<>nil then Result:=Current.SourceName else Result:='';end;
function TAnimationControllerView.TransitionName:AnsiString;
begin if TransitionCycle<>nil then Result:=TransitionCycle.SourceName else Result:='';end;
function TAnimationControllerView.ActiveCycle:TCyclesView;
begin if TransitionCycle<>nil then Result:=TransitionCycle else Result:=Current;end;
function TAnimationControllerView.ActiveItem:Integer;
begin if TransitionCycle<>nil then Result:=TransitionItem else Result:=CurrentItem;end;
function TAnimationControllerView.ActiveRepeat:Integer;
begin if TransitionCycle<>nil then Result:=TransitionRepeat else Result:=CurrentRepeat;end;
procedure TAnimationControllerView.SeekTransition(Index:Integer);
var I:Integer;
begin if TransitionCycle<>nil then begin for I:=Index to TransitionCycle.Count-1 do begin if TransitionCycle.Item(I).Kind=0 then begin TransitionItem:=I;Exit;end;ApplyCycle(TransitionCycle.Item(I));end;TransitionItem:=TransitionCycle.Count;end else TransitionItem:=Index;end;
procedure TAnimationControllerView.SeekCurrent(Index:Integer);
var I:Integer;
begin if Current<>nil then begin for I:=Index to Current.Count-1 do begin if Current.Item(I).Kind=0 then begin CurrentItem:=I;Exit;end;ApplyCycle(Current.Item(I));end;CurrentItem:=Current.Count;end else CurrentItem:=Index;end;
procedure TAnimationControllerView.FinishCurrent;
var C:TCyclesView;I,J,K:Integer;Stop:Boolean;
begin C:=Current;Current:=nil;if C<>nil then begin I:=CurrentItem;CurrentItem:=0;Stop:=(C.Flags and 1)<>0;if not Stop then begin J:=C.Count-1;for K:=I to J do ApplyCycle(C.Item(K));end;end;end;
procedure TAnimationControllerView.FinishTransition;
var C:TCyclesView;I,J,K:Integer;Stop:Boolean;
begin CachedAnimation:=-1;C:=TransitionCycle;TransitionCycle:=nil;if C<>nil then begin I:=TransitionItem;TransitionItem:=0;Stop:=(C.Flags and 1)<>0;if not Stop then begin J:=C.Count-1;for K:=I to J do ApplyCycle(C.Item(K));end;end;end;
procedure TAnimationControllerView.PlayNative(Index:Integer;Looped,Notify:Boolean);
begin Actor.SetAnimation(Index,Looped,Notify);end;
procedure TAnimationControllerView.QueueCycle(Cycle:TCyclesView;RepeatPolicy,NotifyPolicy:Byte);

begin
 Cycle:=ResolveAlias(Cycle);
 if Cycle<>TransitionCycle then begin
  FinishTransition;TransitionCycle:=Cycle;
  if TransitionCycle<>nil then begin
   ApplyCycle(TransitionCycle);
   if TransitionCycle<>nil then begin
    if((RepeatPolicy=0)and((TransitionCycle.Flags and 2)<>0))or(RepeatPolicy=2)then
     SeekTransition(TransitionCycle.PickWeighted(TransitionRepeat))
    else begin TransitionRepeat:=1;SeekTransition(0);end;
    if TransitionCycle.Item(TransitionItem)<>nil then begin
     if CachedAnimation>=0 then begin Actor.SetAnimation(CachedAnimation,False,True);CachedAnimation:=-1;end
     else Actor.SetAnimation(TransitionAnimation,((NotifyPolicy=0)and((TransitionCycle.Flags and 4)<>0))or(NotifyPolicy=2),True);
     RequestPools;
    end else FinishTransition;
   end;
  end;
 end;
end;
procedure TAnimationControllerView.SetCycle(Cycle:TCyclesView;RepeatPolicy,LoopPolicy,TransitionPolicy,NotifyPolicy:Byte);
var Old:TCyclesView;
begin
 Cycle:=ResolveAlias(Cycle);
 if Cycle<>Current then begin
  Old:=Current;
  FinishTransition;FinishCurrent;Current:=Cycle;
  if Current<>nil then begin
   if(Old<>nil)and(Current.LibraryIndex<>Old.LibraryIndex)then
    TransitionCycle:=ResolveAlias(Catalog.Transition(Old.LibraryIndex,Current.LibraryIndex))
   else TransitionCycle:=nil;
   if((LoopPolicy=0)and((Current.Flags and 4)<>0))or(LoopPolicy=2)then Flags:=Flags or 2 else Flags:=Flags and $FD;
   if TransitionCycle<>nil then begin
    ApplyCycle(TransitionCycle);
    if TransitionCycle<>nil then begin
     if((TransitionPolicy=0)and((TransitionCycle.Flags and 2)<>0))or(TransitionPolicy=2)then
      SeekTransition(TransitionCycle.PickWeighted(TransitionRepeat))
     else begin TransitionRepeat:=1;SeekTransition(0);end;
     if TransitionCycle.Item(TransitionItem)<>nil then begin
      if((RepeatPolicy=0)and((Current.Flags and 2)<>0))or(RepeatPolicy=2)then
       CurrentItem:=Current.PickWeighted(CurrentRepeat)
      else begin CurrentRepeat:=1;CurrentItem:=0;end;
      if CachedAnimation>=0 then begin Actor.SetAnimation(CachedAnimation,False,True);CachedAnimation:=-1;end
      else Actor.SetAnimation(TransitionAnimation,((NotifyPolicy=0)and((TransitionCycle.Flags and 4)<>0))or(NotifyPolicy=2),True);
      RequestPools;Exit;
     end;
    end;
   end;
   if Current<>nil then begin
    ApplyCycle(Current);
    if Current<>nil then begin
     if((RepeatPolicy=0)and((Current.Flags and 2)<>0))or(RepeatPolicy=2)then
      SeekCurrent(Current.PickWeighted(CurrentRepeat))
     else begin CurrentRepeat:=1;SeekCurrent(0);end;
     if Current.Item(CurrentItem)<>nil then begin
      if CachedAnimation>=0 then begin Actor.SetAnimation(CachedAnimation,False,True);CachedAnimation:=-1;end
      else Actor.SetAnimation(CurrentAnimation,(Flags and 2)<>0,True);
      RequestPools;
     end else FinishCurrent;
    end;
   end;
  end;
 end;
end;
procedure TAnimationControllerView.SetCycleDirect(Cycle:TCyclesView;RepeatPolicy,LoopPolicy:Byte);

begin
 Cycle:=ResolveAlias(Cycle);
 if Cycle<>Current then begin
  FinishTransition;FinishCurrent;Current:=Cycle;
  if Current<>nil then begin
   if((LoopPolicy=0)and((Current.Flags and 4)<>0))or(LoopPolicy=2)then Flags:=Flags or 2 else Flags:=Flags and $FD;
   ApplyCycle(Current);
   if Current<>nil then begin
    if((RepeatPolicy=0)and((Current.Flags and 2)<>0))or(RepeatPolicy=2)then
     SeekCurrent(Current.PickWeighted(CurrentRepeat))
    else begin CurrentRepeat:=1;SeekCurrent(0);end;
    if Current.Item(CurrentItem)<>nil then begin
     if CachedAnimation>=0 then begin Actor.SetAnimation(CachedAnimation,False,True);CachedAnimation:=-1;end
     else Actor.SetAnimation(CurrentAnimation,(Flags and 2)<>0,True);
     RequestPools;
    end else FinishCurrent;
   end;
  end;
 end;
end;
function NextFraction:Single;
begin AnimationSeed:=(Int64(AnimationSeed)*9301+49297)mod 233280;Result:=AnimationSeed/233280;end;
function NextHalfFraction:Single;
begin AnimationSeed:=(Int64(AnimationSeed)*9301+49297)mod 233280;Result:=AnimationSeed/233280*0.5;end;
function RandomLimit(Limit:Integer):Integer;
begin Result:=Trunc(NextFraction*Limit);end;
procedure SetAnimationSeed(Value:Integer);
begin AnimationSeed:=Value mod 233280;end;
function TCyclesView.PickWeighted(var RepeatCount:Integer):Integer;
begin raise Exception.Create('Retained native selection boundary');end;
function TAnimationControllerView.ResolveAlias(Cycle:TCyclesView):TCyclesView;
begin raise Exception.Create('Retained native selection boundary');end;
procedure TAnimationControllerView.CopyFrom(Source:TAnimationControllerView);
begin if Source<>nil then begin
 Flags:=Source.Flags;Catalog:=Source.Catalog;Current:=Source.Current;
 CurrentItem:=Source.CurrentItem;CurrentRepeat:=Source.CurrentRepeat;Mode:=Source.Mode;
 AmbientSound:=Source.AmbientSound;StartSound:=Source.StartSound;
 TransitionCycle:=Source.TransitionCycle;TransitionItem:=Source.TransitionItem;
 TransitionRepeat:=Source.TransitionRepeat;StopSound:=Source.StopSound;
 AmbientIndex:=Source.AmbientIndex;StartIndex:=Source.StartIndex;StopIndex:=Source.StopIndex;
end;end;
procedure TAnimationControllerView.QueueByName(const Name:AnsiString;RepeatPolicy,NotifyPolicy:Byte);
begin QueueCycle(Catalog.Find(Name),RepeatPolicy,NotifyPolicy);end;
procedure TAnimationControllerView.SetByName(const Name:AnsiString;RepeatPolicy,LoopPolicy,TransitionPolicy,NotifyPolicy:Byte);
begin SetCycle(Catalog.Find(Name),RepeatPolicy,LoopPolicy,TransitionPolicy,NotifyPolicy);end;
procedure TAnimationControllerView.SetDirectByName(const Name:AnsiString;RepeatPolicy,LoopPolicy:Byte);
begin SetCycleDirect(Catalog.Find(Name),RepeatPolicy,LoopPolicy);end;
procedure TCyclesView.ReadNode(Node:TDefinitionNode);begin raise Exception.Create('Native cycle definition reader');end;
procedure TCycleCatalogView.Clear;begin raise Exception.Create('Native cycle matrix clear');end;
function TCycleCatalogView.Add:TCyclesView;begin raise Exception.Create('Native cycle matrix extension');end;
procedure WriteAnimationString(Stream:TStream;const Value:AnsiString);begin raise Exception.Create('Native stream string encoding');end;
procedure SkipAnimationBytes(Stream:TStream;Count:Integer);begin raise Exception.Create('Native stream reserved bytes');end;
function TCycleCatalogView.GetOrCreate(const Source,Destination:AnsiString):TCyclesView;begin raise Exception.Create('Native cycle matrix lookup/extension');end;
procedure TCycleCatalogView.ReadNode(Node:TDefinitionNode);
var Destination,Source:AnsiString;I:Integer;Item:TCyclesView;Child:TDefinitionNode;
begin
 if Node<>nil then begin
  Clear;for I:=0 to Node.Count-1 do begin
   Child:=Node.Item(I);Source:=Child.ReadString('From','');Destination:=Child.ReadString('Name','');
   Item:=GetOrCreate(Source,Destination);Item.ReadNode(Node.Item(I));
  end;
 end;
end;
procedure TAnimationControllerView.SaveToStream(Stream:TStream);
begin
 if Stream<>nil then begin
  if Current<>nil then WriteAnimationString(Stream,Current.SourceName)else WriteAnimationString(Stream,'');
  Stream.Write(CurrentItem,4);Stream.Write(CurrentRepeat,4);
  WriteAnimationString(Stream,CurrentName);Stream.Write(Flags,1);Stream.Write(Mode,1);
  WriteAnimationString(Stream,AmbientSound);WriteAnimationString(Stream,StartSound);
  if TransitionCycle<>nil then WriteAnimationString(Stream,TransitionCycle.SourceName)else WriteAnimationString(Stream,'');
  Stream.Write(TransitionItem,4);Stream.Write(TransitionRepeat,4);WriteAnimationString(Stream,StopSound);
  SkipAnimationBytes(Stream,8);
 end;
end;

end.
