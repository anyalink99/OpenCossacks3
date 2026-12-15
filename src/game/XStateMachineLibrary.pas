unit XStateMachineLibrary;
interface
uses Classes, OSWPersistentClasses, OSWSerializer, XStateMachine;
type
  TXStateMachineLibrary = class(TObject) // @size $0C
  public
    function Reload(Index: Integer): TXStateMachine; overload; // @addr $56A9B4
    procedure SaveSerialsToFile(const Name: AnsiString); // @addr $56AD58
    function GetSerials(Index: Integer): TXStateMachineArgs; // @addr $56AAB8
    function IndexOf(Machine: TXStateMachine): Integer; overload; // @addr $56A984 @identity IndexOfMachine
    function AddNew: TXStateMachine; // @addr $56A8F8
    function Add: Integer; // @addr $56A8BC
    function Get(const Name: AnsiString): TXStateMachine; overload; // @addr $56A880
    procedure Clear; // @addr $56A820
    procedure Delete(const Name: AnsiString); overload; // @unbound
    procedure Delete(Index: Integer); overload; // @unbound
    destructor Destroy; override; // @addr $56A7E4
    constructor Create; virtual; // @addr $56A790 @slot $00
  public
    FMachines: TPersistentObjectList; // @offset $04
    FMachineArgs: TPersistentObjectList; // @offset $08
    function Count: Integer; // @addr $56A934
    function Get(Index: Integer): TXStateMachine; overload; // @addr $56A8A0 @identity MachineAt
    function IndexOf(const FileName: AnsiString): Integer; overload; // @addr $56A93C
    procedure ClearSerials; // @addr $56AA8C
    function CountSerials: Integer; // @unbound
    procedure LoadSerialsFromFile(const Name: AnsiString); // @unbound
    procedure LoadSerialsFromStruct(Node: TOSWParserStruct); // @addr $56AAD4
    procedure SaveSerialsToStruct(Node: TOSWParserStruct); // @addr $56AC40
    procedure LoadSerialsFromStream(Stream: TStream; Binary: Boolean); // @addr $56ABDC
    procedure SaveSerialsToStream(Stream: TStream; Binary: Boolean); // @addr $56AD00
    function GetOrAdd(const Name: AnsiString): TXStateMachine; // @addr $56A838
    function Reload(const filescript: AnsiString): TXStateMachine; overload; // @addr $56AA4C @identity ReloadScript
    procedure ReloadLibrary; // @addr $56AA68
  end;
implementation

uses SysUtils, OSWApplicationFileIO;

{ @routine $56A790 TXStateMachineLibrary_Create }
constructor TXStateMachineLibrary.Create;
begin
  inherited Create;
  FMachines := TPersistentObjectList.Create;
  FMachineArgs := TPersistentObjectList.Create;
end;
{ @end $56A790 }

{ @routine $56A7E4 TXStateMachineLibrary_Destroy }
destructor TXStateMachineLibrary.Destroy;
begin
  Clear;
  FMachines.Free;
  FMachineArgs.Free;
  inherited Destroy;
end;
{ @end $56A7E4 }

{ @routine $56A820 TXStateMachineLibrary_Clear }
procedure TXStateMachineLibrary.Clear;
begin
  FMachines.Clean;
  FMachineArgs.Clean;
end;
{ @end $56A820 }

{ @routine $56A838 TXStateMachineLibrary_GetOrAdd }
function TXStateMachineLibrary.GetOrAdd(const Name: AnsiString): TXStateMachine;
var
  Index: Integer;
begin
  Index := IndexOf(Name);
  if Index >= 0 then
    Result := TXStateMachine(FMachines.List^[Index])
  else
  begin
    Index := Add;
    TXStateMachine(FMachines.List^[Index]).LoadFromTextFile(Name);
    Result := TXStateMachine(FMachines.List^[Index]);
  end;
end;
{ @end $56A838 }

{ @routine $56A880 TXStateMachineLibrary_Get }
function TXStateMachineLibrary.Get(const Name: AnsiString): TXStateMachine;
var
  Index: Integer;
begin
  Index := IndexOf(Name);
  if Index >= 0 then Result := Get(Index)
  else Result := nil;
end;
{ @end $56A880 }

{ @routine $56A8A0 TXStateMachineLibrary_MachineAt }
function TXStateMachineLibrary.Get(Index: Integer): TXStateMachine; // @identity MachineAt
begin
  if (Index >= 0) and (Index < FMachines.Count) then
    Result := TXStateMachine(FMachines.List^[Index])
  else
    Result := nil;
end;
{ @end $56A8A0 }

{ @routine $56A8BC TXStateMachineLibrary_Add }
function TXStateMachineLibrary.Add: Integer;
begin
  Result := FMachines.Add(TXStateMachine.Create);
  FMachineArgs.Add(TXStateMachineArgs.Create(nil));
end;
{ @end $56A8BC }

{ @routine $56A8F8 TXStateMachineLibrary_AddNew }
function TXStateMachineLibrary.AddNew: TXStateMachine;
begin
  Result := TXStateMachine.Create;
  FMachines.Add(Result);
  FMachineArgs.Add(TXStateMachineArgs.Create(nil));
end;
{ @end $56A8F8 }

{ @routine $56A934 TXStateMachineLibrary_Count }
function TXStateMachineLibrary.Count: Integer;
begin
  Result := FMachines.Count;
end;
{ @end $56A934 }

procedure TXStateMachineLibrary.Delete(const Name: AnsiString);
var
  Index: Integer;
begin
  Index := IndexOf(Name);
  if Index >= 0 then Delete(Index);
end;

procedure TXStateMachineLibrary.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < FMachines.Count) then
  begin
    FMachines.DeleteAndFree(Index);
    FMachineArgs.DeleteAndFree(Index);
  end;
end;

{ @routine $56A93C TXStateMachineLibrary_IndexOf }
function TXStateMachineLibrary.IndexOf(const FileName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FMachines.Count - 1 do
    if SameText(TXStateMachine(FMachines.List^[I]).FFileScript, FileName) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $56A93C }

{ @routine $56A984 TXStateMachineLibrary_IndexOfMachine }
function TXStateMachineLibrary.IndexOf(Machine: TXStateMachine): Integer; // @identity IndexOfMachine
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FMachines.Count - 1 do
    if FMachines.List^[I] = Machine then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $56A984 }

{ @routine $56A9B4 TXStateMachineLibrary_Reload }
function TXStateMachineLibrary.Reload(Index: Integer): TXStateMachine;
var
  I: Integer;
  Loaded: TXStateMachine;
begin
  if (Index >= 0) and (Index < FMachines.Count) then
  begin
    { The native routine indexes the list with the incoming EBX value before the loop initializes I. }
    Result := TXStateMachine(FMachines.List^[I]);
    Loaded := TXStateMachine.Create;
    Loaded.LoadFromTextFile(Result.FFileScript);
    if Loaded.StateCount <> Result.StateCount then
      Result.LoadFromTextFile(Result.FFileScript)
    else
      for I := 0 to Loaded.StateCount - 1 do
        Result.GetStates(I).Assign(Loaded.GetStates(I));
    Loaded.Free;
  end
  else Result := nil;
end;
{ @end $56A9B4 }

{ @routine $56AA4C TXStateMachineLibrary_ReloadScript }
function TXStateMachineLibrary.Reload(const filescript: AnsiString): TXStateMachine; // @identity ReloadScript
begin
  Result := Reload(IndexOf(filescript));
end;
{ @end $56AA4C }

{ @routine $56AA68 TXStateMachineLibrary_ReloadLibrary }
procedure TXStateMachineLibrary.ReloadLibrary;
var
  I: Integer;
begin
  for I := 0 to FMachines.Count - 1 do Reload(I);
end;
{ @end $56AA68 }

{ @routine $56AA8C TXStateMachineLibrary_ClearSerials }
procedure TXStateMachineLibrary.ClearSerials;
var
  I: Integer;
begin
  for I := 0 to FMachineArgs.Count - 1 do
    TXStateMachineArgs(FMachineArgs.List^[I]).ClearInfoData;
end;
{ @end $56AA8C }

function TXStateMachineLibrary.CountSerials: Integer;
begin
  Result := FMachineArgs.Count;
end;

{ @routine $56AAB8 TXStateMachineLibrary_GetSerials }
function TXStateMachineLibrary.GetSerials(Index: Integer): TXStateMachineArgs;
begin
  if (Index >= 0) and (Index < FMachineArgs.Count) then
    Result := TXStateMachineArgs(FMachineArgs.List^[Index])
  else
    Result := nil;
end;
{ @end $56AAB8 }

{ @routine $56AAD4 TXStateMachineLibrary_LoadSerialsFromStruct }
procedure TXStateMachineLibrary.LoadSerialsFromStruct(Node: TOSWParserStruct);
var
  FileName: AnsiString;
  I, SavedIndex, Index: Integer;
  Child, Info: TOSWParserStruct;
  Machine: TXStateMachine;
begin
  ClearSerials;
  for I := 0 to Node.GetCount - 1 do
  begin
    Child := Node.GetChildByIndex(I);
    FileName := Child.ReadAsString('fn', '');
    SavedIndex := Child.ReadAsInteger('id', 0);
    Index := IndexOf(FileName);
    if Index = -1 then
      Index := SavedIndex;
    Machine := Get(Index);
    if Machine <> nil then
    begin
      Info := Child.GetChild('info');
      if Info <> nil then
        TXStateMachineArgs(FMachineArgs.List^[Index]).LoadInfoFromStruct(Info);
    end;
  end;
end;
{ @end $56AAD4 }

{ @routine $56ABDC TXStateMachineLibrary_LoadSerialsFromStream }
procedure TXStateMachineLibrary.LoadSerialsFromStream(Stream: TStream; Binary: Boolean);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  if Binary then
    Parser.LoadFromBinStream(Stream)
  else
    Parser.LoadFromStream(Stream);
  if Parser.GetCount > 0 then
    LoadSerialsFromStruct(Parser.GetSection(0))
  else
    ClearSerials;
  Parser.Free;
end;
{ @end $56ABDC }

procedure TXStateMachineLibrary.LoadSerialsFromFile(const Name: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(Name) then
  begin
    Stream := CreateFileStream(Name, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadSerialsFromStream(Stream, False);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $56AC40 TXStateMachineLibrary_SaveSerialsToStruct }
procedure TXStateMachineLibrary.SaveSerialsToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Machine: TXStateMachine;
  Child: TOSWParserStruct;
begin
  for I := 0 to Count - 1 do
  begin
    Machine := Get(I);
    Child := Node.AddChild('*');
    Child.WriteAsString('fn', Machine.FFileScript);
    Child.WriteAsInteger('id', I);
    if (Machine.FArgs <> nil) and (Machine.FArgs.GetInfoCountEnabled > 0) then
      Machine.FArgs.SaveInfoToStruct(Child.AddChild('info'));
  end;
end;
{ @end $56AC40 }

{ @routine $56AD00 TXStateMachineLibrary_SaveSerialsToStream }
procedure TXStateMachineLibrary.SaveSerialsToStream(Stream: TStream; Binary: Boolean);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  SaveSerialsToStruct(Node);
  if Binary then
    Parser.SaveToBinStream(Stream)
  else
    Parser.SaveToStream(Stream);
  Parser.Free;
end;
{ @end $56AD00 }

{ @routine $56AD58 TXStateMachineLibrary_SaveSerialsToFile }
procedure TXStateMachineLibrary.SaveSerialsToFile(const Name: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(Name, fmCreate, False);
  try
    SaveSerialsToStream(Stream, False);
  finally
    Stream.Free;
  end;
end;
{ @end $56AD58 }

// @unit-initialization $56ADDC
// @unit-finalization $56ADAC
initialization
finalization
end.
