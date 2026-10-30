unit C3ScriptGlobals;
interface
uses Classes, SysUtils;
type
 TScriptArgument = Pointer;
 TScriptArguments = array of TScriptArgument;
 TScriptEntry = class
  Gap004:array[0..15]of Byte;
  Entry:Pointer;
 end;
 TScriptType = class
  function Size:Integer;virtual;abstract;
 end;
 TSerialTypes = class
  constructor Create(A,B,C:Integer;D:Boolean;E:Integer);
  function Count:Integer;
 end;
 TSerialTypesClass = class of TSerialTypes;
 TScriptLibrary = class
  procedure Load(Stream:TStream;Flag:Boolean);
  procedure Save(Stream:TStream;Flag:Boolean);
  function Count:Integer;
  function Item(Index:Integer):TScriptType;
 end;
 TVariableView = class
  Gap004:array[0..19]of Byte;
  ValueType:TScriptType;
 end;
 TScriptContext = class
  Gap004:array[0..159]of Byte;
  Variables:TStrings;
  Gap0A8:array[0..11]of Byte;
  Types:TSerialTypes;
  Cache:TObject;
  Gap0BC:array[0..23]of Byte;
  BeforeSaveGlobals,AfterSaveGlobals,SaveScriptEntry:TScriptEntry;
  BeforeLoadGlobals,AfterLoadGlobals,LoadScriptEntry:TScriptEntry;
  TypeCount,LibraryCount,VariableCount:Integer;
  function GetTypes:TSerialTypes;
  function LibraryObject:TScriptLibrary;
  procedure ClearSerials;
  procedure LoadTypes(Stream:TStream;Clear:Boolean);
  procedure SaveTypes(Stream:TStream);
  procedure LoadVariables(Stream:TStream);
  procedure SaveVariables(Stream:TStream);
  procedure SaveScripts(Stream:TStream);
  procedure LoadScripts(Stream:TStream);
  procedure BeforeSave(Stream:TStream);
  procedure AfterSave(Stream:TStream);
  procedure BeforeLoad(Stream:TStream);
  procedure AfterLoad(Stream:TStream);
  procedure LoadGlobals(Stream:TStream);
  procedure SaveGlobals(Stream:TStream);
  function CollectLibrary(Clear:Boolean):Integer;
  procedure CollectVariables(Clear:Boolean);
  function CountVariables:Integer;
  function FindVariable(const Name:AnsiString):TVariableView;
  function AddLibraryType(Value:TScriptType):Integer;
  function AddType(Value:TScriptType):Integer;
 end;
procedure CallScript(Entry:Pointer;const Arguments:array of TScriptArgument);
type TScriptCallFixture=procedure(Entry:Pointer;const Arguments:array of TScriptArgument);
var ScriptCallFixture:TScriptCallFixture;
 SerialTypesClass:TSerialTypesClass;
 SerialTypesDefault:Integer;
procedure ClearScriptCache(Cache:TObject);
implementation
procedure Boundary;begin raise Exception.Create('Retained native script boundary');end;
procedure ClearScriptCache(Cache:TObject);begin Boundary;end;
function TScriptContext.FindVariable(const Name:AnsiString):TVariableView;begin Boundary;Result:=nil;end;
procedure CallScript(Entry:Pointer;const Arguments:array of TScriptArgument);begin if Assigned(ScriptCallFixture)then ScriptCallFixture(Entry,Arguments)else Boundary;end;
constructor TSerialTypes.Create(A,B,C:Integer;D:Boolean;E:Integer);begin Boundary;end;
function TSerialTypes.Count:Integer;begin Boundary;Result:=0;end;
procedure TScriptLibrary.Load(Stream:TStream;Flag:Boolean);begin Boundary;end;
procedure TScriptLibrary.Save(Stream:TStream;Flag:Boolean);begin Boundary;end;
function TScriptLibrary.Count:Integer;begin Boundary;Result:=0;end;
function TScriptLibrary.Item(Index:Integer):TScriptType;begin Boundary;Result:=nil;end;
function TScriptContext.LibraryObject:TScriptLibrary;begin Boundary;Result:=nil;end;
procedure TScriptContext.ClearSerials;begin Boundary;end;
procedure TScriptContext.LoadTypes(Stream:TStream;Clear:Boolean);begin Boundary;end;
procedure TScriptContext.SaveTypes(Stream:TStream);begin Boundary;end;
procedure TScriptContext.LoadVariables(Stream:TStream);begin Boundary;end;
procedure TScriptContext.SaveVariables(Stream:TStream);begin Boundary;end;
function TScriptContext.AddType(Value:TScriptType):Integer;begin Boundary;Result:=0;end;
function TScriptContext.AddLibraryType(Value:TScriptType):Integer;begin Boundary;Result:=0;end;
function TScriptContext.GetTypes:TSerialTypes;
begin
 if Types=nil then Types:=SerialTypesClass.Create(0,SerialTypesDefault,0,True,0);
 Result:=Types;
end;
procedure TScriptContext.BeforeSave(Stream:TStream);
var Args:TScriptArguments;
begin
 if (BeforeSaveGlobals<>nil)and(BeforeSaveGlobals.Entry<>nil)then begin
  SetLength(Args,1);
  Args[0]:=Stream;
  CallScript(BeforeSaveGlobals.Entry,Args);
 end;
end;
procedure TScriptContext.AfterSave(Stream:TStream);
var Args:TScriptArguments;
begin
 if (AfterSaveGlobals<>nil)and(AfterSaveGlobals.Entry<>nil)then begin
  SetLength(Args,1);
  Args[0]:=Stream;
  CallScript(AfterSaveGlobals.Entry,Args);
 end;
end;
procedure TScriptContext.SaveScripts(Stream:TStream);
var Args:TScriptArguments;
begin
 if (SaveScriptEntry<>nil)and(SaveScriptEntry.Entry<>nil)then begin
  SetLength(Args,1);
  Args[0]:=Stream;
  CallScript(SaveScriptEntry.Entry,Args);
 end;
end;
procedure TScriptContext.BeforeLoad(Stream:TStream);
var Args:TScriptArguments;
begin
 if (BeforeLoadGlobals<>nil)and(BeforeLoadGlobals.Entry<>nil)then begin
  SetLength(Args,1);
  Args[0]:=Stream;
  CallScript(BeforeLoadGlobals.Entry,Args);
 end;
end;
procedure TScriptContext.AfterLoad(Stream:TStream);
var Args:TScriptArguments;
begin
 if (AfterLoadGlobals<>nil)and(AfterLoadGlobals.Entry<>nil)then begin
  SetLength(Args,1);
  Args[0]:=Stream;
  CallScript(AfterLoadGlobals.Entry,Args);
 end;
end;
procedure TScriptContext.LoadScripts(Stream:TStream);
var Args:TScriptArguments;
begin
 if Cache<>nil then ClearScriptCache(Cache);
 if (LoadScriptEntry<>nil)and(LoadScriptEntry.Entry<>nil)then begin
  SetLength(Args,1);
  Args[0]:=Stream;
  CallScript(LoadScriptEntry.Entry,Args);
 end;
end;
procedure TScriptContext.LoadGlobals(Stream:TStream);
begin
 if Types=nil then GetTypes;
 ClearSerials;
 Stream.Read(TypeCount,4);Stream.Read(LibraryCount,4);Stream.Read(VariableCount,4);
 BeforeLoad(Stream);
 if TypeCount>0 then LoadTypes(Stream,False);
 if LibraryCount>0 then LibraryObject.Load(Stream,True);
 if VariableCount>0 then LoadVariables(Stream);
 AfterLoad(Stream);
end;
procedure TScriptContext.SaveGlobals(Stream:TStream);
begin
 if Types=nil then GetTypes;
 ClearSerials;CollectVariables(False);
 LibraryCount:=CollectLibrary(False);TypeCount:=Types.Count;VariableCount:=CountVariables;
 Stream.Write(TypeCount,4);Stream.Write(LibraryCount,4);Stream.Write(VariableCount,4);
 BeforeSave(Stream);
 if TypeCount>0 then SaveTypes(Stream);
 if LibraryCount>0 then LibraryObject.Save(Stream,True);
 if VariableCount>0 then SaveVariables(Stream);
 AfterSave(Stream);
end;
function TScriptContext.CollectLibrary(Clear:Boolean):Integer;
var I:Integer;
begin
 Result:=0;
 if Clear then ClearSerials;
 if LibraryObject<>nil then
  for I:=0 to LibraryObject.Count-1 do Inc(Result,AddLibraryType(LibraryObject.Item(I)));
end;
procedure TScriptContext.CollectVariables(Clear:Boolean);
var Name:AnsiString;I:Integer;Value:TVariableView;
begin
 if Clear then ClearSerials;
 if Variables<>nil then
  for I:=0 to Variables.Count-1 do begin
   Name:=Variables[I];
   Value:=FindVariable(Name);
   if Value<>nil then AddType(Value.ValueType);
  end;
end;
function TScriptContext.CountVariables:Integer;
var I:Integer;
begin
 if Variables=nil then Result:=0
 else begin
  Result:=0;
  for I:=0 to Variables.Count-1 do
   if FindVariable(Variables[I])<>nil then Inc(Result);
 end;
end;
end.
