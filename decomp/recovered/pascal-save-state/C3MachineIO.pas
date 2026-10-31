unit C3MachineIO;
interface
uses Classes,SysUtils,C3StateWire,C3MachineTypes,C3ObjectGraph;
type
 TMachine=class;TValues=class;
 TStateBase=class constructor Create;end;
 TState=class(TStateBase)
  Owner:TMachine;Name,Description:AnsiString;Flags10,Flag11,Flags12,Flag13:Byte;Code:AnsiString;
  Dirty:Boolean;Pad019:array[0..2]of Byte;Index:Integer;Lines:TStringList;Value24:Integer;Breakpoints:TBreakpoints;Value2C:Integer;
  constructor Create;procedure Changed(Sender:TObject);
 end;
 TGlobals=class procedure Load(Stream:TStream);end;
 TParser=class constructor Create(Owner:TObject);procedure Load(Stream:TStream);end;
 TValue=record Name,Value:AnsiString;Kind:Byte;end;
 TValues=class
  Items:array of TValue;Parser:TParser;
  procedure Clear;procedure ClearParser;procedure Parse(const Text:AnsiString);procedure Load(Stream:TStream;Owner:TMachine);
 end;
 TMachine=class
  LibraryOwner:TObject;Current:TState;CurrentIndex:Integer;Owner:TObject;States:TObject;Values:TValues;Globals:TGlobals;Name:AnsiString;CachedIndex:Integer;
  function StateAt(Index:Integer):TState;function Count:Integer;function FindIndex(const Name:AnsiString):Integer;function EnsureGlobals:TGlobals;
 end;
 TNativeStringListClass=class of TStringList;TParserClass=class of TParser;
var NativeStringsClass:TNativeStringListClass;NativeParserClass:TParserClass;
function ReadValueText(Stream:TStream):AnsiString;
function MinInt64(A,B:Int64):Int64;
function UnpackWord(Value:Integer;Index:Integer):SmallInt;
function UnpackFlag(Value:SmallInt;Index:Integer):Byte;
function LogMessage(const Format:AnsiString;const Args:array of const):AnsiString;
function BreakpointsInfo:Pointer;
implementation
procedure Boundary;begin raise Exception.Create('Retained native state IO boundary');end;
constructor TStateBase.Create;begin Boundary;end;
procedure TState.Changed(Sender:TObject);begin Boundary;end;
procedure TValues.Clear;begin Boundary;end;
procedure TValues.ClearParser;begin Boundary;end;
procedure TValues.Parse(const Text:AnsiString);begin Boundary;end;
function TMachine.StateAt(Index:Integer):TState;begin Boundary;Result:=nil;end;
function TMachine.Count:Integer;begin Boundary;Result:=0;end;
function TMachine.EnsureGlobals:TGlobals;begin Boundary;Result:=nil;end;
procedure TGlobals.Load(Stream:TStream);begin Boundary;end;
constructor TParser.Create(Owner:TObject);begin Boundary;end;
procedure TParser.Load(Stream:TStream);begin Boundary;end;
function MinInt64(A,B:Int64):Int64;begin Boundary;Result:=0;end;
function UnpackWord(Value:Integer;Index:Integer):SmallInt;begin Boundary;Result:=0;end;
function UnpackFlag(Value:SmallInt;Index:Integer):Byte;begin Boundary;Result:=0;end;
function LogMessage(const Format:AnsiString;const Args:array of const):AnsiString;begin Boundary;Result:='';end;
function BreakpointsInfo:Pointer;begin Result:=TypeInfo(TBreakpoints);end;
function ReadValueText(Stream:TStream):AnsiString;
var N:Integer;
begin Result:='';if Stream<>nil then if Stream.Read(N,4)=4 then begin N:=MinInt64(N,Stream.Size-Stream.Position);SetLength(Result,N);Stream.Read(Pointer(Result)^,N);end;end;
function TMachine.FindIndex(const Name:AnsiString):Integer;
var State:TState;I:Integer;Message:AnsiString;
begin
 Result:=CachedIndex;State:=StateAt(CachedIndex);if(State<>nil)and EqualNames(State.Name,Name)then Exit;
 CachedIndex:=-1;for I:=0 to Count-1 do if EqualNames(StateAt(I).Name,Name)then begin CachedIndex:=I;Break;end;
 Result:=CachedIndex;if(Result=-1)and(Name<>'')then Message:=LogMessage('error (%s): TXStateMachine.IndexOfState(%s)',[Self.Name,Name]);
end;
constructor TState.Create;
begin inherited Create;Lines:=NativeStringsClass.Create;Lines.OnChange:=Changed;Dirty:=True;Value24:=0;Flag11:=0;Owner:=nil;Breakpoints:=nil;Value2C:=0;end;
procedure TValues.Load(Stream:TStream;Owner:TMachine);
var StreamHome:TStream absolute Stream;OwnerHome:TMachine absolute Owner;
 Text:AnsiString;I,Header:Integer;N:SmallInt;LoadParser,LoadGlobals:Byte;Flags:SmallInt;Kind:Byte;
begin
 Clear;ClearParser;Stream.Read(Header,4);N:=UnpackWord(Header,0);Flags:=UnpackWord(Header,1);
 for I:=0 to N-1 do begin Text:=ReadValueText(Stream);Parse(Text);Stream.Read(Kind,1);Items[I].Kind:=Kind;end;
 LoadParser:=UnpackFlag(Flags,0);LoadGlobals:=UnpackFlag(Flags,1);
 if LoadParser=1 then begin Parser:=NativeParserClass.Create(nil);Parser.Load(Stream);end;
 if(LoadGlobals=1)and(Owner<>nil)then Owner.EnsureGlobals.Load(Stream);
end;
end.
