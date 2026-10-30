program StateChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,C3SeasonState,C3ScriptGlobals,C3MapState;
var Checks,NativeCalls,CountCalls:Integer;Events:AnsiString;
 ExpectedStream:TStream;ExpectedEntry:Pointer;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('Fixture '+IntToStr(Checks));end;
procedure SeasonCall(const Operation:AnsiString;Value:TObject);
begin Inc(NativeCalls);Events:=Events+Operation+';';end;
function IndexCount(Items:TIndexList):Integer;
begin Inc(CountCalls);Result:=5;end;
procedure ScriptCall(Entry:Pointer;const Arguments:array of TScriptArgument);
begin
 Inc(NativeCalls);Check(Entry=ExpectedEntry);Check(Length(Arguments)=1);
 Check(Arguments[0]=ExpectedStream);
end;
var S,T:TSeasonSet;Owner:TSeasonOwner;Cache,Objects:TSeasonCache;
 A,B:TSeasonVector;M:TMemoryStream;I,J,K,V:Integer;Buffer:array[0..519]of Byte;
 Index:TSelectedIndex;Items:TIndexList;Context:C3ScriptGlobals.TScriptContext;
 Entry:TScriptEntry;Name:AnsiString;
begin
 try
  SeasonBoundary:=SeasonCall;IndexCountFixture:=IndexCount;ScriptCallFixture:=ScriptCall;
  for I:=0 to 3 do begin A[I]:=I+0.25;B[I]:=-I-0.5;end;
  DefaultVectorA:=@A;DefaultVectorB:=@B;
  Events:='';S:=TSeasonSet.Create;
  Check(S.InstanceSize=136);Check(S.Name='');Check(S.Active=0);Check(S.Owner=nil);
  Check(Events='refresh;');Check(not S.Flag85);
  for I:=0 to 3 do begin Check(S.Vector24[I]=A[I]);Check(S.Vector34[I]=B[I]);end;
  Owner:=TSeasonOwner.Create;Cache:=TSeasonCache.Create;Objects:=TSeasonCache.Create;
  Owner.Cache:=Cache;Owner.Objects:=Objects;S.BindOwner(Owner);
  for I:=0 to 3 do S.Seasons[I]:=Pointer(I+1);
  for I:=0 to 3 do begin
   Events:='';J:=S.Active;S.SetActive(I);Check(S.Active=I);
   if J=I then Check(Events='')else Check(Events='invalidate;clear;');
   Check(S.Selected=Pointer(I+1));
  end;
  T:=TSeasonSet.NewInstance as TSeasonSet;T.BindOwner(Owner);
  M:=TMemoryStream.Create;
  for I:=0 to 4 do begin
   case I of 0:Name:='';1:Name:='map';2:Name:=StringOfChar('x',254);3:Name:=StringOfChar('y',255);else Name:=StringOfChar('z',300);end;
   S.Name:=Name;S.SetActive(I mod 4);M.Clear;S.WriteToStream(M);
   Check(M.Size=257);M.Position:=0;M.ReadBuffer(Buffer,257);
   J:=Length(Name);if J>255 then J:=255;Check(Buffer[0]=J);
   for K:=1 to J do Check(Buffer[K]=Ord(Name[K]));Check(Buffer[256]=S.Active);
   M.Position:=0;Events:='';T.ReadFromStream(M);Check(Length(T.Name)=J);Check(Copy(Name,1,J)=T.Name);Check(T.Active=S.Active);Check(M.Position=257);
   Check(Copy(Events,1,6)='reset;');
  end;
  Events:='';T.ReadFromStream(nil);S.WriteToStream(nil);Check(Events='');
  T.Owner:=nil;M.Position:=0;T.ReadFromStream(M);Check(M.Position=0);
  Index:=TSelectedIndex.Create;Items:=TIndexList.Create;Index.Items:=Items;
  for I:=-3 to 8 do begin
   CountCalls:=0;Index.SetIndex(I);
   if(I>=0)and(I<5)then Check(Index.Selected=I)else Check(Index.Selected=-1);
   if I<0 then Check(CountCalls=0)else Check(CountCalls=1);
  end;
  for I:=-5 to 259 do begin
   M.Clear;WriteZeros(M,I);
   if I>0 then Check(M.Size=I)else Check(M.Size=0);
   M.Position:=0;FillChar(Buffer,SizeOf(Buffer),$FF);M.Read(Buffer,M.Size);
   for J:=0 to M.Size-1 do Check(Buffer[J]=0);
  end;
  for I:=-10 to 10 do begin
   M.Clear;WriteInteger(M,I);Check(M.Size=4);M.Position:=0;M.ReadBuffer(V,4);Check(V=I);
  end;
  WriteInteger(nil,123);
  Context:=C3ScriptGlobals.TScriptContext.Create;Entry:=TScriptEntry.Create;
  Context.BeforeSaveGlobals:=Entry;Context.AfterSaveGlobals:=Entry;Context.SaveScriptEntry:=Entry;
  Context.BeforeLoadGlobals:=Entry;Context.AfterLoadGlobals:=Entry;Context.LoadScriptEntry:=Entry;
  ExpectedStream:=M;ExpectedEntry:=Pointer($12345678);Entry.Entry:=ExpectedEntry;
  I:=NativeCalls;Context.BeforeSave(M);Context.AfterSave(M);Context.SaveScripts(M);
  Context.BeforeLoad(M);Context.AfterLoad(M);Context.LoadScripts(M);Check(NativeCalls=I+6);
  Entry.Entry:=nil;I:=NativeCalls;Context.BeforeSave(M);Context.LoadScripts(M);Check(NativeCalls=I);
  Context.BeforeSaveGlobals:=nil;Context.BeforeSave(M);Check(NativeCalls=I);
  Context.Free;Entry.Free;Index.Free;Items.Free;M.Free;S.Free;T.Free;Owner.Free;Cache.Free;Objects.Free;
  Writeln('checks ',Checks,' native_callbacks ',NativeCalls);
 except on E:Exception do begin Writeln(E.ClassName,': ',E.Message);Halt(1);end;end;
end.
