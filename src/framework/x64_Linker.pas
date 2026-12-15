unit x64_Linker;

interface

uses dsBase, dsCommon, x64_Command, x64_InstrStream;

type
  TX64_Linker = class;

  TX64_LinkerProg = class(TX64_Commands) // @size $1C
  public
    ProgramSymbol: TDSTypeCompileBase; // @offset $10
    Linker: TX64_Linker; // @offset $14
    Previous: TX64_LinkerProg; // @offset $18
    constructor Create(ASymbol: TDSTypeCompileBase; ALinker: TX64_Linker;
      APrevious: TX64_LinkerProg); virtual; // @addr $52E9F4 @slot $00
    destructor Destroy; override; // @addr $52EA2C
    function DoGenerate(Stream: TX64_InstrStream): Boolean; // @addr $52EA54
    function DoOptimization(Stream: TX64_InstrStream): Boolean; // @addr $52ED60
    function DoStackInit: Boolean; // @addr $52EDF0
    function DoPrepare(Stream: TX64_InstrStream): Boolean; // @addr $52EF2C
    procedure DoCancel; // @addr $52EF38
  published
    property Prog: TDSTypeCompileBase read ProgramSymbol;
  end;

  TX64_Linker = class(TObject) // @size $10
  public
    Programs: TDSList; // @offset $04
    CurrentProgram: TX64_LinkerProg; // @offset $08
    MainSymbol: TDSTypeCompileBase; // @offset $0C
    constructor Create; virtual; // @addr $52E6B8 @slot $00
    destructor Destroy; override; // @addr $52E704
    procedure Clean; // @addr $52E738
    function BeginProgram(Symbol: TDSTypeCompileBase): TX64_LinkerProg; // @addr $52E74C
    function EndProgram(Symbol: TDSTypeCompileBase): TX64_LinkerProg; // @addr $52E79C
    function GetLinkerProgByHandle(Symbol: TDSBaseObject): TX64_LinkerProg; // @addr $52E9A8
    function GetLinkerProgByIndex(Index: Integer): TX64_LinkerProg; // @addr $52E9D8
    function GetLinkerProgsCount: Integer; // @addr $52E9EC
    function DoLink: Boolean; // @addr $52E7BC
    function DoOptimization(Stream: TX64_InstrStream): Boolean; // @addr $52E890
    function DoPrepare(Stream: TX64_InstrStream): Boolean; // @addr $52E8CC
    function DoGenerate(Stream: TX64_InstrStream): Boolean; // @addr $52E908
    function DoStackInit: Boolean; // @addr $52E944
    procedure DoCancel; // @addr $52E97C
  end;

var
  cBreake_Prolog: Boolean = False; // @addr $8F6134
  cBreake_Epilog: Boolean = False; // @addr $8F6138

implementation

uses x64_Types, dsProgram, x64_Argument, x64_Library, x64_Registers;

{ @routine $52E6B8 TX64_Linker_Create }
constructor TX64_Linker.Create;
begin
  Programs := TDSList.Create;
  CurrentProgram := nil;
  inherited Create;
end;
{ @end $52E6B8 }

{ @routine $52E704 TX64_Linker_Destroy }
destructor TX64_Linker.Destroy;
begin
  Clean;
  Programs.Free;
  inherited Destroy;
end;
{ @end $52E704 }

{ @routine $52E738 TX64_Linker_Clean }
procedure TX64_Linker.Clean;
begin
  MainSymbol := nil;
  CurrentProgram := nil;
  Programs.Clean;
end;
{ @end $52E738 }

{ @routine $52E74C TX64_Linker_BeginProgram }
function TX64_Linker.BeginProgram(Symbol: TDSTypeCompileBase): TX64_LinkerProg;
var
  Item: TX64_LinkerProg;
begin
  Item := nil;
  if GetLinkerProgByHandle(Symbol) = nil then
  begin
    Item := TX64_LinkerProg.Create(Symbol, Self, CurrentProgram);
    if Item <> nil then
    begin
      Programs.Add(Item);
      CurrentProgram := Item;
      if MainSymbol = nil then
        MainSymbol := CurrentProgram.ProgramSymbol;
    end;
  end;
  Result := Item;
end;
{ @end $52E74C }

{ @routine $52E79C TX64_Linker_EndProgram }
function TX64_Linker.EndProgram(Symbol: TDSTypeCompileBase): TX64_LinkerProg;
var
  Item, PreviousProgram: TX64_LinkerProg;
begin
  PreviousProgram := nil;
  Item := GetLinkerProgByHandle(Symbol);
  if Item <> nil then
  begin
    CurrentProgram := Item.Previous;
    PreviousProgram := CurrentProgram;
  end;
  Result := PreviousProgram;
end;
{ @end $52E79C }

{ @routine $52E7BC TX64_Linker_DoLink }
function TX64_Linker.DoLink: Boolean;
var
  Stream: TX64_InstrStream;
  Bytes: PX64_StreamBytes;
  Size: Integer;
begin
  Result := False;
  Stream := TX64_InstrStream.Create;
  try
    if MainSymbol <> nil then
    begin
      Result := DoPrepare(Stream);
      if Result then
        Result := DoGenerate(Stream);
      if Result then
        Result := DoStackInit;
      if Result then
        Result := DoOptimization(Stream);
      if Result then
      begin
        Bytes := nil;
        Result := Stream.ReleaseStream(Bytes, Size);
        if not Result then
          DoCancel
        else
          MainSymbol.SetCodePointer(Bytes, Size);
      end;
    end;
  finally
    Stream.Free;
  end;
end;
{ @end $52E7BC }

{ @routine $52E890 TX64_Linker_DoOptimization }
function TX64_Linker.DoOptimization(Stream: TX64_InstrStream): Boolean;
var
  Index: Integer;
begin
  Result := False;
  for Index := GetLinkerProgsCount - 1 downto 0 do
    if not GetLinkerProgByIndex(Index).DoOptimization(Stream) then
      Exit;
  Result := True;
end;
{ @end $52E890 }

{ @routine $52E8CC TX64_Linker_DoPrepare }
function TX64_Linker.DoPrepare(Stream: TX64_InstrStream): Boolean;
var
  Index: Integer;
begin
  Result := False;
  for Index := GetLinkerProgsCount - 1 downto 0 do
    if not GetLinkerProgByIndex(Index).DoPrepare(Stream) then
      Exit;
  Result := True;
end;
{ @end $52E8CC }

{ @routine $52E908 TX64_Linker_DoGenerate }
function TX64_Linker.DoGenerate(Stream: TX64_InstrStream): Boolean;
var
  Index: Integer;
begin
  Result := False;
  for Index := GetLinkerProgsCount - 1 downto 0 do
    if not GetLinkerProgByIndex(Index).DoGenerate(Stream) then
      Exit;
  Result := True;
end;
{ @end $52E908 }

{ @routine $52E944 TX64_Linker_DoStackInit }
function TX64_Linker.DoStackInit: Boolean;
var
  Index: Integer;
begin
  Result := False;
  for Index := GetLinkerProgsCount - 1 downto 0 do
    if not GetLinkerProgByIndex(Index).DoStackInit then
      Exit;
  Result := True;
end;
{ @end $52E944 }

{ @routine $52E97C TX64_Linker_DoCancel }
procedure TX64_Linker.DoCancel;
var
  Index: Integer;
begin
  for Index := GetLinkerProgsCount - 1 downto 0 do
    GetLinkerProgByIndex(Index).DoCancel;
end;
{ @end $52E97C }

{ @routine $52E9A8 TX64_Linker_GetLinkerProgByHandle }
function TX64_Linker.GetLinkerProgByHandle(Symbol: TDSBaseObject): TX64_LinkerProg;
var
  Index: Integer;
begin
  for Index := GetLinkerProgsCount - 1 downto 0 do
  begin
    Result := GetLinkerProgByIndex(Index);
    if Result.ProgramSymbol = Symbol then
      Exit;
  end;
  Result := nil;
end;
{ @end $52E9A8 }

{ @routine $52E9D8 TX64_Linker_GetLinkerProgByIndex }
function TX64_Linker.GetLinkerProgByIndex(Index: Integer): TX64_LinkerProg;
begin
  Result := TX64_LinkerProg(Programs.Get(Index));
end;
{ @end $52E9D8 }

{ @routine $52E9EC TX64_Linker_GetLinkerProgsCount }
function TX64_Linker.GetLinkerProgsCount: Integer;
begin
  Result := Programs.Count;
end;
{ @end $52E9EC }

{ @routine $52E9F4 TX64_LinkerProg_Create }
constructor TX64_LinkerProg.Create(ASymbol: TDSTypeCompileBase; ALinker: TX64_Linker;
  APrevious: TX64_LinkerProg);
begin
  ProgramSymbol := ASymbol;
  Linker := ALinker;
  Previous := APrevious;
end;
{ @end $52E9F4 }

{ @routine $52EA2C TX64_LinkerProg_Destroy }
destructor TX64_LinkerProg.Destroy;
begin
  inherited Destroy;
end;
{ @end $52EA2C }

{ @routine $52EA54 TX64_LinkerProg_DoGenerate }
function TX64_LinkerProg.DoGenerate(Stream: TX64_InstrStream): Boolean;
var
  Item: TX64_Command;
  Index: Integer;
  ProgramObject: TDSProgram;
begin
  Result := False;
  if not (ProgramSymbol is TDSProgram) then
  begin
    Result := True;
    Exit;
  end;
  ProgramObject := ProgramSymbol as TDSProgram;
  Stream.AddRule_SetLabel(ProgramObject);
  if (Count = 0) or (Items[Count - 1].Kind <> x64cstate_Exit) then
    if not AddRule_Exit(ProgramObject, False) then
      Exit;
  if cBreake_Prolog and not Stream.AddRule_Breakpoint(ProgramObject, True, 0, 0) then
    Exit;
  Item.Reset;
  Item.First.Reset(x64atype_Register);
  Item.First.SizeCode := x64size_32;
  Item.First.Reg.RegisterType := x64reg_Reg;
  Item.First.Reg.Code := x64reg_Code5;
  Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
  if not Stream.AddCommand(Item) then
    Exit;
  Item.Second.Reset(x64atype_Register);
  Item.Second.SizeCode := x64size_32;
  Item.Second.Reg.RegisterType := x64reg_Reg;
  Item.Second.Reg.Code := x64reg_Code4;
  Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
  if not Stream.AddCommand(Item) then
    Exit;
  Item.First := Item.Second;
  Item.Second.Reset(x64atype_Immediate);
  Item.Second.SizeCode := x64size_32;
  Item.Second.Value := ProgramObject;
  Item.Second.ValueKind := x64astate_ProgramStackVarsSize;
  Item.Mnemonic := x64Library.FindInstruction('i.sub', Item.First, Item.Second);
  if not Stream.AddCommand(Item) then
    Exit;
  for Index := 0 to Count - 1 do
    if Items[Index].Kind = x64cstate_Exit then
    begin
      if cBreake_Epilog and not Stream.AddRule_Breakpoint(ProgramObject, True, 0, 0) then
        Exit;
      Item.Reset;
      Item.First.Reset(x64atype_Register);
      Item.First.SizeCode := x64size_32;
      Item.First.Reg.RegisterType := x64reg_Reg;
      Item.First.Reg.Code := x64reg_Code4;
      Item.Second.Reset(x64atype_Register);
      Item.Second.SizeCode := x64size_32;
      Item.Second.Reg.RegisterType := x64reg_Reg;
      Item.Second.Reg.Code := x64reg_Code5;
      Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
      if not Stream.AddCommand(Item) then
        Exit;
      Item.First := Item.Second;
      Item.Second.Reset(x64atype_None);
      Item.Mnemonic := x64Library.FindInstruction('pop', Item.First, Item.Second);
      if not Stream.AddCommand(Item) then
        Exit;
      Item.Reset;
      Item.First.Reset(x64atype_Immediate);
      Item.First.SizeCode := x64size_16;
      Item.First.Value := ProgramObject;
      Item.First.ValueKind := x64astate_ProgramStackArgsSize;
      Item.Mnemonic := x64Library.FindInstruction('ret', Item.First, Item.Second);
      if not Stream.AddCommand(Item) then
        Exit;
    end
    else if not Stream.AddCommand(Items[Index]) then
      Exit;
  Result := True;
end;
{ @end $52EA54 }

{ @routine $52ED60 TX64_LinkerProg_DoOptimization }
function TX64_LinkerProg.DoOptimization(Stream: TX64_InstrStream): Boolean;
begin
  Result := True;
end;
{ @end $52ED60 }

{ @routine $52EDF0 TX64_LinkerProg_DoStackInit }
function TX64_LinkerProg.DoStackInit: Boolean;
var
  ProgramObject: TDSProgram;
  Size, Index: Integer;
  VariableSymbol: TDSVariable;

  // @nested $52ED64 InitBlock
  function InitBlock(var BlockSize: Integer; Block: TDSProgramBlock): Boolean; // @addr $52ED64
  var
    Index: Integer;
    VariableSymbol: TDSVariable;
  begin
    for Index := 0 to Block.GetVariablesCount - 1 do
    begin
      VariableSymbol := Block.GetVariableByIndex(Index);
      BlockSize := BlockSize + ((VariableSymbol.GetSize + 4 - 1) and not 3);
      if not VariableSymbol.SetAddress(-BlockSize) then
        Exit;
    end;
    for Index := 0 to Block.GetBlocksCount - 1 do
      InitBlock(BlockSize, Block.GetBlockByIndex(Index));
  end;
begin
  Result := False;
  if not (ProgramSymbol is TDSProgram) then
  begin
    Result := True;
    Exit;
  end;
  ProgramObject := ProgramSymbol as TDSProgram;
  Size := 0;
  for Index := 0 to ProgramObject.GetVariablesCount - 1 do
  begin
    VariableSymbol := ProgramObject.GetVariableByIndex(Index);
    Size := Size + ((VariableSymbol.GetSize + 4 - 1) and not 3);
    if not VariableSymbol.SetAddress(-Size) then
      Exit;
  end;
  InitBlock(Size, ProgramObject.MainBlock);
  ProgramObject.SetVariablesSize(Size);
  Size := ProgramObject.GetLevel;
  if IsClassType(ProgramObject.ReturnType) or IsStringType(ProgramObject.ReturnType) or
    IsArrayType(ProgramObject.ReturnType) then
    Inc(Size);
  Size := Size * 4;
  for Index := 0 to ProgramObject.GetArgsCount - 1 do
  begin
    VariableSymbol := ProgramObject.GetArgByIndex(Index);
    if not VariableSymbol.SetAddress(Size + 8) then
      Exit;
    Size := Size + ((VariableSymbol.GetSize + 4 - 1) and not 3);
  end;
  ProgramObject.SetArgumentsSize(Size);
  Result := True;
end;
{ @end $52EDF0 }

{ @routine $52EF2C TX64_LinkerProg_DoPrepare }
function TX64_LinkerProg.DoPrepare(Stream: TX64_InstrStream): Boolean;
begin
  ProgramSymbol.EditClose;
  Result := True;
end;
{ @end $52EF2C }

{ @routine $52EF38 TX64_LinkerProg_DoCancel }
procedure TX64_LinkerProg.DoCancel;
begin
  ProgramSymbol.OnCompileError;
end;
{ @end $52EF38 }

// @unit-initialization $52EF74
// @unit-finalization $52EF44
initialization
finalization
end.
