unit C3MachineState;
interface
uses Classes,SysUtils,C3MapState,C3StateWire;
type
 TMachine=class;TState=class;
 TValue=record Name,Value:AnsiString;Kind:Byte;end;
 TValues=class
  Items:array of TValue;
  Parser:TObject;
  procedure Clear;function Count:Integer;
  function Serialize(Index:Integer):AnsiString;
  procedure Parse(const Text:AnsiString);
  procedure Add(const Name,Value:AnsiString);
  procedure ClearParser;
  procedure Save(Stream:TStream;Owner:TMachine);
  procedure Load(Stream:TStream;Owner:TMachine);
 end;
 TGlobals=class
  constructor Create(Owner:TMachine);
  function Count:Integer;procedure Save(Stream:TStream);procedure Load(Stream:TStream);
 end;
 TStringsView=class
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;function GetText:AnsiString;virtual;abstract;
  procedure V20;virtual;abstract;procedure V24;virtual;abstract;
  procedure V28;virtual;abstract;procedure SetText(const Value:AnsiString);virtual;abstract;
 end;
 TState=class
  Owner:TMachine;Name,Description:AnsiString;
  Flag10,Flag11,Flags12,Flag13:Byte;Code:AnsiString;
  Dirty:Boolean;Gap019:array[0..2]of Byte;Index:Integer;Lines:TStringsView;
  function GetOwner:TMachine;procedure SetOwner(Value:TMachine);
  function HasCode:Boolean;
  constructor Create;
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;procedure Reset;virtual;abstract;
  procedure V20;virtual;abstract;procedure Compile;virtual;abstract;
  procedure Synchronize;virtual;abstract;
 end;
 TStateList=class
  Gap004:array[0..7]of Byte;Count:Integer;
  procedure Add(Value:TState);procedure Remove(Value:TState);function Item(Index:Integer):TState;
 end;
 TMachine=class
  LibraryOwner:Pointer;Current:TState;CurrentIndex:Integer;Owner:TObject;
  States:TStateList;Values:TValues;Globals:TGlobals;
  function Count:Integer;function StateAt(Index:Integer):TState;
  function Find(const Name:AnsiString):TState;
  procedure Select(Value:TState);
  procedure Remove(Value:TState);
  procedure Clear;procedure PrepareLoad;procedure ResetStates;procedure DeleteStates;
  procedure SelectName(const Name:AnsiString);function CurrentName:AnsiString;
  procedure Add(Value:TState);
  function EnsureGlobals:TGlobals;procedure FreeGlobals;
  procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TStateClass=class of TState;
 TGlobalsClass=class of TGlobals;
 TParserView=class;
 TParserClass=class of TParserView;
 TParserView=class
  constructor Create(Owner:TObject);
  function Count:Integer;procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
var NativeStateClass:TStateClass;NativeGlobalsClass:TGlobalsClass;NativeParserClass:TParserClass;
function PackWords(A,B:SmallInt):Integer;function UnpackWord(Value:Integer;Index:Integer):SmallInt;
function PackFlags(A,B:Byte):Integer;function UnpackFlag(Value:SmallInt;Index:Integer):Byte;
function ReadValueText(Stream:TStream):AnsiString;
implementation
procedure Boundary;begin raise Exception.Create('Retained native state boundary');end;
function PackWords(A,B:SmallInt):Integer;begin Boundary;Result:=0;end;
function UnpackWord(Value:Integer;Index:Integer):SmallInt;begin Boundary;Result:=0;end;
function PackFlags(A,B:Byte):Integer;begin Boundary;Result:=0;end;
function UnpackFlag(Value:SmallInt;Index:Integer):Byte;begin Boundary;Result:=0;end;
function ReadValueText(Stream:TStream):AnsiString;begin Boundary;Result:='';end;
constructor TGlobals.Create(Owner:TMachine);begin Boundary;end;
function TGlobals.Count:Integer;begin Boundary;Result:=0;end;
procedure TGlobals.Load(Stream:TStream);begin Boundary;end;
procedure TGlobals.Save(Stream:TStream);begin Boundary;end;
constructor TState.Create;begin RequireFixture;end;
constructor TParserView.Create(Owner:TObject);begin Boundary;end;
function TParserView.Count:Integer;begin Boundary;Result:=0;end;
procedure TParserView.Load(Stream:TStream);begin Boundary;end;
procedure TParserView.Save(Stream:TStream);begin Boundary;end;
function TState.GetOwner:TMachine;begin RequireFixture;Result:=Owner;end;
procedure TState.SetOwner(Value:TMachine);begin RequireFixture;Owner:=Value;end;
function TStateList.Item(Index:Integer):TState;begin Boundary;Result:=nil;end;
procedure TStateList.Add(Value:TState);begin Boundary;end;
procedure TStateList.Remove(Value:TState);begin Boundary;end;
function TMachine.Count:Integer;begin RequireFixture;Result:=States.Count;end;
function TMachine.StateAt(Index:Integer):TState;begin if(Index>=0)and(Index<Count)then Result:=States.Item(Index)else Result:=nil;end;
function TMachine.Find(const Name:AnsiString):TState;begin Boundary;Result:=nil;end;
procedure TMachine.Select(Value:TState);begin Boundary;end;
procedure TMachine.Remove(Value:TState);begin Boundary;end;
procedure TValues.Add(const Name,Value:AnsiString);var N:Integer;begin RequireFixture;N:=Length(Items);SetLength(Items,N+1);Items[N].Name:=Name;Items[N].Value:=Value;end;
procedure TValues.ClearParser;begin Boundary;end;
function TState.HasCode:Boolean;begin Result:=(Flags12 and $10)<>0;end;
procedure TMachine.ResetStates;
var I:Integer;
begin for I:=Count-1 downto 0 do if StateAt(I).GetOwner=Self then StateAt(I).Reset;end;
procedure TMachine.DeleteStates;
var I:Integer;
begin for I:=Count-1 downto 0 do begin
 if StateAt(I).GetOwner=Self then begin StateAt(I).SetOwner(nil);StateAt(I).Free;end;
 States.Remove(StateAt(I));
end;end;
procedure TMachine.Clear;
begin ResetStates;DeleteStates;Values.Clear;Current:=nil;CurrentIndex:=-1;Owner:=nil;FreeGlobals;LibraryOwner:=nil;end;
procedure TMachine.PrepareLoad;
var I:Integer;
begin
 for I:=Count-1 downto 0 do if StateAt(I).GetOwner=Self then Remove(StateAt(I));
 ResetStates;Values.Clear;Current:=nil;CurrentIndex:=-1;Owner:=nil;
 if LibraryOwner=nil then FreeGlobals;
end;
procedure TMachine.SelectName(const Name:AnsiString);begin Select(Find(Name));end;
function TMachine.CurrentName:AnsiString;begin if Current<>nil then Result:=Current.Name else Result:='';end;
procedure TMachine.Add(Value:TState);
begin if Value.GetOwner=nil then begin Value.SetOwner(Self);Value.Index:=States.Count;end;States.Add(Value);end;
function TMachine.EnsureGlobals:TGlobals;
begin if Globals=nil then Globals:=NativeGlobalsClass.Create(Self);Result:=Globals;end;
procedure TMachine.FreeGlobals;begin if Globals<>nil then begin Globals.Free;Globals:=nil;end;end;
procedure TMachine.Save(Stream:TStream);
var I,N:Integer;S:TState;
begin
 if Stream<>nil then begin
 N:=Count;Stream.Write(N,4);
 for I:=0 to Count-1 do begin
 S:=StateAt(I);
 if S.GetOwner=Self then begin
 N:=1;Stream.Write(N,4);WriteString(Stream,S.Name);WriteString(Stream,S.Description);
 WriteString(Stream,S.Lines.GetText);Stream.Write(S.Flags12,1);
 if S.HasCode then begin WriteString(Stream,S.Code);if S.Dirty then S.Synchronize;end;
 S.Dirty:=False;
 end else begin N:=0;Stream.Write(N,4);end;
 end;
 WriteString(Stream,CurrentName);Values.Save(Stream,Self);
 end;
end;
procedure TMachine.Load(Stream:TStream);
var Name:AnsiString;K,N,I:Integer;S:TState;
begin
 if Stream<>nil then begin
 PrepareLoad;Stream.Read(N,4);
 for I:=0 to N-1 do begin
 Stream.Read(K,4);
 if K=1 then begin
 S:=NativeStateClass.Create;Add(S);
 S.Name:=ReadString(Stream);S.Description:=ReadString(Stream);S.Lines.SetText(ReadString(Stream));
 Stream.Read(S.Flags12,1);
 if S.HasCode then begin S.Code:=ReadString(Stream);S.Compile;end;
 S.Dirty:=False;
 end;
 end;
 Name:=ReadString(Stream);SelectName(Name);Values.Load(Stream,Self);
 end;
end;
procedure TValues.Clear;begin Items:=nil;end;
function TValues.Count:Integer;begin Result:=High(Items)+1;end;
function TValues.Serialize(Index:Integer):AnsiString;
begin if(Index>=0)and(Index<Count)then Result:=Items[Index].Name+'='+Items[Index].Value else Result:='';end;
procedure TValues.Parse(const Text:AnsiString);
var I:Integer;
begin I:=Pos('=',Text);if I>0 then Add(Copy(Text,1,I-1),Copy(Text,I+1,Length(Text)))else Add(Text,'');end;
procedure TValues.Save(Stream:TStream;Owner:TMachine);
begin Boundary;end;
procedure TValues.Load(Stream:TStream;Owner:TMachine);
begin Boundary;end;
end.
