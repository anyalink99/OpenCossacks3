unit x64_Command;

interface

uses x64_Types, x64_Registers, x64_Argument, x64_Library, dsProgram, dsBase;

type
  TX64_CommandState = (x64cstate_None, x64cstate_Exit, x64cstate_Label, x64cstate_NewVariable,
    x64cstate_BlockBegin, x64cstate_BlockEnd, x64cstate_Jump, x64cstate_CondJump); // @size $01

  TX64_Command = object // @size $39
    First: TX64_Argument; // @offset $00
    Second: TX64_Argument; // @offset $19
    Mnemonic: TX64_Mnemonic; // @offset $34
    Kind: TX64_CommandState; // @offset $38
    procedure Reset; // @addr $5290BC
  end;

  TX64_CommandsArray = array of TX64_Command;

  TX64_Commands = class(TObject) // @size $10
  public
    Items: TX64_CommandsArray; // @offset $04
    Count: Integer; // @offset $08
    BlockDepth: Integer; // @offset $0C
    constructor Create; // @addr $5290E0
    destructor Destroy; override; // @addr $529124
    procedure Grow(Index: Integer); // @addr $52914C
    procedure Clear; // @addr $529180
    function AttachCommands(Source: TX64_Commands): Boolean; // @addr $529188
    function InsertCommands(Index: Integer; Source: TX64_Commands): Boolean; // @addr $529194
    function AddCommand(const Item: TX64_Command): Boolean; // @addr $529208
    function SetCommand(const Item: TX64_Command; Index: Integer): Boolean; // @addr $529268
    function AddRule_Exit(ProgramSymbol: TDSProgram; SaveFrame: Boolean): Boolean; // @addr $52B00C
    function SetupConstant(Symbol: TDSConstant; var Operand: TX64_Argument;
      SizeCode: TX64_Size): Boolean; // @addr $529294
    function TypeSize(Symbol: TDSBaseObject): TX64_Size; // @addr $529718
    function SetupValue(Context: TDSProgram; Symbol: TDSBaseDataObject;
      var Operand: TX64_Argument; RegisterCode: TX64_RegisterCode; SizeCode: TX64_Size): Boolean; // @addr $529754
    function SetupMemory(Context: TDSProgram; Symbol: TDSBaseDataObject;
      var Operand: TX64_Argument; RegisterCode: TX64_RegisterCode; Indirection: Integer): Boolean; // @addr $52988C
    function AddRule_BitAnd(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean; // @addr $52C0D0
    function AddRule_BitOr(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean; // @addr $52C1F4
    function AddRule_BitXor(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean; // @addr $52C6C4
    function AddRule_BitNot(Context: TDSProgram; Symbol: TDSVariable): Boolean; // @addr $52C178
    function AddRule_BitShl(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean; // @addr $52C29C
    function AddRule_BitShr(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean; // @addr $52C4B0
    function AddRule_SetLabel(Symbol: TDSLabel): Boolean; // @addr $52C76C
    function AddRule_Goto(Context: TDSProgram; Target: TDSLabel): Boolean; // @addr $52C7C4
    function AddRule_CreateVariable(Symbol: TDSVariable): Boolean; // @addr $52D2F0
    function AddRule_EndPtrAddr(Context: TDSProgram; Symbol: TDSVariable): Boolean; // @addr $529F3C
    function AddRule_EndPath(Context: TDSProgram; Symbol: TDSVariable): Boolean; // @addr $52A34C
    function AddRule_BeginPtrAddr(Context: TDSProgram; Symbol: TDSBaseDataObject): Boolean; // @addr $529EA4
    function AddRule_BeginPath(Context: TDSProgram; Symbol: TDSVariable): Boolean; // @addr $529FD4
    function AddRule_ContinuePath(Context: TDSProgram; Symbol: TDSVariable): Boolean; // @addr $52A074
    function AddRule_Offset(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseObject): Boolean; // @addr $52A3E4
    function AddRule_ArrayOffset(Context: TDSProgram; Index: TDSBaseDataObject; ElementType: TDSTypeBase): Boolean; // @addr $52A19C
    function SetupFloatArgument(Context: TDSProgram; Symbol: TDSBaseDataObject; RegisterCode: TX64_RegisterCode; Operand: PX64_Argument): Boolean; // @addr $5292CC
    function AddRule_Move(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean; // @addr $529B7C
    function AddRule_MathAdd(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean; // @addr $52B254
    function AddRule_MathSub(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean; // @addr $52B4B8
    function AddRule_Cmp(Context: TDSProgram; Left, Right: TDSBaseDataObject): Boolean; // @addr $52C838
    function AddRule_CmpEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean; // @addr $52CC28
    function AddRule_CmpNotEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean; // @addr $52D1B4
    function AddRule_CmpLess(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean; // @addr $52CCF4
    function AddRule_CmpLessEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean; // @addr $52CE24
    function AddRule_CmpMore(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean; // @addr $52CF54
    function AddRule_CmpMoreEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean; // @addr $52D084
    function AddRule_MathDiv(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean; // @addr $52B71C
    function AddRule_MathMod(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean; // @addr $52BB38
    function AddRule_MathMul(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean; // @addr $52BDFC
    function AddRule_Push(Context: TDSProgram; Symbol: TDSBaseDataObject; ArgumentType: TDSTypeBase; ByReference: Boolean): Boolean; // @addr $52A980
    function AddRule_Enter(ProgramSymbol: TDSProgram; SaveFrame: Boolean): Boolean; // @addr $52AEE4
    function AddRule_Breakpoint(ProgramSymbol: TDSProgram; Suppressed: Boolean; Line, Column: Integer): Boolean; // @addr $52AD2C
    function AddRule_Call(Context: TDSProgram; Target: TDSFunction; Destination: TDSVariable): Boolean; // @addr $52A4E8
    function Dbg_Nop: Boolean; // @unbound
    function AddRule_BlockBegin: Boolean; // @addr $52D280
    function AddRule_BlockEnd: Boolean; // @addr $52D2B4
    function AddRule_Clear(Context: TDSProgram; Destination: TDSBaseDataObject): Boolean; // @addr $52D32C
    function AddRule_ChrToStrMove(Context: TDSProgram; Destination, Index, Value: TDSBaseDataObject): Boolean; // @addr $52D598
    function AddRule_RuntimeErrorOutOfRange(Context: TDSProgram; Line, Column, ArrayName, Index: TDSBaseDataObject): Boolean; // @addr $52D684
  end;

procedure _ZeroMemory(var Buffer; Count: Integer); stdcall; // @addr $528F94
procedure _MoveChrToStr(var Destination: AnsiString; Index: Integer; Value: Char); stdcall; // @addr $528FA8
procedure _RuntimeErrorOutOfRange(Line, Column: Integer; const ArrayName: AnsiString;
  Index: Integer); stdcall; // @addr $528FD8

procedure _Breakpoint(Frame: Pointer; Line, Column: Integer); stdcall; // @unbound

function x64_ToString(const Command: TX64_Command): AnsiString; // @unbound

implementation

uses OSWCrossPlatform, dsCommon, x64_Immediate, {$IFNDEF LINUX}OSWMisc, {$ENDIF}SysUtils;

{ @routine $528F94 _ZeroMemory }
procedure _ZeroMemory(var Buffer; Count: Integer); stdcall;
begin
  FillChar(Buffer, Count, 0);
end;
{ @end $528F94 }

procedure _Breakpoint(Frame: Pointer; Line, Column: Integer); stdcall;
begin
  // The release leaves this script breakpoint callback empty.
end;

function x64_ToString(const Command: TX64_Command): AnsiString;
begin
  Result := '';
  if Command.Mnemonic <> nil then Result := Result + Command.Mnemonic.Parent.Name + ' ';
  Result := Result + x64_Argument.x64_ToString(Command.First) + ', ' +
    x64_Argument.x64_ToString(Command.Second);
end;

{ @routine $528FA8 _MoveChrToStr }
procedure _MoveChrToStr(var Destination: AnsiString; Index: Integer; Value: Char); stdcall;
begin
  if (Index > 0) and (Index <= Length(Destination)) then
    Destination[Index] := Value;
end;
{ @end $528FA8 }

{ @routine $528FD8 _RuntimeErrorOutOfRange }
procedure _RuntimeErrorOutOfRange(Line, Column: Integer; const ArrayName: AnsiString;
  Index: Integer); stdcall;
begin
  OSWOKMessageBox(Format('Out of range: Line: %d, Column: %d, Array: %s, Index: %d',
    [Line, Column, ArrayName, Index]), 'Runtime-error');
end;
{ @end $528FD8 }

{ @routine $5290BC TX64_Command_Reset }
procedure TX64_Command.Reset;
begin
  First.Reset(x64atype_None);
  Second.Reset(x64atype_None);
  Mnemonic := nil;
  Kind := x64cstate_None;
end;
{ @end $5290BC }

{ @routine $5290E0 TX64_Commands_Create }
constructor TX64_Commands.Create;
begin
  Items := nil;
  Count := 0;
  BlockDepth := 0;
end;
{ @end $5290E0 }

{ @routine $529124 TX64_Commands_Destroy }
destructor TX64_Commands.Destroy;
begin
  inherited Destroy;
end;
{ @end $529124 }

{ @routine $52914C TX64_Commands_Grow }
procedure TX64_Commands.Grow(Index: Integer);
begin
  if Index >= High(Items) then
    SetLength(Items, Index + 512);
end;
{ @end $52914C }

{ @routine $529180 TX64_Commands_Clear }
procedure TX64_Commands.Clear;
begin
  Count := 0;
end;
{ @end $529180 }

{ @routine $529188 TX64_Commands_AttachCommands }
function TX64_Commands.AttachCommands(Source: TX64_Commands): Boolean;
begin
  Result := InsertCommands(Count, Source);
end;
{ @end $529188 }

{ @routine $529194 TX64_Commands_InsertCommands }
function TX64_Commands.InsertCommands(Index: Integer; Source: TX64_Commands): Boolean;
begin
  Result := False;
  if (Source <> nil) and (Index <= Count) then
  begin
    Grow(Count + Source.Count);
    if Index < Count then
      Move(Items[Index], Items[Index + Source.Count], (Count - Index) * SizeOf(TX64_Command));
    if Source.Items <> nil then
      Move(Source.Items[0], Items[Index], Source.Count * SizeOf(TX64_Command));
    Inc(Count, Source.Count);
    Result := True;
  end;
end;
{ @end $529194 }

{ @routine $529208 TX64_Commands_AddCommand }
function TX64_Commands.AddCommand(const Item: TX64_Command): Boolean;
begin
  Result := False;
  if Item.Mnemonic <> nil then
  begin
    if (Item.Mnemonic.FirstOperand.Kind <> Item.First.Kind) or
      (Item.Mnemonic.SecondOperand.Kind <> Item.Second.Kind) then
      Exit;
  end
  else if Item.Kind = x64cstate_None then
    Exit;
  if Count >= High(Items) then
    Grow(Succ(Count));
  Count := Count + 1;
  if SetCommand(Item, Count - 1) then
    Result := True;
end;
{ @end $529208 }

{ @routine $529268 TX64_Commands_SetCommand }
function TX64_Commands.SetCommand(const Item: TX64_Command; Index: Integer): Boolean;
begin
  Result := False;
  if (Index >= 0) and (Index < Count) then
  begin
    Items[Index] := Item;
    Result := True;
  end;
end;
{ @end $529268 }

{ @routine $529294 TX64_Commands_SetupConstant }
function TX64_Commands.SetupConstant(Symbol: TDSConstant;
  var Operand: TX64_Argument; SizeCode: TX64_Size): Boolean;
begin
  Result := False;
  if Symbol = nil then Exit;
  Operand.Reset(x64atype_Immediate);
  Operand.SizeCode := SizeCode;
  Operand.Immediate.SetSignedValue(Symbol.GetAsImmidiate);
  Result := True;
end;
{ @end $529294 }

{ @routine $5292CC TX64_Commands_SetupFloatArgument }
function TX64_Commands.SetupFloatArgument(Context: TDSProgram; Symbol: TDSBaseDataObject; RegisterCode: TX64_RegisterCode; Operand: PX64_Argument): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if (Context = nil) or (Symbol = nil) then
    Exit;
  Item.Reset;
  if Operand = nil then
  begin
    if IsConst(Symbol) then
    begin
      if TDSConstant(Symbol).SavedValue = 1 then
      begin
        Item.Mnemonic := x64Library.FindInstruction('f.load.1', Item.First, Item.Second);
        if not AddCommand(Item) then
          Exit;
      end
      else if TDSConstant(Symbol).SavedValue = 0 then
      begin
        Item.Mnemonic := x64Library.FindInstruction('f.load.0', Item.First, Item.Second);
        if not AddCommand(Item) then
          Exit;
      end
      else
      begin
        if IsFloatType(Symbol.ValueType) then
        begin
          Item.First.Reset(x64atype_Memory);
          Item.First.SizeCode := x64size_32;
          Item.First.Memory.Displacement.SetSignedValue(TDSConstant(Symbol).GetAsAddress);
          Item.Mnemonic := x64Library.FindInstruction('f.load.f', Item.First, Item.Second);
        end
        else
        begin
          Item.First.Reset(x64atype_Memory);
          Item.First.SizeCode := x64size_32;
          Item.First.Memory.Displacement.SetSignedValue(TDSConstant(Symbol).GetAsAddress);
          Item.Mnemonic := x64Library.FindInstruction('f.load.i', Item.First, Item.Second);
        end;
        if not AddCommand(Item) then
          Exit;
      end;
      Result := True;
    end
    else if IsVariable(Symbol) then
    begin
      if TypeSize(Symbol) = x64size_8 then
      begin
        if not SetupValue(Context, Symbol, Item.Second, RegisterCode, x64size_32) then
          Exit;
        Item.First.Reset(x64atype_Memory);
        Item.First.Memory.Base.RegisterType := x64reg_Reg;
        Item.First.Memory.Base.Code := x64reg_Code4;
        Item.First.Memory.Displacement.SetSignedValue(-4);
        Item.First.SizeCode := x64size_32;
        Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
        if not AddCommand(Item) then
          Exit;
        Item.Second.Reset(x64atype_None);
        Item.Mnemonic := x64Library.FindInstruction('f.load.i', Item.First, Item.Second);
        if not AddCommand(Item) then
          Exit;
      end
      else
      begin
        if not SetupMemory(Context, Symbol, Item.First, RegisterCode, 0) then
          Exit;
        if IsFloatType(Symbol.ValueType) then
          Item.Mnemonic := x64Library.FindInstruction('f.load.f', Item.First, Item.Second)
        else
          Item.Mnemonic := x64Library.FindInstruction('f.load.i', Item.First, Item.Second);
        if not AddCommand(Item) then
          Exit;
      end;
      Result := True;
    end;
  end
  else
  begin
    if IsConst(Symbol) then
    begin
      Operand^.Reset(x64atype_Memory);
      Operand.SizeCode := x64size_32;
      Operand.Memory.Displacement.SetSignedValue(TDSConstant(Symbol).GetAsAddress);
      Result := True;
    end
    else if IsVariable(Symbol) then
    begin
      if TypeSize(Symbol) = x64size_8 then
      begin
        if not SetupValue(Context, Symbol, Item.Second, RegisterCode, x64size_32) then
          Exit;
        Item.First.Reset(x64atype_Memory);
        Item.First.Memory.Base.RegisterType := x64reg_Reg;
        Item.First.Memory.Base.Code := x64reg_Code4;
        Item.First.Memory.Displacement.SetSignedValue(-4);
        Item.First.SizeCode := x64size_32;
        Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
        if not AddCommand(Item) then
          Exit;
        Operand^ := Item.First;
      end
      else if not SetupMemory(Context, Symbol, Operand^, RegisterCode, 0) then
        Exit;
      Result := True;
      Exit;
    end;
  end;
end;
{ @end $5292CC }

{ @routine $529718 TX64_Commands_TypeSize }
function TX64_Commands.TypeSize(Symbol: TDSBaseObject): TX64_Size;
begin
  if IsData(Symbol) then
    Result := x64_BytesToSize(TDSBaseDataObject(Symbol).ValueType.GetSize)
  else if IsType(Symbol) then
    Result := x64_BytesToSize(Symbol.GetSize)
  else
    Result := x64size_0;
end;
{ @end $529718 }

{ @routine $529754 TX64_Commands_SetupValue }
function TX64_Commands.SetupValue(Context: TDSProgram; Symbol: TDSBaseDataObject;
  var Operand: TX64_Argument; RegisterCode: TX64_RegisterCode; SizeCode: TX64_Size): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  Item.Reset;
  if IsConst(Symbol) then
  begin
    if SizeCode = x64size_0 then
      SizeCode := x64size_32;
    if not SetupConstant(TDSConstant(Symbol), Item.Second, SizeCode) then
      Exit;
  end
  else
  begin
    if IsArrayData(Symbol) or IsClassData(Symbol) then
      Exit;
    if not SetupMemory(Context, Symbol, Item.Second, RegisterCode, 0) then
      Exit;
    if SizeCode = x64size_0 then
      SizeCode := Item.Second.SizeCode;
  end;
  Item.First.Reset(x64atype_Register);
  Item.First.Reg.RegisterType := x64reg_Reg;
  Item.First.Reg.Code := RegisterCode;
  Item.First.SizeCode := SizeCode;
  if SizeCode < Item.Second.SizeCode then
    Item.Second.SizeCode := SizeCode;
  if IsSigned(Symbol) then
    Item.Mnemonic := x64Library.FindInstruction('mov.s', Item.First, Item.Second)
  else
    Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
  if not AddCommand(Item) then Exit;
  Operand := Item.First;
  Result := True;
end;
{ @end $529754 }

{ @routine $52988C TX64_Commands_SetupMemory }
function TX64_Commands.SetupMemory(Context: TDSProgram; Symbol: TDSBaseDataObject;
  var Operand: TX64_Argument; RegisterCode: TX64_RegisterCode; Indirection: Integer): Boolean;
var
  Item: TX64_Command;
  FrameOffset, Index: Integer;
  SizeCode: TX64_Size;
begin
  Result := False;
  if (Context = nil) or not IsVariable(Symbol) then
    Exit;
  if Indirection = -1 then
    Indirection := TDSVariable(Symbol).Indirection + 1;
  if (Indirection > TDSVariable(Symbol).Indirection + 1) or (Indirection < 0) then
    Exit;
  if ((dsoSizeClose in Symbol.ValueType.Flags) = False) and not IsClassType(Symbol.ValueType) then
    Exit;
  if (Indirection <> 0) or IsArrayData(Symbol) or IsClassData(Symbol) then
    SizeCode := x64size_32
  else
    SizeCode := x64_BytesToSize(Symbol.ValueType.GetSize);
  if SizeCode = x64size_0 then
    Exit;
  Item.Reset;
  if dsoGlobal in Symbol.Flags then
  begin
    Operand.Reset(x64atype_Memory);
    Operand.SizeCode := SizeCode;
    Operand.Value := Symbol;
    Operand.ValueKind := x64astate_AddressVariable;
  end
  else if dsoProgramStack in Symbol.Flags then
  begin
    if Context.GetLevel <> Symbol.GetLevel then
    begin
      if Context.GetLevel < Symbol.GetLevel then
        Exit;
      FrameOffset := Context.GetLevel - Symbol.GetLevel + 1;
      if IsClassType(Context.ReturnType) or IsStringType(Context.ReturnType) or
        IsArrayType(Context.ReturnType) then
        Inc(FrameOffset);
      Item.First.Reset(x64atype_Register);
      Item.First.SizeCode := x64size_32;
      Item.First.Reg.RegisterType := x64reg_Reg;
      Item.First.Reg.Code := RegisterCode;
      Item.Second.Reset(x64atype_Memory);
      Item.Second.SizeCode := x64size_32;
      Item.Second.Memory.Base.RegisterType := x64reg_Reg;
      Item.Second.Memory.Base.Code := x64reg_Code5;
      Item.Second.Memory.Displacement.SetSignedValue(FrameOffset * 4);
      Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
      Operand.Reset(x64atype_Memory);
      Operand.SizeCode := SizeCode;
      Operand.Memory.Base.RegisterType := x64reg_Reg;
      Operand.Memory.Base.Code := RegisterCode;
      Operand.Value := Symbol;
      Operand.ValueKind := x64astate_AddressVariable;
    end
    else
    begin
      Operand.Reset(x64atype_Memory);
      Operand.SizeCode := SizeCode;
      Operand.Memory.Base.RegisterType := x64reg_Reg;
      Operand.Memory.Base.Code := x64reg_Code5;
      Operand.Value := Symbol;
      Operand.ValueKind := x64astate_AddressVariable;
    end;
  end
  else
    Exit;
  if Indirection <> TDSVariable(Symbol).Indirection then
    if Indirection < TDSVariable(Symbol).Indirection then
    begin
      Item.First.Reset(x64atype_Register);
      Item.First.SizeCode := x64size_32;
      Item.First.Reg.RegisterType := x64reg_Reg;
      Item.First.Reg.Code := RegisterCode;
      Item.Second := Operand;
      Item.Second.SizeCode := x64size_32;
      Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
      Item.Second.Reset(x64atype_Memory);
      Item.Second.SizeCode := x64size_32;
      Item.Second.Memory.Base.RegisterType := x64reg_Reg;
      Item.Second.Memory.Base.Code := RegisterCode;
      Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
      for Index := TDSVariable(Symbol).Indirection - 2 downto Indirection do
        if not AddCommand(Item) then
          Exit;
      Operand.Reset(x64atype_Memory);
      Operand.Memory.Base.RegisterType := x64reg_Reg;
      Operand.Memory.Base.Code := RegisterCode;
      Operand.SizeCode := SizeCode;
    end;
  Result := True;
end;
{ @end $52988C }

{ @routine $529B7C TX64_Commands_AddRule_Move }
function TX64_Commands.AddRule_Move(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if not (IsVariable(Destination) and IsData(Source) and
    ((IsNumberData(Destination) and IsNumberData(Source)) or
     (IsBooleanData(Destination) and IsBooleanData(Source)) or IsPointerData(Destination))) then
    Exit;
  Item.Reset;
  if IsPointerType(Destination.ValueType) and not IsPointerType(Source.ValueType) and
    IsVariable(Source) then
  begin
    if not SetupMemory(Context, Source, Item.Second, x64reg_Code0, 0) then
      Exit;
    Item.First.Reset(x64atype_Register);
    Item.First.SizeCode := x64size_32;
    Item.First.Reg.RegisterType := x64reg_Reg;
    Item.First.Reg.Code := x64reg_Code1;
    Item.Mnemonic := x64Library.FindInstruction('lea', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    if not SetupMemory(Context, Destination, Item.First, x64reg_Code0, 0) then
      Exit;
    Item.Second.Reset(x64atype_Register);
    Item.Second.SizeCode := x64size_32;
    Item.Second.Reg.RegisterType := x64reg_Reg;
    Item.Second.Reg.Code := x64reg_Code1;
    Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end
  else if IsFloatType(Destination.ValueType) xor IsFloatType(Source.ValueType) then
  begin
    if not IsFloatType(Destination.ValueType) then
      Exit;
    if IsConst(Source) then
    begin
      if not SetupMemory(Context, Destination, Item.First, x64reg_Code1, 0) then
        Exit;
      Item.Second.Reset(x64atype_Immediate);
      Item.Second.SizeCode := Item.First.SizeCode;
      Item.Second.Immediate.SetSignedValue(TDSConstant(Source).GetAsImmFloat);
      Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
    end
    else
    begin
      if not SetupFloatArgument(Context, Source, x64reg_Code1, nil) then
        Exit;
      if not SetupMemory(Context, Destination, Item.First, x64reg_Code0, 0) then
        Exit;
      Item.Mnemonic := x64Library.FindInstruction('f.store.f.pop', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
    end;
  end
  else
  begin
    if not SetupMemory(Context, Destination, Item.First, x64reg_Code0, 0) then
      Exit;
    if IsConst(Source) then
    begin
      if not SetupConstant(TDSConstant(Source), Item.Second, Item.First.SizeCode) then
        Exit;
    end
    else if not SetupValue(Context, Source, Item.Second, x64reg_Code1, Item.First.SizeCode) then
      Exit;
    Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  Result := True;
end;
{ @end $529B7C }

{ @routine $529EA4 TX64_Commands_AddRule_BeginPtrAddr }
function TX64_Commands.AddRule_BeginPtrAddr(Context: TDSProgram; Symbol: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if IsPointerData(Symbol) then
  begin
    Item.Reset;
    if SetupValue(Context, Symbol, Item.Second, x64reg_Code1, x64size_32) then
    begin
      Item.First.Reset(x64atype_Register);
      Item.First.SizeCode := x64size_32;
      Item.First.Reg.RegisterType := x64reg_Reg;
      Item.First.Reg.Code := x64reg_Code1;
      Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
      if AddCommand(Item) then
        Result := True;
    end;
  end;
end;
{ @end $529EA4 }

{ @routine $529F3C TX64_Commands_AddRule_EndPtrAddr }
function TX64_Commands.AddRule_EndPtrAddr(Context: TDSProgram; Symbol: TDSVariable): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if (Context <> nil) and (Symbol <> nil) then
  begin
    Item.Reset;
    if SetupMemory(Context, Symbol, Item.First, x64reg_Code0, -1) then
    begin
      Item.Second.Reset(x64atype_Register);
      Item.Second.SizeCode := x64size_32;
      Item.Second.Reg.RegisterType := x64reg_Reg;
      Item.Second.Reg.Code := x64reg_Code1;
      Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
      if AddCommand(Item) then
        Result := True;
    end;
  end;
end;
{ @end $529F3C }

{ @routine $529FD4 TX64_Commands_AddRule_BeginPath }
function TX64_Commands.AddRule_BeginPath(Context: TDSProgram; Symbol: TDSVariable): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if (Context <> nil) and (IsArrayData(Symbol) or IsClassData(Symbol)) then
    if SetupMemory(Context, Symbol, Item.Second, x64reg_Code1, 0) then
    begin
      if Symbol.Indirection = 0 then
      begin
        Item.First.Reset(x64atype_Register);
        Item.First.SizeCode := x64size_32;
        Item.First.Reg.RegisterType := x64reg_Reg;
        Item.First.Reg.Code := x64reg_Code1;
        Item.Mnemonic := x64Library.FindInstruction('lea', Item.First, Item.Second);
        if not AddCommand(Item) then
          Exit;
      end;
      Result := True;
    end;
end;
{ @end $529FD4 }

{ @routine $52A074 TX64_Commands_AddRule_ContinuePath }
function TX64_Commands.AddRule_ContinuePath(Context: TDSProgram; Symbol: TDSVariable): Boolean;
var
  Item: TX64_Command;
  Index: Integer;
begin
  Result := False;
  if (Context <> nil) and (Symbol <> nil) then
    if not (dsoGlobal in Symbol.Flags) then
      if not (dsoProgramStack in Symbol.Flags) or (Symbol.GetLevel < Context.GetLevel) then
      begin
        Item.Reset;
        Item.First.Reset(x64atype_Register);
        Item.First.SizeCode := x64size_32;
        Item.First.Reg.RegisterType := x64reg_Reg;
        Item.First.Reg.Code := x64reg_Code1;
        Item.Second.Reset(x64atype_Immediate);
        Item.Second.SizeCode := x64size_32;
        Item.Second.Value := Symbol;
        Item.Second.ValueKind := x64astate_AddressVariable;
        Item.Mnemonic := x64Library.FindInstruction('i.add', Item.First, Item.Second);
        if not AddCommand(Item) then
          Exit;
        if Symbol.Indirection > 0 then
        begin
          Item.Second.Reset(x64atype_Memory);
          Item.Second.SizeCode := x64size_32;
          Item.Second.Memory.Base.RegisterType := x64reg_Reg;
          Item.Second.Memory.Base.Code := x64reg_Code1;
          Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
          for Index := Symbol.Indirection downto 1 do
            if not AddCommand(Item) then
              Exit;
        end;
        Result := True;
      end;
end;
{ @end $52A074 }

{ @routine $52A19C TX64_Commands_AddRule_ArrayOffset }
function TX64_Commands.AddRule_ArrayOffset(Context: TDSProgram; Index: TDSBaseDataObject; ElementType: TDSTypeBase): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if not (IsData(Index) and IsType(ElementType)) then
    Exit;
  Item.Reset;
  if IsVariable(Index) then
  begin
    Item.First.Reset(x64atype_Register);
    Item.First.SizeCode := x64size_32;
    Item.First.Reg.RegisterType := x64reg_Reg;
    Item.First.Reg.Code := x64reg_Code0;
    Item.Second.Reset(x64atype_Immediate);
    Item.Second.SizeCode := x64size_32;
    Item.Second.Value := ElementType;
    Item.Second.ValueKind := x64astate_Size;
    Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    if not SetupMemory(Context, Index, Item.First, x64reg_Code2, 0) then
      Exit;
    Item.Second.Reset(x64atype_None);
    Item.Mnemonic := x64Library.FindInstruction('i.mul.u', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.Second.Reset(x64atype_Register);
    Item.Second.SizeCode := x64size_32;
    Item.Second.Reg.RegisterType := x64reg_Reg;
    Item.Second.Reg.Code := x64reg_Code0;
  end
  else
  begin
    if not IsIntegerType(Index.ValueType) then
      Exit;
    Item.Second.Reset(x64atype_Immediate);
    Item.Second.SizeCode := x64size_32;
    Item.Second.Value := ElementType;
    Item.Second.Immediate.SetSignedValue(TDSConstant(Index).IntegerValue);
    Item.Second.ValueKind := x64astate_SizeScale;
  end;
  Item.First.Reset(x64atype_Register);
  Item.First.SizeCode := x64size_32;
  Item.First.Reg.RegisterType := x64reg_Reg;
  Item.First.Reg.Code := x64reg_Code1;
  Item.Mnemonic := x64Library.FindInstruction('i.add', Item.First, Item.Second);
  if AddCommand(Item) then
    Result := True;
end;
{ @end $52A19C }

{ @routine $52A34C TX64_Commands_AddRule_EndPath }
function TX64_Commands.AddRule_EndPath(Context: TDSProgram; Symbol: TDSVariable): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if (Context <> nil) and (Symbol <> nil) then
  begin
    Item.Reset;
    if SetupMemory(Context, Symbol, Item.First, x64reg_Code0, -1) then
    begin
      Item.Second.Reset(x64atype_Register);
      Item.Second.SizeCode := x64size_32;
      Item.Second.Reg.RegisterType := x64reg_Reg;
      Item.Second.Reg.Code := x64reg_Code1;
      Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
      if AddCommand(Item) then
        Result := True;
    end;
  end;
end;
{ @end $52A34C }

{ @routine $52A3E4 TX64_Commands_AddRule_Offset }
function TX64_Commands.AddRule_Offset(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseObject): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if (Context <> nil) and (Destination <> nil) and (Source <> nil) then
  begin
    Item.Reset;
    if SetupMemory(Context, Destination, Item.First, x64reg_Code0, -1) then
    begin
      if IsConst(Source) then
      begin
        if not SetupConstant(TDSConstant(Source), Item.Second, Item.First.SizeCode) then
          Exit;
      end
      else if IsVariable(Source) then
      begin
        if not SetupValue(Context, TDSBaseDataObject(Source), Item.Second, x64reg_Code1, Item.First.SizeCode) then
          Exit;
      end
      else if IsType(Source) then
      begin
        Item.Second.Reset(x64atype_Immediate);
        Item.Second.SizeCode := x64size_32;
        Item.Second.Value := Source;
        Item.Second.ValueKind := x64astate_Size;
      end;
      Item.Mnemonic := x64Library.FindInstruction('i.add', Item.First, Item.Second);
      if AddCommand(Item) then
        Result := True;
    end;
  end;
end;
{ @end $52A3E4 }

{ @routine $52A4E8 TX64_Commands_AddRule_Call }
function TX64_Commands.AddRule_Call(Context: TDSProgram; Target: TDSFunction;
  Destination: TDSVariable): Boolean;
const
  SavedFramePointerSlot = 0;
  FirstParameterSlot = 2;
var
  Item: TX64_Command;
  Index, ResultAddress: Integer;
  ReturnType: TDSTypeBase;
begin
  Result := False;
  if (Context = nil) or (Target = nil) then
    Exit;
  ReturnType := Target.ReturnType;
  if ReturnType <> nil then
    if (Destination <> nil) and (ReturnType <> Destination.ValueType) then
      Exit;
  Item.Reset;
  ResultAddress := 0;
  if (Target.ReturnType <> nil) and (IsClassType(Target.ReturnType) or
    IsStringType(Target.ReturnType) or IsArrayType(Target.ReturnType)) then
    ResultAddress := 1;
  if ([dsoGlobal, dsoClassMember] * Target.Flags) = [] then
  begin
    if Target.GetLevel = 0 then
      Exit;
    Item.Reset;
    Item.First.Reset(x64atype_Memory);
    Item.First.SizeCode := x64size_32;
    Item.First.Memory.Base.RegisterType := x64reg_Reg;
    Item.First.Memory.Base.Code := x64reg_Code5;
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if Context.GetLevel >= Target.GetLevel then
    begin
      for Index := Target.GetLevel - 1 downto 0 do
      begin
        Item.First.Memory.Displacement.SetSignedValue((ResultAddress + Index + FirstParameterSlot) * SizeOf(Pointer));
        if not AddCommand(Item) then
          Exit;
      end;
    end
    else
    begin
      if Context.GetLevel + 1 <> Target.GetLevel then
        Exit;
      for Index := Context.GetLevel - 1 downto 0 do
      begin
        Item.First.Memory.Displacement.SetSignedValue((ResultAddress + Index + FirstParameterSlot) * SizeOf(Pointer));
        if not AddCommand(Item) then
          Exit;
      end;
      if ResultAddress = 0 then
      begin
        Item.Reset;
        Item.First.Reset(x64atype_Register);
        Item.First.SizeCode := x64size_32;
        Item.First.Reg.RegisterType := x64reg_Reg;
        Item.First.Reg.Code := x64reg_Code5;
      end
      else
      begin
        Item.Reset;
        Item.First.Reset(x64atype_Register);
        Item.First.SizeCode := x64size_32;
        Item.First.Reg.RegisterType := x64reg_Reg;
        Item.First.Reg.Code := x64reg_Code0;
        Item.Second.Reset(x64atype_Memory);
        Item.Second.SizeCode := x64size_32;
        Item.Second.Memory.Base.RegisterType := x64reg_Reg;
        Item.Second.Memory.Base.Code := x64reg_Code5;
        Item.First.Memory.Displacement.SetSignedValue((ResultAddress + SavedFramePointerSlot) * SizeOf(Pointer));
        Item.Mnemonic := x64Library.FindInstruction('lea', Item.First, Item.Second);
        if not AddCommand(Item) then
          Exit;
        Item.Reset;
        Item.First.Reset(x64atype_Register);
        Item.First.SizeCode := x64size_32;
        Item.First.Reg.RegisterType := x64reg_Reg;
        Item.First.Reg.Code := x64reg_Code0;
      end;
      Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
    end;
  end;
  if ResultAddress <> 0 then
  begin
    if Destination = nil then
      Exit;
    if not AddRule_Push(Context, Destination, Target.ReturnType, True) then
      Exit;
  end;
  Item.First.Reset(x64atype_Immediate);
  Item.First.SizeCode := x64size_32;
  Item.First.Value := Target;
  Item.First.ValueKind := x64astate_AddressRelative;
  Item.Mnemonic := x64Library.FindInstruction('call', Item.First, Item.Second);
  if not AddCommand(Item) then
    Exit;
  if Target.ReturnType <> nil then
    if ResultAddress = 0 then
    begin
      Item.Reset;
      if Destination <> nil then
      begin
        if not SetupMemory(Context, Destination, Item.First, x64reg_Code1, 0) then
          Exit;
        if IsFloatType(Target.ReturnType) then
        begin
          Item.Second.Reset(x64atype_None);
          Item.Mnemonic := x64Library.FindInstruction('f.store.f.pop', Item.First, Item.Second);
          if not AddCommand(Item) then
            Exit;
        end
        else
        begin
          Item.Second.Reset(x64atype_Register);
          Item.Second.SizeCode := TypeSize(Target.ReturnType);
          Item.Second.Reg.RegisterType := x64reg_Reg;
          Item.Second.Reg.Code := x64reg_Code0;
          if IsSigned(Target.ReturnType) then
            Item.Mnemonic := x64Library.FindInstruction('mov.s', Item.First, Item.Second)
          else
            Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
          if not AddCommand(Item) then
            Exit;
        end;
      end
      else if IsFloatType(Target.ReturnType) then
      begin
        Item.First.Reset(x64atype_Register);
        Item.First.Reg.RegisterType := x64reg_FpuReg;
        Item.First.Reg.Code := x64reg_Code0;
        Item.Mnemonic := x64Library.FindInstruction('f.free', Item.First, Item.Second);
        if not AddCommand(Item) then
          Exit;
      end;
    end;
  Result := True;
end;
{ @end $52A4E8 }

{ @routine $52A980 TX64_Commands_AddRule_Push }
function TX64_Commands.AddRule_Push(Context: TDSProgram; Symbol: TDSBaseDataObject; ArgumentType: TDSTypeBase; ByReference: Boolean): Boolean;
var
  Item: TX64_Command;
  Index: Integer;
begin
  Result := False;
  if (Context = nil) or not IsData(Symbol) or
    not ArgumentType.IsAssignable(Symbol.ValueType) then
    Exit;
  if ByReference and (not IsVariable(Symbol) or (ArgumentType <> Symbol.ValueType)) then
    Exit;
  Item.Reset;
  if IsFloatType(ArgumentType) and IsIntegerData(Symbol) then
  begin
    if ByReference then
      Exit;
    if not SetupValue(Context, Symbol, Item.First, x64reg_Code0, x64size_32) then
      Exit;
    Item.Second.Reset(x64atype_None);
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.First.Reset(x64atype_Memory);
    Item.First.Memory.Base.RegisterType := x64reg_Reg;
    Item.First.Memory.Base.Code := x64reg_Code4;
    Item.First.SizeCode := x64size_32;
    Item.Mnemonic := x64Library.FindInstruction('f.load.i', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.Mnemonic := x64Library.FindInstruction('f.store.f.pop', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end
  else
  begin
    if IsConst(Symbol) then
    begin
      if not SetupConstant(TDSConstant(Symbol), Item.First, x64size_32) then
        Exit;
    end
    else if ByReference then
    begin
      if not SetupMemory(Context, Symbol, Item.Second, x64reg_Code0, 0) then
        Exit;
      Item.First.Reset(x64atype_Register);
      Item.First.SizeCode := x64size_32;
      Item.First.Reg.RegisterType := x64reg_Reg;
      Item.First.Reg.Code := x64reg_Code0;
      if Symbol.Indirection = 0 then
      begin
        Item.Second.SizeCode := x64size_32;
        Item.Mnemonic := x64Library.FindInstruction('lea', Item.First, Item.Second);
        if not AddCommand(Item) then
          Exit;
      end;
      Item.Second.Reset(x64atype_None);
    end
    else
      case TypeSize(ArgumentType) of
        x64size_8, x64size_16, x64size_32:
          begin
            if TypeSize(Symbol) = x64size_32 then
            begin
              if not SetupMemory(Context, Symbol, Item.First, x64reg_Code0, 0) then
                Exit;
            end
            else if not SetupValue(Context, Symbol, Item.First, x64reg_Code0, x64size_32) then
              Exit;
          end;
      else
        begin
          if not SetupMemory(Context, Symbol, Item.First, x64reg_Code0, 0) then
            Exit;
          if IsArrayType(ArgumentType) then
          begin
            if not SetupMemory(Context, Symbol, Item.First, x64reg_Code0, 0) then
              Exit;
          end
          else
          begin
            Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
            if ArgumentType.GetSize > 4 then
            begin
              Item.First.Memory.Displacement.SetSignedValue(
                Item.First.Memory.Displacement.GetSignedValue + (ArgumentType.GetSize div 4 - 1) * 4);
              for Index := ArgumentType.GetSize div 4 - 1 downto 1 do
              begin
                if not AddCommand(Item) then
                  Exit;
                Item.First.Memory.Displacement.SetSignedValue(
                  Item.First.Memory.Displacement.GetSignedValue - 4);
              end;
            end;
          end;
        end;
      end;
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  Result := True;
end;
{ @end $52A980 }

{ @routine $52AD2C TX64_Commands_AddRule_Breakpoint }
function TX64_Commands.AddRule_Breakpoint(ProgramSymbol: TDSProgram; Suppressed: Boolean; Line, Column: Integer): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if ProgramSymbol = nil then
    Exit;
  if not Suppressed then
  begin
    Item.Reset;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Immediate.SetSignedValue(Column);
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Immediate.SetSignedValue(Line);
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.First.Reset(x64atype_Register);
    Item.First.SizeCode := x64size_32;
    Item.First.Reg.RegisterType := x64reg_Reg;
    Item.First.Reg.Code := x64reg_Code5;
    Item.Second.Reset(x64atype_None);
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Immediate.SetSignedValue(TDSAddress(ProgramSymbol.CurrentBlock));
    Item.Second.Reset(x64atype_None);
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Immediate.SetSignedValue(TDSAddress(@TDSProgramBlock.OnBreakpoint));
    Item.First.ValueKind := x64astate_ImmToRelative;
    Item.Mnemonic := x64Library.FindInstruction('call', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  Result := True;
end;
{ @end $52AD2C }

{ @routine $52AEE4 TX64_Commands_AddRule_Enter }
function TX64_Commands.AddRule_Enter(ProgramSymbol: TDSProgram; SaveFrame: Boolean): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if SaveFrame then
  begin
    Item.Reset;
    Item.First.Reset(x64atype_Register);
    Item.First.SizeCode := x64size_32;
    Item.First.Reg.RegisterType := x64reg_Reg;
    Item.First.Reg.Code := x64reg_Code5;
    Item.Second.Reset(x64atype_None);
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Immediate.SetSignedValue(TDSAddress(ProgramSymbol.CurrentBlock));
    Item.Second.Reset(x64atype_None);
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Immediate.SetSignedValue(TDSAddress(@TDSProgramBlock.OnEnterFunction));
    Item.First.ValueKind := x64astate_ImmToRelative;
    Item.Mnemonic := x64Library.FindInstruction('call', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  Result := True;
end;
{ @end $52AEE4 }

{ @routine $52B00C TX64_Commands_AddRule_Exit }
function TX64_Commands.AddRule_Exit(ProgramSymbol: TDSProgram; SaveFrame: Boolean): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if ProgramSymbol = nil then
    Exit;
  if ((Count > 0) and (Items[Count - 1].Kind = x64cstate_Exit)) or
    ((Count > 1) and (Items[Count - 2].Kind = x64cstate_Exit)) then
  begin
    Result := True;
    Exit;
  end;
  if SaveFrame then
  begin
    Item.Reset;
    Item.First.Reset(x64atype_Register);
    Item.First.SizeCode := x64size_32;
    Item.First.Reg.RegisterType := x64reg_Reg;
    Item.First.Reg.Code := x64reg_Code5;
    Item.Second.Reset(x64atype_None);
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Immediate.SetSignedValue(TDSAddress(ProgramSymbol.CurrentBlock));
    Item.Second.Reset(x64atype_None);
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Immediate.SetSignedValue(TDSAddress(@TDSProgramBlock.OnExitFunction));
    Item.First.ValueKind := x64astate_ImmToRelative;
    Item.Mnemonic := x64Library.FindInstruction('call', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  if ProgramSymbol.ResultVariable <> nil then
  begin
    Item.Reset;
    if IsFloatType(ProgramSymbol.ResultVariable.ValueType) then
    begin
      if not SetupMemory(ProgramSymbol, ProgramSymbol.ResultVariable, Item.First, x64reg_Code0, 0) then
        Exit;
      Item.Second.Reset(x64atype_None);
      Item.Mnemonic := x64Library.FindInstruction('f.load.f', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
    end
    else if not IsClassType(ProgramSymbol.ResultVariable) and
      not IsArrayType(ProgramSymbol.ResultVariable) and
      not IsStringType(ProgramSymbol.ResultVariable) then
      if not SetupValue(ProgramSymbol, ProgramSymbol.ResultVariable, Item.First, x64reg_Code0, x64size_0) then
        Exit;
  end;
  Item.Reset;
  Item.First.Value := ProgramSymbol;
  Item.Kind := x64cstate_Exit;
  if not AddCommand(Item) then
    Exit;
  Result := True;
end;
{ @end $52B00C }

{ @routine $52B254 TX64_Commands_AddRule_MathAdd }
function TX64_Commands.AddRule_MathAdd(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if IsVariable(Destination) and IsData(Source) and
    (IsNumberData(Destination) or IsPointerData(Destination)) and
    (IsNumberData(Source) or IsPointerData(Source)) then
  begin
    Item.Reset;
    if (Destination.ValueType.TypeKind = dstcFloat) or (Source.ValueType.TypeKind = dstcFloat) then
    begin
      if not SetupFloatArgument(Context, Destination, x64reg_Code0, nil) then
        Exit;
      if not SetupFloatArgument(Context, Source, x64reg_Code0, @Item.First) then
        Exit;
      if IsFloatType(Source.ValueType) then
        Item.Mnemonic := x64Library.FindInstruction('f.add.f', Item.First, Item.Second)
      else
        Item.Mnemonic := x64Library.FindInstruction('f.add.i', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
      if not SetupFloatArgument(Context, Destination, x64reg_Code0, @Item.First) then
        Exit;
      if IsFloatType(Destination.ValueType) then
        Item.Mnemonic := x64Library.FindInstruction('f.store.f.pop', Item.First, Item.Second)
      else
        Item.Mnemonic := x64Library.FindInstruction('f.store.i.pop', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
    end
    else
    begin
      if not SetupMemory(Context, Destination, Item.First, x64reg_Code0, 0) then
        Exit;
      if IsConst(Source) then
      begin
        if not SetupConstant(TDSConstant(Source), Item.Second, Item.First.SizeCode) then
          Exit;
      end
      else if not SetupValue(Context, Source, Item.Second, x64reg_Code1, Item.First.SizeCode) then
        Exit;
      Item.Mnemonic := x64Library.FindInstruction('i.add', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
    end;
    Result := True;
  end;
end;
{ @end $52B254 }

{ @routine $52B4B8 TX64_Commands_AddRule_MathSub }
function TX64_Commands.AddRule_MathSub(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if IsVariable(Destination) and IsData(Source) and
    (IsNumberData(Destination) or IsPointerData(Destination)) and
    (IsNumberData(Source) or IsPointerData(Source)) then
  begin
    Item.Reset;
    if (Destination.ValueType.TypeKind = dstcFloat) or (Source.ValueType.TypeKind = dstcFloat) then
    begin
      if not SetupFloatArgument(Context, Destination, x64reg_Code0, nil) then
        Exit;
      if not SetupFloatArgument(Context, Source, x64reg_Code0, @Item.First) then
        Exit;
      if IsFloatType(Source.ValueType) then
        Item.Mnemonic := x64Library.FindInstruction('f.sub.f', Item.First, Item.Second)
      else
        Item.Mnemonic := x64Library.FindInstruction('f.sub.i', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
      if not SetupFloatArgument(Context, Destination, x64reg_Code0, @Item.First) then
        Exit;
      if IsFloatType(Destination.ValueType) then
        Item.Mnemonic := x64Library.FindInstruction('f.store.f.pop', Item.First, Item.Second)
      else
        Item.Mnemonic := x64Library.FindInstruction('f.store.i.pop', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
    end
    else
    begin
      if not SetupMemory(Context, Destination, Item.First, x64reg_Code0, 0) then
        Exit;
      if IsConst(Source) then
      begin
        if not SetupConstant(TDSConstant(Source), Item.Second, Item.First.SizeCode) then
          Exit;
      end
      else if not SetupValue(Context, Source, Item.Second, x64reg_Code1, Item.First.SizeCode) then
        Exit;
      Item.Mnemonic := x64Library.FindInstruction('i.sub', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
    end;
    Result := True;
  end;
end;
{ @end $52B4B8 }

{ @routine $52B71C TX64_Commands_AddRule_MathDiv }
function TX64_Commands.AddRule_MathDiv(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
  Accumulator: TX64_Argument;
begin
  Result := False;
  if not (IsVariable(Destination) and IsData(Source) and
    (IsNumberData(Destination) or IsPointerData(Destination)) and
    (IsNumberData(Source) or IsPointerData(Source))) then
    Exit;
  Item.Reset;
  if (Destination.ValueType.TypeKind = dstcFloat) or (Source.ValueType.TypeKind = dstcFloat) then
  begin
      if not SetupFloatArgument(Context, Destination, x64reg_Code0, nil) then
        Exit;
      if not SetupFloatArgument(Context, Source, x64reg_Code0, @Item.First) then
        Exit;
      if IsFloatType(Source.ValueType) then
        Item.Mnemonic := x64Library.FindInstruction('f.div.f', Item.First, Item.Second)
      else
        Item.Mnemonic := x64Library.FindInstruction('f.div.i', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
      if not SetupFloatArgument(Context, Destination, x64reg_Code0, @Item.First) then
        Exit;
      if IsFloatType(Destination.ValueType) then
        Item.Mnemonic := x64Library.FindInstruction('f.store.f.pop', Item.First, Item.Second)
      else
        Item.Mnemonic := x64Library.FindInstruction('f.store.i.pop', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
  end
  else
  begin
    if TypeSize(Destination) = x64size_8 then
    begin
      if not SetupValue(Context, Destination, Accumulator, x64reg_Code0, x64size_16) then
        Exit;
    end
    else if not SetupValue(Context, Destination, Accumulator, x64reg_Code0, x64size_0) then
      Exit;
    if IsSigned(Destination) and (Accumulator.SizeCode > x64size_8) then
    begin
      Item.First.Reset(x64atype_Register);
      Item.First.SizeCode := Accumulator.SizeCode;
      Item.First.Reg.RegisterType := x64reg_Reg;
      Item.First.Reg.Code := x64reg_Code0;
      Item.Second.Reset(x64atype_None);
      Item.Mnemonic := x64Library.FindInstruction('i.extend.s', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
    end
    else
    begin
      Item.First.Reset(x64atype_Register);
      Item.First.SizeCode := x64size_32;
      Item.First.Reg.RegisterType := x64reg_Reg;
      Item.First.Reg.Code := x64reg_Code2;
      { Both division and remainder copy the second operand onto itself. }
      Item.Second := Item.Second;
      Item.Mnemonic := x64Library.FindInstruction('xor', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
    end;
    if IsConst(Source) then
    begin
      if not SetupValue(Context, Source, Item.First, x64reg_Code1, x64size_0) then
        Exit;
    end
    else if not SetupMemory(Context, Source, Item.First, x64reg_Code1, 0) then
      Exit;
    Item.Second.Reset(x64atype_None);
    if IsSigned(Destination) then
      Item.Mnemonic := x64Library.FindInstruction('i.div.s', Item.First, Item.Second)
    else
      Item.Mnemonic := x64Library.FindInstruction('i.div.u', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    if not SetupMemory(Context, Destination, Item.First, x64reg_Code1, 0) then
      Exit;
    Item.Second.Reset(x64atype_Register);
    Item.Second.SizeCode := Item.First.SizeCode;
    Item.Second.Reg.RegisterType := x64reg_Reg;
    Item.Second.Reg.Code := x64reg_Code0;
    Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  Result := True;
end;
{ @end $52B71C }

{ @routine $52BB38 TX64_Commands_AddRule_MathMod }
function TX64_Commands.AddRule_MathMod(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
  Accumulator: TX64_Argument;
begin
  Result := False;
  if not (IsVariable(Destination) and IsData(Source) and
    IsNumberData(Destination) and IsNumberData(Source)) then
    Exit;
  Item.Reset;
  if (Destination.ValueType.TypeKind = dstcFloat) or (Source.ValueType.TypeKind = dstcFloat) then
    Exit;
  if TypeSize(Destination) = x64size_8 then
  begin
    if not SetupValue(Context, Destination, Accumulator, x64reg_Code0, x64size_16) then
      Exit;
  end
  else if not SetupValue(Context, Destination, Accumulator, x64reg_Code0, x64size_0) then
    Exit;
  if IsSigned(Destination) and (Accumulator.SizeCode > x64size_8) then
  begin
    Item.First.Reset(x64atype_Register);
    Item.First.SizeCode := Accumulator.SizeCode;
    Item.First.Reg.RegisterType := x64reg_Reg;
    Item.First.Reg.Code := x64reg_Code0;
    Item.Second.Reset(x64atype_None);
    Item.Mnemonic := x64Library.FindInstruction('i.extend.s', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end
  else
  begin
    Item.First.Reset(x64atype_Register);
    Item.First.SizeCode := x64size_32;
    Item.First.Reg.RegisterType := x64reg_Reg;
    Item.First.Reg.Code := x64reg_Code2;
    Item.Second := Item.Second;
    Item.Mnemonic := x64Library.FindInstruction('xor', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  if IsConst(Source) then
  begin
    if not SetupValue(Context, Source, Item.First, x64reg_Code1, x64size_0) then
      Exit;
  end
  else if not SetupMemory(Context, Source, Item.First, x64reg_Code1, 0) then
    Exit;
  Item.Second.Reset(x64atype_None);
  if IsSigned(Destination) then
    Item.Mnemonic := x64Library.FindInstruction('i.div.s', Item.First, Item.Second)
  else
    Item.Mnemonic := x64Library.FindInstruction('i.div.u', Item.First, Item.Second);
  if not AddCommand(Item) then
    Exit;
  if not SetupMemory(Context, Destination, Item.First, x64reg_Code1, 0) then
    Exit;
  Item.Second.Reset(x64atype_Register);
  Item.Second.SizeCode := Item.First.SizeCode;
  Item.Second.Reg.RegisterType := x64reg_Reg;
  Item.Second.Reg.Code := x64reg_Code2;
  Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
  if not AddCommand(Item) then
    Exit;
  Result := True;
end;
{ @end $52BB38 }

{ @routine $52BDFC TX64_Commands_AddRule_MathMul }
function TX64_Commands.AddRule_MathMul(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
  Accumulator: TX64_Argument;
begin
  Result := False;
  if not (IsVariable(Destination) and IsData(Source) and
    (IsNumberData(Destination) or IsPointerData(Destination)) and
    (IsNumberData(Source) or IsPointerData(Source))) then
    Exit;
  Item.Reset;
  if (Destination.ValueType.TypeKind = dstcFloat) or (Source.ValueType.TypeKind = dstcFloat) then
  begin
      if not SetupFloatArgument(Context, Destination, x64reg_Code0, nil) then
        Exit;
      if not SetupFloatArgument(Context, Source, x64reg_Code0, @Item.First) then
        Exit;
      if IsFloatType(Source.ValueType) then
        Item.Mnemonic := x64Library.FindInstruction('f.mul.f', Item.First, Item.Second)
      else
        Item.Mnemonic := x64Library.FindInstruction('f.mul.i', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
      if not SetupFloatArgument(Context, Destination, x64reg_Code0, @Item.First) then
        Exit;
      if IsFloatType(Destination.ValueType) then
        Item.Mnemonic := x64Library.FindInstruction('f.store.f.pop', Item.First, Item.Second)
      else
        Item.Mnemonic := x64Library.FindInstruction('f.store.i.pop', Item.First, Item.Second);
      if not AddCommand(Item) then
        Exit;
  end
  else
  begin
    if not SetupMemory(Context, Destination, Item.First, x64reg_Code1, 0) then
      Exit;
    if not SetupValue(Context, Source, Accumulator, x64reg_Code0, Item.First.SizeCode) then
      Exit;
    if IsSigned(Destination) then
      Item.Mnemonic := x64Library.FindInstruction('i.mul.s', Item.First, Item.Second)
    else
      Item.Mnemonic := x64Library.FindInstruction('i.mul.u', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.Second.Reset(x64atype_Register);
    Item.Second.SizeCode := Item.First.SizeCode;
    Item.Second.Reg.RegisterType := x64reg_Reg;
    Item.Second.Reg.Code := x64reg_Code0;
    Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  Result := True;
end;
{ @end $52BDFC }

{ @routine $52C0D0 TX64_Commands_AddRule_BitAnd }
function TX64_Commands.AddRule_BitAnd(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if not (IsVariable(Destination) and IsData(Source)) then
    Exit;
  Item.Reset;
  if not SetupMemory(Context, Destination, Item.First, x64reg_Code0, 0) then
    Exit;
  if not SetupValue(Context, Source, Item.Second, x64reg_Code1, Item.First.SizeCode) then
    Exit;
  Item.Mnemonic := x64Library.FindInstruction('and', Item.First, Item.Second);
  if AddCommand(Item) then
    Result := True;
end;
{ @end $52C0D0 }

{ @routine $52C178 TX64_Commands_AddRule_BitNot }
function TX64_Commands.AddRule_BitNot(Context: TDSProgram; Symbol: TDSVariable): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if IsVariable(Symbol) then
  begin
    Item.Reset;
    if SetupMemory(Context, Symbol, Item.First, x64reg_Code0, 0) then
    begin
      Item.Mnemonic := x64Library.FindInstruction('not', Item.First, Item.Second);
      if AddCommand(Item) then
        Result := True;
    end;
  end;
end;
{ @end $52C178 }

{ @routine $52C1F4 TX64_Commands_AddRule_BitOr }
function TX64_Commands.AddRule_BitOr(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if not (IsVariable(Destination) and IsData(Source)) then
    Exit;
  Item.Reset;
  if not SetupMemory(Context, Destination, Item.First, x64reg_Code0, 0) then
    Exit;
  if not SetupValue(Context, Source, Item.Second, x64reg_Code1, Item.First.SizeCode) then
    Exit;
  Item.Mnemonic := x64Library.FindInstruction('or', Item.First, Item.Second);
  if AddCommand(Item) then
    Result := True;
end;
{ @end $52C1F4 }

{ @routine $52C29C TX64_Commands_AddRule_BitShl }
function TX64_Commands.AddRule_BitShl(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if not (IsVariable(Destination) and IsData(Source) and IsIntegerType(Source.ValueType)) then
    Exit;
  if IsConst(Source) and (TDSConstant(Source).SavedValue = 0) then
  begin
    Result := True;
    Exit;
  end;
  Item.Reset;
  if SetupMemory(Context, Destination, Item.First, x64reg_Code0, 0) then
  begin
    if IsConst(Source) then
    begin
      if not IsIntegerData(Source) then
        Exit;
      if TDSConstant(Source).SavedValue = 1 then
      begin
        Item.Second.Reset(x64atype_None);
        Item.Mnemonic := x64Library.FindInstruction('shl.1', Item.First, Item.Second);
      end
      else
      begin
        if (TDSConstant(Source).IntegerValue < 0) or (TDSConstant(Source).IntegerValue > 255) then
          Exit;
        Item.Second.Reset(x64atype_Immediate);
        Item.Second.SizeCode := x64size_8;
        Item.Second.Immediate.SetSignedValue(TDSConstant(Source).IntegerValue);
        Item.Mnemonic := x64Library.FindInstruction('shl.c8', Item.First, Item.Second);
      end;
    end
    else
    begin
      if not SetupValue(Context, Source, Item.Second, x64reg_Code1, x64size_0) then
        Exit;
      Item.Second.Reset(x64atype_None);
      Item.Mnemonic := x64Library.FindInstruction('shl.cl', Item.First, Item.Second);
    end;
    if not AddCommand(Item) then
      Exit;
    Result := True;
  end;
end;
{ @end $52C29C }

{ @routine $52C4B0 TX64_Commands_AddRule_BitShr }
function TX64_Commands.AddRule_BitShr(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if not (IsVariable(Destination) and IsData(Source) and IsIntegerType(Source.ValueType)) then
    Exit;
  if IsConst(Source) and (TDSConstant(Source).SavedValue = 0) then
  begin
    Result := True;
    Exit;
  end;
  Item.Reset;
  if SetupMemory(Context, Destination, Item.First, x64reg_Code0, 0) then
  begin
    if IsConst(Source) then
    begin
      if not IsIntegerData(Source) then
        Exit;
      if TDSConstant(Source).SavedValue = 1 then
      begin
        Item.Second.Reset(x64atype_None);
        Item.Mnemonic := x64Library.FindInstruction('shr.1', Item.First, Item.Second);
      end
      else
      begin
        if (TDSConstant(Source).IntegerValue < 0) or (TDSConstant(Source).IntegerValue > 255) then
          Exit;
        Item.Second.Reset(x64atype_Immediate);
        Item.Second.SizeCode := x64size_8;
        Item.Second.Immediate.SetSignedValue(TDSConstant(Source).IntegerValue);
        Item.Mnemonic := x64Library.FindInstruction('shr.c8', Item.First, Item.Second);
      end;
    end
    else
    begin
      if not SetupValue(Context, Source, Item.Second, x64reg_Code1, x64size_0) then
        Exit;
      Item.Second.Reset(x64atype_None);
      Item.Mnemonic := x64Library.FindInstruction('shr.cl', Item.First, Item.Second);
    end;
    if not AddCommand(Item) then
      Exit;
    Result := True;
  end;
end;
{ @end $52C4B0 }

{ @routine $52C6C4 TX64_Commands_AddRule_BitXor }
function TX64_Commands.AddRule_BitXor(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if not (IsVariable(Destination) and IsData(Source)) then
    Exit;
  Item.Reset;
  if not SetupMemory(Context, Destination, Item.First, x64reg_Code0, 0) then
    Exit;
  if not SetupValue(Context, Source, Item.Second, x64reg_Code1, Item.First.SizeCode) then
    Exit;
  Item.Mnemonic := x64Library.FindInstruction('xor', Item.First, Item.Second);
  if AddCommand(Item) then
    Result := True;
end;
{ @end $52C6C4 }

{ @routine $52C76C TX64_Commands_AddRule_SetLabel }
function TX64_Commands.AddRule_SetLabel(Symbol: TDSLabel): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if (IsLabel(Symbol) or IsProgram(Symbol)) and Symbol.DoSet then
  begin
    Item.Reset;
    Item.Kind := x64cstate_Label;
    Item.First.Value := Symbol;
    if AddCommand(Item) then
      Result := True;
  end;
end;
{ @end $52C76C }

{ @routine $52C7C4 TX64_Commands_AddRule_Goto }
function TX64_Commands.AddRule_Goto(Context: TDSProgram; Target: TDSLabel): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if Target <> nil then
  begin
    Item.Reset;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Value := Target;
    Item.First.ValueKind := x64astate_AddressRelative;
    Item.Kind := x64cstate_Jump;
    Item.Mnemonic := x64Library.FindInstruction('jmp', Item.First, Item.Second);
    if AddCommand(Item) then
      Result := True;
  end;
end;
{ @end $52C7C4 }

{ @routine $52C838 TX64_Commands_AddRule_Cmp }
function TX64_Commands.AddRule_Cmp(Context: TDSProgram; Left, Right: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
  Value: TX64_Immediate;
  SizeCode: TX64_Size;
begin
  Result := False;
  if not ((IsNumberData(Left) and IsNumberData(Right)) or
    (IsBooleanData(Left) and IsBooleanData(Right)) or
    ((IsPointerData(Left) or IsIntegerData(Left)) and
     (IsPointerData(Right) or IsIntegerData(Right)))) then Exit;
  Item.Reset;
  if (Left.ValueType.TypeKind = dstcFloat) or (Right.ValueType.TypeKind = dstcFloat) then
  begin
    if not SetupFloatArgument(Context, Left, x64reg_Code0, nil) then
      Exit;
    if not SetupFloatArgument(Context, Right, x64reg_Code0, @Item.First) then
      Exit;
    if IsFloatType(Right.ValueType) then
      Item.Mnemonic := x64Library.FindInstruction('f.cmp.f.pop', Item.First, Item.Second)
    else
      Item.Mnemonic := x64Library.FindInstruction('f.cmp.i.pop', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.Reset;
    Item.Mnemonic := x64Library.FindInstruction('f.store.sw', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.Mnemonic := x64Library.FindInstruction('sahf', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end
  else
  begin
    if IsConst(Left) and IsConst(Right) then
    begin
      Value.SetSignedValue(TDSConstant(Left).IntegerValue);
      SizeCode := Value.MinSize(Left.ValueType.Signed);
      Value.SetSignedValue(TDSConstant(Right).IntegerValue);
      if Value.MinSize(Right.ValueType.Signed) > SizeCode then
        SizeCode := Value.MinSize(Right.ValueType.Signed);
    end
    else if IsConst(Left) then
    begin
      Value.SetSignedValue(TDSConstant(Left).IntegerValue);
      SizeCode := Value.MinSize(Left.ValueType.Signed);
      if TypeSize(Right) > SizeCode then
        SizeCode := TypeSize(Right);
    end
    else if IsConst(Right) then
    begin
      Value.SetSignedValue(TDSConstant(Right).IntegerValue);
      SizeCode := Value.MinSize(Right.ValueType.Signed);
      if TypeSize(Left) > SizeCode then
        SizeCode := TypeSize(Left);
    end
    else if Left.ValueType.GetSize > Right.ValueType.GetSize then
      SizeCode := TypeSize(Left)
    else
      SizeCode := TypeSize(Right);
    if IsConst(Left) or (TypeSize(Left) <> SizeCode) then
    begin
      if not SetupValue(Context, Left, Item.First, x64reg_Code0, SizeCode) then
        Exit;
    end
    else if not SetupMemory(Context, Left, Item.First, x64reg_Code0, 0) then
      Exit;
    if IsConst(Right) then
    begin
      if not SetupConstant(TDSConstant(Right), Item.Second, SizeCode) then
        Exit;
    end
    else if (Item.First.Kind <> x64atype_Memory) and (TypeSize(Right) = SizeCode) then
    begin
      if not SetupMemory(Context, Right, Item.Second, x64reg_Code1, 0) then
        Exit;
    end
    else if not SetupValue(Context, Right, Item.Second, x64reg_Code1, SizeCode) then
      Exit;
    Item.Mnemonic := x64Library.FindInstruction('cmp', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  Result := True;
end;
{ @end $52C838 }

{ @routine $52CC28 TX64_Commands_AddRule_CmpEqual }
function TX64_Commands.AddRule_CmpEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if Target = nil then
    Exit;
  if IsConst(Left) and not IsConst(Right) then
  begin
    if not AddRule_Cmp(Context, Right, Left) then
      Exit;
  end
  else if not AddRule_Cmp(Context, Left, Right) then
    Exit;
  Item.Reset;
  Item.First.Reset(x64atype_Immediate);
  Item.First.SizeCode := x64size_32;
  Item.First.Value := Target;
  Item.First.ValueKind := x64astate_AddressRelative;
  Item.Second.Reset(x64atype_None);
  Item.Kind := x64cstate_CondJump;
  Item.Mnemonic := x64Library.FindInstruction('je', Item.First, Item.Second);
  if AddCommand(Item) then
    Result := True;
end;
{ @end $52CC28 }

{ @routine $52CCF4 TX64_Commands_AddRule_CmpLess }
function TX64_Commands.AddRule_CmpLess(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if Target = nil then
    Exit;
  if IsConst(Left) and not IsConst(Right) then
  begin
    if not AddRule_CmpMoreEqual(Context, Right, Left, Target) then
      Exit;
  end
  else
  begin
    if not AddRule_Cmp(Context, Left, Right) then
      Exit;
    Item.Reset;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Value := Target;
    Item.First.ValueKind := x64astate_AddressRelative;
    Item.Second.Reset(x64atype_None);
    Item.Kind := x64cstate_CondJump;
    if (IsSigned(Left) or IsSigned(Right)) and
      not IsFloatData(Left) and not IsFloatData(Right) then
      Item.Mnemonic := x64Library.FindInstruction('jl', Item.First, Item.Second)
    else
      Item.Mnemonic := x64Library.FindInstruction('jb', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  Result := True;
end;
{ @end $52CCF4 }

{ @routine $52CE24 TX64_Commands_AddRule_CmpLessEqual }
function TX64_Commands.AddRule_CmpLessEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if Target = nil then
    Exit;
  if IsConst(Left) and not IsConst(Right) then
  begin
    if not AddRule_CmpMore(Context, Right, Left, Target) then
      Exit;
  end
  else
  begin
    if not AddRule_Cmp(Context, Left, Right) then
      Exit;
    Item.Reset;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Value := Target;
    Item.First.ValueKind := x64astate_AddressRelative;
    Item.Second.Reset(x64atype_None);
    Item.Kind := x64cstate_CondJump;
    if (IsSigned(Left) or IsSigned(Right)) and
      not IsFloatData(Left) and not IsFloatData(Right) then
      Item.Mnemonic := x64Library.FindInstruction('jle', Item.First, Item.Second)
    else
      Item.Mnemonic := x64Library.FindInstruction('jbe', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  Result := True;
end;
{ @end $52CE24 }

{ @routine $52CF54 TX64_Commands_AddRule_CmpMore }
function TX64_Commands.AddRule_CmpMore(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if Target = nil then
    Exit;
  if IsConst(Left) and not IsConst(Right) then
  begin
    if not AddRule_CmpLessEqual(Context, Right, Left, Target) then
      Exit;
  end
  else
  begin
    if not AddRule_Cmp(Context, Left, Right) then
      Exit;
    Item.Reset;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Value := Target;
    Item.First.ValueKind := x64astate_AddressRelative;
    Item.Second.Reset(x64atype_None);
    Item.Kind := x64cstate_CondJump;
    if (IsSigned(Left) or IsSigned(Right)) and
      not IsFloatData(Left) and not IsFloatData(Right) then
      Item.Mnemonic := x64Library.FindInstruction('jg', Item.First, Item.Second)
    else
      Item.Mnemonic := x64Library.FindInstruction('ja', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  Result := True;
end;
{ @end $52CF54 }

{ @routine $52D084 TX64_Commands_AddRule_CmpMoreEqual }
function TX64_Commands.AddRule_CmpMoreEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if Target = nil then
    Exit;
  if IsConst(Left) and not IsConst(Right) then
  begin
    if not AddRule_CmpLess(Context, Right, Left, Target) then
      Exit;
  end
  else
  begin
    if not AddRule_Cmp(Context, Left, Right) then
      Exit;
    Item.Reset;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Value := Target;
    Item.First.ValueKind := x64astate_AddressRelative;
    Item.Second.Reset(x64atype_None);
    Item.Kind := x64cstate_CondJump;
    if (IsSigned(Left) or IsSigned(Right)) and
      not IsFloatData(Left) and not IsFloatData(Right) then
      Item.Mnemonic := x64Library.FindInstruction('jge', Item.First, Item.Second)
    else
      Item.Mnemonic := x64Library.FindInstruction('jae', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  Result := True;
end;
{ @end $52D084 }

{ @routine $52D1B4 TX64_Commands_AddRule_CmpNotEqual }
function TX64_Commands.AddRule_CmpNotEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if Target = nil then
    Exit;
  if IsConst(Left) and not IsConst(Right) then
  begin
    if not AddRule_Cmp(Context, Right, Left) then
      Exit;
  end
  else if not AddRule_Cmp(Context, Left, Right) then
    Exit;
  Item.Reset;
  Item.First.Reset(x64atype_Immediate);
  Item.First.SizeCode := x64size_32;
  Item.First.Value := Target;
  Item.First.ValueKind := x64astate_AddressRelative;
  Item.Second.Reset(x64atype_None);
  Item.Kind := x64cstate_CondJump;
  Item.Mnemonic := x64Library.FindInstruction('jne', Item.First, Item.Second);
  if AddCommand(Item) then
    Result := True;
end;
{ @end $52D1B4 }

function TX64_Commands.Dbg_Nop: Boolean;
begin
  Result := True;
end;

{ @routine $52D280 TX64_Commands_AddRule_BlockBegin }
function TX64_Commands.AddRule_BlockBegin: Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  Item.Reset;
  Item.Kind := x64cstate_BlockBegin;
  if AddCommand(Item) then
  begin
    Inc(BlockDepth);
    Result := True;
  end;
end;
{ @end $52D280 }

{ @routine $52D2B4 TX64_Commands_AddRule_BlockEnd }
function TX64_Commands.AddRule_BlockEnd: Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if BlockDepth > 0 then
  begin
    Item.Reset;
    Item.Kind := x64cstate_BlockEnd;
    if AddCommand(Item) then
    begin
      Dec(BlockDepth);
      Result := True;
    end;
  end;
end;
{ @end $52D2B4 }

{ @routine $52D2F0 TX64_Commands_AddRule_CreateVariable }
function TX64_Commands.AddRule_CreateVariable(Symbol: TDSVariable): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if Symbol <> nil then
  begin
    Item.Reset;
    Item.Kind := x64cstate_NewVariable;
    Item.First.Value := Symbol;
    if AddCommand(Item) then
      Result := True;
  end;
end;
{ @end $52D2F0 }

{ @routine $52D32C TX64_Commands_AddRule_Clear }
function TX64_Commands.AddRule_Clear(Context: TDSProgram; Destination: TDSBaseDataObject): Boolean;
var
  Item, Temporary: TX64_Command;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or not (dsoSizeClose in Destination.ValueType.Flags) then
    Exit;
  Item.Reset;
  if Destination.ValueType.GetSize <= 4 then
  begin
    if not SetupMemory(Context, Destination, Item.First, x64reg_Code0, 0) then
      Exit;
    Temporary.Reset;
    Temporary.First.Reset(x64atype_Register);
    Temporary.First.Reg.RegisterType := x64reg_Reg;
    Temporary.First.Reg.Code := x64reg_Code1;
    Temporary.First.SizeCode := Item.First.SizeCode;
    Temporary.Second := Temporary.First;
    Temporary.Mnemonic := x64Library.FindInstruction('xor', Temporary.First, Temporary.Second);
    if not AddCommand(Temporary) then
      Exit;
    Item.Second := Temporary.First;
    Item.Mnemonic := x64Library.FindInstruction('mov.u', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end
  else
  begin
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Immediate.SetSignedValue(Destination.ValueType.GetSize);
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    if not SetupMemory(Context, Destination, Item.Second, x64reg_Code0, 0) then
      Exit;
    Item.First.Reset(x64atype_Register);
    Item.First.SizeCode := x64size_32;
    Item.First.Reg.RegisterType := x64reg_Reg;
    Item.First.Reg.Code := x64reg_Code0;
    Item.Mnemonic := x64Library.FindInstruction('lea', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.Second.Reset(x64atype_None);
    Item.Mnemonic := x64Library.FindInstruction('push', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
    Item.First.Reset(x64atype_Immediate);
    Item.First.SizeCode := x64size_32;
    Item.First.Immediate.SetSignedValue(TDSAddress(@_ZeroMemory));
    Item.First.ValueKind := x64astate_ImmToRelative;
    Item.Mnemonic := x64Library.FindInstruction('call', Item.First, Item.Second);
    if not AddCommand(Item) then
      Exit;
  end;
  Result := True;
end;
{ @end $52D32C }

{ @routine $52D598 TX64_Commands_AddRule_ChrToStrMove }
function TX64_Commands.AddRule_ChrToStrMove(Context: TDSProgram; Destination, Index, Value: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Index = nil) or (Value = nil) or
    not (dsoSizeClose in Destination.ValueType.Flags) then
    Exit;
  AddRule_Push(Context, Value, Value.ValueType, False);
  AddRule_Push(Context, Index, Index.ValueType, False);
  AddRule_Push(Context, Destination, Destination.ValueType, True);
  Item.Reset;
  Item.First.Reset(x64atype_Immediate);
  Item.First.SizeCode := x64size_32;
  Item.First.Immediate.SetSignedValue(TDSAddress(@_MoveChrToStr));
  Item.First.ValueKind := x64astate_ImmToRelative;
  Item.Mnemonic := x64Library.FindInstruction('call', Item.First, Item.Second);
  if AddCommand(Item) then
    Result := True;
end;
{ @end $52D598 }

{ @routine $52D684 TX64_Commands_AddRule_RuntimeErrorOutOfRange }
function TX64_Commands.AddRule_RuntimeErrorOutOfRange(Context: TDSProgram; Line, Column, ArrayName, Index: TDSBaseDataObject): Boolean;
var
  Item: TX64_Command;
begin
  Result := False;
  if (Context = nil) or (Line = nil) or (Column = nil) or (ArrayName = nil) or (Index = nil) then Exit;
  AddRule_Push(Context, Index, Index.ValueType, False);
  AddRule_Push(Context, ArrayName, ArrayName.ValueType, False);
  AddRule_Push(Context, Column, Column.ValueType, False);
  AddRule_Push(Context, Line, Line.ValueType, False);
  Item.Reset;
  Item.First.Reset(x64atype_Immediate);
  Item.First.SizeCode := x64size_32;
  Item.First.Immediate.SetSignedValue(TDSAddress(@_RuntimeErrorOutOfRange));
  Item.First.ValueKind := x64astate_ImmToRelative;
  Item.Mnemonic := x64Library.FindInstruction('call', Item.First, Item.Second);
  if AddCommand(Item) then
    Result := True;
end;
{ @end $52D684 }


// @unit-initialization $52D7B0
// @unit-finalization $52D780
initialization
finalization
end.
