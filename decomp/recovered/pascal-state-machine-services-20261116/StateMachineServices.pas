unit StateMachineServices;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TArgEntryView = class(TObject)
    Key: AnsiString;
    Size: Integer;
    Enabled: Boolean;
    Gap00D: array[0..2] of Byte;
    TypeName: AnsiString;
  end;
  TArgsServiceView = class(TObject)
    function ItemByIndex(Index: Integer): TArgEntryView;
    function DataByIndex(Index: Integer): Pointer;
  end;
  TStateNameView = class(TObject)
    Gap004: array[0..3] of Byte;
    Name: AnsiString;
  end;
  TStateMachineServiceView = class(TObject)
    Gap004: array[0..3] of Byte;
    CurrentState: TStateNameView;
    Gap00C: array[0..3] of Byte;
    OwnerTag: Pointer;
    Gap014: array[0..3] of Byte;
    Variables, Args: TObject;
    FileName: AnsiString;
    procedure LoadFile(const Name: AnsiString);
  end;
  TStateLibraryView = class(TObject)
    function CodeMD5: AnsiString;
    function InstrMD5: AnsiString;
  end;
  TStateRuntimeServiceView = class(TObject)
    Gap004: array[0..$47] of Byte;
    LibraryManager: TStateLibraryView;
    function ByHandle(Handle: Integer): TStateMachineServiceView;
    function ByParserHandle(Handle: Integer): TObject;
    procedure LoadVariablesFromStack(Variables: TObject; const ClassKey, VarKey: AnsiString);
    procedure SaveVariablesToStack(Variables: TObject; const ClassKey, VarKey: AnsiString);
    procedure LoadVariablesFromParser(Parser: TObject; const JustKey: AnsiString; ExcludePrivate, FindKey: Boolean);
    procedure SaveVariablesToParser(Parser: TObject; const JustKey: AnsiString; CreateFlag, ExcludePrivate, AddChild: Boolean);
  end;

function StateRuntimeService: TStateRuntimeServiceView;
function GetStateMachineFileName(Handle: Integer): AnsiString; stdcall;
function StateMachineCurrentState(Handle: Integer): AnsiString; stdcall;
procedure StateMachineLoadFromFile(Handle: Integer; const Name: AnsiString); stdcall;
procedure StateMachineGlobalVariablesLoadFromStack(Handle: Integer; const ClassKey, VarKey: AnsiString); stdcall;
procedure StateMachineGlobalVariablesSaveToStack(Handle: Integer; const ClassKey, VarKey: AnsiString); stdcall;
function StateMachineLibraryCodeMD5Checksum: AnsiString; stdcall;
function StateMachineLibraryInstrMD5Checksum: AnsiString; stdcall;
procedure StateMachineGlobalVariablesLoadFromParser(Handle: Integer; const JustKey: AnsiString; ExcludePrivate, FindKey: Boolean); stdcall;
procedure StateMachineGlobalVariablesSaveToParser(Handle: Integer; const JustKey: AnsiString; ExcludePrivate, AddChild: Boolean); stdcall;
function StateMachineGetArgKeyByInd(Handle, Index: Integer): AnsiString; stdcall;
procedure StateMachineGetArgInfoByInd(Handle, Index: Integer; var Key: AnsiString; var Size: Integer; var TypeName: AnsiString; var Enabled: Boolean); stdcall;
procedure StateMachineSetArgDataByInd(Handle, Index: Integer; Data: Pointer); stdcall;

implementation
uses SysUtils;

function StateRuntimeService: TStateRuntimeServiceView;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
function TStateRuntimeServiceView.ByHandle(Handle: Integer): TStateMachineServiceView;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
function TStateRuntimeServiceView.ByParserHandle(Handle: Integer): TObject;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
procedure TStateRuntimeServiceView.LoadVariablesFromStack(Variables: TObject; const ClassKey, VarKey: AnsiString);
begin raise Exception.Create('Retained native boundary; not installed source'); end;
procedure TStateRuntimeServiceView.SaveVariablesToStack(Variables: TObject; const ClassKey, VarKey: AnsiString);
begin raise Exception.Create('Retained native boundary; not installed source'); end;
procedure TStateRuntimeServiceView.LoadVariablesFromParser(Parser: TObject; const JustKey: AnsiString; ExcludePrivate, FindKey: Boolean);
begin raise Exception.Create('Retained native boundary; not installed source'); end;
procedure TStateRuntimeServiceView.SaveVariablesToParser(Parser: TObject; const JustKey: AnsiString; CreateFlag, ExcludePrivate, AddChild: Boolean);
begin raise Exception.Create('Retained native boundary; not installed source'); end;
procedure TStateMachineServiceView.LoadFile(const Name: AnsiString);
begin raise Exception.Create('Retained native boundary; not installed source'); end;
function TArgsServiceView.ItemByIndex(Index: Integer): TArgEntryView;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
function TArgsServiceView.DataByIndex(Index: Integer): Pointer;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
function TStateLibraryView.CodeMD5: AnsiString;
begin raise Exception.Create('Retained native boundary; not installed source'); end;
function TStateLibraryView.InstrMD5: AnsiString;
begin raise Exception.Create('Retained native boundary; not installed source'); end;

function GetStateMachineFileName(Handle: Integer): AnsiString; stdcall;
begin
  if Handle <> 0 then Result := TStateMachineServiceView(Handle).FileName
  else Result := '';
end;

function StateMachineCurrentState(Handle: Integer): AnsiString; stdcall;
var Machine: TStateMachineServiceView;
begin
  Machine := StateRuntimeService.ByHandle(Handle);
  if (Machine <> nil) and (Machine.CurrentState <> nil) then
    Result := Machine.CurrentState.Name
  else Result := '';
end;

procedure StateMachineLoadFromFile(Handle: Integer; const Name: AnsiString); stdcall;
var Machine: TStateMachineServiceView; SavedOwner: Pointer;
begin
  Machine := TStateMachineServiceView(Handle);
  if Machine <> nil then begin
    SavedOwner := Machine.OwnerTag;
    Machine.LoadFile(Name);
    Machine.OwnerTag := SavedOwner;
  end;
end;

procedure StateMachineGlobalVariablesLoadFromStack(Handle: Integer; const ClassKey, VarKey: AnsiString); stdcall;
var Machine: TStateMachineServiceView;
begin
  Machine := StateRuntimeService.ByHandle(Handle);
  if Machine <> nil then
    StateRuntimeService.LoadVariablesFromStack(Machine.Variables, ClassKey, VarKey);
end;

procedure StateMachineGlobalVariablesSaveToStack(Handle: Integer; const ClassKey, VarKey: AnsiString); stdcall;
var Machine: TStateMachineServiceView;
begin
  Machine := StateRuntimeService.ByHandle(Handle);
  if Machine <> nil then
    StateRuntimeService.SaveVariablesToStack(Machine.Variables, ClassKey, VarKey);
end;

function StateMachineLibraryCodeMD5Checksum: AnsiString; stdcall;
begin Result := StateRuntimeService.LibraryManager.CodeMD5; end;

function StateMachineLibraryInstrMD5Checksum: AnsiString; stdcall;
begin Result := StateRuntimeService.LibraryManager.InstrMD5; end;

procedure StateMachineGlobalVariablesLoadFromParser(Handle: Integer; const JustKey: AnsiString; ExcludePrivate, FindKey: Boolean); stdcall;
var Parser: TObject;
begin
  Parser := StateRuntimeService.ByParserHandle(Handle);
  if Parser <> nil then
    StateRuntimeService.LoadVariablesFromParser(Parser, JustKey, ExcludePrivate, FindKey);
end;

procedure StateMachineGlobalVariablesSaveToParser(Handle: Integer; const JustKey: AnsiString; ExcludePrivate, AddChild: Boolean); stdcall;
var Parser: TObject;
begin
  Parser := StateRuntimeService.ByParserHandle(Handle);
  if Parser <> nil then
    StateRuntimeService.SaveVariablesToParser(Parser, JustKey, True, ExcludePrivate, AddChild);
end;

function StateMachineGetArgKeyByInd(Handle, Index: Integer): AnsiString; stdcall;
var Machine: TStateMachineServiceView; Entry: TArgEntryView;
begin
  Machine := StateRuntimeService.ByHandle(Handle);
  if (Machine <> nil) and (Machine.Args <> nil) then begin
    Entry := TArgsServiceView(Machine.Args).ItemByIndex(Index);
    if Entry <> nil then Result := Entry.Key
    else Result := '';
  end else Result := '';
end;

procedure StateMachineGetArgInfoByInd(Handle, Index: Integer; var Key: AnsiString; var Size: Integer; var TypeName: AnsiString; var Enabled: Boolean); stdcall;
var Machine: TStateMachineServiceView; Entry: TArgEntryView;
begin
  Machine := StateRuntimeService.ByHandle(Handle);
  if (Machine <> nil) and (Machine.Args <> nil) then begin
    Entry := TArgsServiceView(Machine.Args).ItemByIndex(Index);
    if Entry <> nil then begin
      Key := Entry.Key;
      Size := Entry.Size;
      TypeName := Entry.TypeName;
      Enabled := Entry.Enabled;
    end else begin
      Key := ''; Size := 0; TypeName := ''; Enabled := False;
    end;
  end else begin
    Key := ''; Size := 0; TypeName := ''; Enabled := False;
  end;
end;

procedure StateMachineSetArgDataByInd(Handle, Index: Integer; Data: Pointer); stdcall;
var Machine: TStateMachineServiceView; Entry: TArgEntryView;
begin
  Machine := StateRuntimeService.ByHandle(Handle);
  if (Machine <> nil) and (Machine.Args <> nil) then begin
    Entry := TArgsServiceView(Machine.Args).ItemByIndex(Index);
    if Entry <> nil then
      Move(PByte(Data)^, PByte(TArgsServiceView(Machine.Args).DataByIndex(Index))^, Entry.Size);
  end;
end;

end.
