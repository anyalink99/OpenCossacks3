unit x64_Library;

interface

uses x64_Types, dsCommon, x64_Argument, x64_Prefixes, x64_ModRM;

type
  TX64_LibMnemonics = class;
  TX64_Mnemonic = class(TObject) // @size $1C
  public
    Parent: TX64_LibMnemonics; // @offset $04
    ModRM: TX64_ModRM_Type; // @offset $08
    Prefixes: TX64_Prefixes; // @offset $09
    EscapeByte: Byte; // @offset $0B
    Opcode: Byte; // @offset $0C
    FirstOperand: TX64_ArgInfo; // @offset $0D
    SecondOperand: TX64_ArgInfo; // @offset $13
    constructor Create(AParent: TX64_LibMnemonics); virtual; // @addr $5221F0 @slot $00
    destructor Destroy; override; // @addr $522228
    function Setup(const Description: AnsiString): Boolean; // @addr $522250
  end;

  TX64_LibMnemonics = class(TObject) // @size $0C
  public
    Name: AnsiString; // @offset $04
    Encodings: TDSList; // @offset $08
    constructor Create(const AName: AnsiString); virtual; // @addr $522108 @slot $00
    destructor Destroy; override; // @addr $522154
    function AddMnemonic(const Description: AnsiString): TX64_Mnemonic; // @addr $522184
    function AddMnemonicRetSelf(const Description: AnsiString): TX64_LibMnemonics; // @addr $5221C8
    function GetCount: Integer; // @addr $5221D4
    function GetItemByIndex(Index: Integer): TX64_Mnemonic; // @addr $5221DC
  end;

  TX64_Library = class(TObject) // @size $08
  public
    Mnemonics: TDSList; // @offset $04
    constructor Create; virtual; // @addr $52250C @slot $00
    destructor Destroy; override; // @addr $522548
    function GetLibMnemonicByIndex(Index: Integer): TX64_LibMnemonics; // @addr $522578
    function GetLibMnemonicByName(const Name: AnsiString): TX64_LibMnemonics; // @addr $52258C
    function GetLibMnemonicsCount: Integer; // @addr $5225CC
    function AddNewLibMnem(const Name: AnsiString): TX64_LibMnemonics; // @addr $5225D4
    function FindInstruction(const Name: AnsiString;
      const First, Second: TX64_Argument): TX64_Mnemonic; // @addr $52260C
  end;

function x64Library: TX64_Library; // @addr $522100

implementation

uses SysUtils, x64_Tokenizer, x64_Registers;

var
  LibraryInstance: TX64_Library; // @addr $902FD8

{ @routine $522100 x64Library }
function x64Library: TX64_Library;
begin
  Result := LibraryInstance;
end;
{ @end $522100 }

{ @routine $522108 TX64_LibMnemonics_Create }
constructor TX64_LibMnemonics.Create(const AName: AnsiString);
begin
  Name := AName;
  Encodings := TDSList.Create;
end;
{ @end $522108 }

{ @routine $522154 TX64_LibMnemonics_Destroy }
destructor TX64_LibMnemonics.Destroy;
begin
  Encodings.CleanFree;
  inherited Destroy;
end;
{ @end $522154 }

{ @routine $522184 TX64_LibMnemonics_AddMnemonic }
function TX64_LibMnemonics.AddMnemonic(const Description: AnsiString): TX64_Mnemonic;
var
  Item: TX64_Mnemonic;
begin
  Item := TX64_Mnemonic.Create(Self);
  if not Item.Setup(Description) then
    FreeAndNil(Item)
  else
    Encodings.Add(Item);
  Result := Item;
end;
{ @end $522184 }

{ @routine $5221C8 TX64_LibMnemonics_AddMnemonicRetSelf }
function TX64_LibMnemonics.AddMnemonicRetSelf(const Description: AnsiString): TX64_LibMnemonics;
begin
  Result := Self;
  Self.AddMnemonic(Description);
end;
{ @end $5221C8 }

{ @routine $5221D4 TX64_LibMnemonics_GetCount }
function TX64_LibMnemonics.GetCount: Integer;
begin
  Result := Encodings.Count;
end;
{ @end $5221D4 }

{ @routine $5221DC TX64_LibMnemonics_GetItemByIndex }
function TX64_LibMnemonics.GetItemByIndex(Index: Integer): TX64_Mnemonic;
begin
  Result := TX64_Mnemonic(Encodings.Get(Index));
end;
{ @end $5221DC }

{ @routine $5221F0 TX64_Mnemonic_Create }
constructor TX64_Mnemonic.Create(AParent: TX64_LibMnemonics);
begin
  Parent := AParent;
  inherited Create;
end;
{ @end $5221F0 }

{ @routine $522228 TX64_Mnemonic_Destroy }
destructor TX64_Mnemonic.Destroy;
begin
  inherited Destroy;
end;
{ @end $522228 }

{ @routine $522250 TX64_Mnemonic_Setup }
function TX64_Mnemonic.Setup(const Description: AnsiString): Boolean;
var
  Tokenizer: TX64_Tokenizer;
  CodeValue: Integer;
begin
  Result := False;
  Tokenizer := TX64_Tokenizer.Create;
  Tokenizer.Start(Description);
  Tokenizer.Execute;
  while not Tokenizer.TestExecute(ttEOF) do
  begin
    if Tokenizer.TestExecute('args') then
    begin
      if not Tokenizer.TestExecute(ttDlmColon) then
        Break;
      if Tokenizer.TestExecute(ttKeyword) then
      begin
        FirstOperand.Kind := Tokenizer.PriorToken.GetArgument^.Kind;
        FirstOperand.SizeCode := Tokenizer.PriorToken.GetArgument^.SizeCode;
        if FirstOperand.Kind = x64atype_Register then
        begin
          FirstOperand.RegisterType := Tokenizer.PriorToken.GetArgument^.RegisterType;
          FirstOperand.Registers := Tokenizer.PriorToken.GetArgument^.Registers;
          if (FirstOperand.RegisterType = x64reg_None) or
            (FirstOperand.Registers = []) then
            Break;
        end;
        if Tokenizer.TestExecute(ttDlmComma) then
        begin
          if not Tokenizer.TestExecute(ttKeyword) then
            Break;
          SecondOperand.Kind := Tokenizer.PriorToken.GetArgument^.Kind;
          SecondOperand.SizeCode := Tokenizer.PriorToken.GetArgument^.SizeCode;
          if SecondOperand.Kind = x64atype_Register then
          begin
            SecondOperand.RegisterType := Tokenizer.PriorToken.GetArgument^.RegisterType;
            SecondOperand.Registers := Tokenizer.PriorToken.GetArgument^.Registers;
            if (SecondOperand.RegisterType = x64reg_None) or
              (SecondOperand.Registers = []) then
              Break;
          end;
        end;
      end;
    end;
    if Tokenizer.TestExecute('code') then
    begin
      if not Tokenizer.TestExecute(ttDlmColon) then
        Break;
      if not Tokenizer.TestExecute(ttInteger) then
        Break;
      CodeValue := Tokenizer.PriorToken.IntValue;
      if (CodeValue < 0) or (CodeValue > $FFFF) then
        Break;
      Opcode := Byte(CodeValue and $FF);
      if CodeValue > $FF then
        EscapeByte := Byte((CodeValue shr 8) and $FF);
    end
    else Break;
    if Tokenizer.TestExecute('prefix') then
    begin
      if not Tokenizer.TestExecute(ttDlmColon) then
        Break;
      while True do
        if Tokenizer.TestExecute('prAddress') then
          Include(Prefixes, x64pref_AddrSize)
        else if Tokenizer.TestExecute('prOperand') then
          Include(Prefixes, x64pref_OperSize)
        else
          Break;
    end;
    if Tokenizer.TestExecute('modrm') then
    begin
      if not Tokenizer.TestExecute(ttDlmColon) then
        Break;
      if Tokenizer.TestExecute(ttString) then
      begin
        if Tokenizer.PriorToken.Text <> '' then
        begin
          ModRM := Tokenizer.PriorToken.GetAsModRM;
          if ModRM = x64modrm_TypeNone then
            Break;
        end;
      end;
    end;
    Result := True;
    Break;
  end;
  Tokenizer.Free;
end;
{ @end $522250 }

{ @routine $52250C TX64_Library_Create }
constructor TX64_Library.Create;
begin
  Mnemonics := TDSList.Create;
end;
{ @end $52250C }

{ @routine $522548 TX64_Library_Destroy }
destructor TX64_Library.Destroy;
begin
  Mnemonics.CleanFree;
  inherited Destroy;
end;
{ @end $522548 }

{ @routine $522578 TX64_Library_GetLibMnemonicByIndex }
function TX64_Library.GetLibMnemonicByIndex(Index: Integer): TX64_LibMnemonics;
begin
  Result := TX64_LibMnemonics(Mnemonics.Get(Index));
end;
{ @end $522578 }

{ @routine $52258C TX64_Library_GetLibMnemonicByName }
function TX64_Library.GetLibMnemonicByName(const Name: AnsiString): TX64_LibMnemonics;
var
  Index: Integer;
begin
  for Index := GetLibMnemonicsCount - 1 downto 0 do
  begin
    Result := GetLibMnemonicByIndex(Index);
    if SameText(Result.Name, Name) then
      Exit;
  end;
  Result := nil;
end;
{ @end $52258C }

{ @routine $5225CC TX64_Library_GetLibMnemonicsCount }
function TX64_Library.GetLibMnemonicsCount: Integer;
begin
  Result := Mnemonics.Count;
end;
{ @end $5225CC }

{ @routine $5225D4 TX64_Library_AddNewLibMnem }
function TX64_Library.AddNewLibMnem(const Name: AnsiString): TX64_LibMnemonics;
begin
  Result := GetLibMnemonicByName(Name);
  if Result = nil then
  begin
    Result := TX64_LibMnemonics.Create(Name);
    Mnemonics.Add(Result);
  end;
end;
{ @end $5225D4 }

{ @routine $52260C TX64_Library_FindInstruction }
function TX64_Library.FindInstruction(const Name: AnsiString;
  const First, Second: TX64_Argument): TX64_Mnemonic;
var
  Index: Integer;
  List: TX64_LibMnemonics;
  OperandKind: TX64_ArgumentType;
begin
  Result := nil;
  List := AddNewLibMnem(Name);
  if List = nil then Exit;
  for Index := 0 to List.GetCount - 1 do
  begin
    Result := List.GetItemByIndex(Index);
    OperandKind := Result.FirstOperand.Kind;
    if OperandKind = First.Kind then
      if (OperandKind = x64atype_None) or (Result.FirstOperand.SizeCode = First.SizeCode) then
      begin
        OperandKind := Result.SecondOperand.Kind;
        if OperandKind = Second.Kind then
          if (OperandKind = x64atype_None) or (Result.SecondOperand.SizeCode = Second.SizeCode) then
            Exit;
      end;
  end;
  Result := nil;
end;
{ @end $52260C }

// @unit-initialization $5226C8
// @unit-finalization $52268C
initialization
  LibraryInstance := TX64_Library.Create;
  LibraryInstance.AddNewLibMnem('mov.s')
    .AddMnemonicRetSelf('args: gr_8,  gr_8   code: $8A   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_8,   m_8   code: $8A   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_8,   c_8   code: $B0   prefix:      modRM:"/+"')
    .AddMnemonicRetSelf('args:  m_8,  gr_8   code: $88   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_8,   c_8   code: $C6   prefix:      modRM:"/0"')
    .AddMnemonicRetSelf('args: gr_16, gr_16  code: $8B   prefix: prOperand  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  m_16  code: $8B   prefix: prOperand  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  c_16  code: $B8   prefix: prOperand  modRM:"/+"')
    .AddMnemonicRetSelf('args:  m_16, gr_16  code: $89   prefix: prOperand  modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_16,  c_16  code: $C7   prefix: prOperand  modRM:"/0"')
    .AddMnemonicRetSelf('args: gr_32, gr_32  code: $8B   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  m_32  code: $8B   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  c_32  code: $B8   prefix:      modRM:"/+"')
    .AddMnemonicRetSelf('args:  m_32, gr_32  code: $89   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_32,  c_32  code: $C7   prefix:      modRM:"/0"')
    .AddMnemonicRetSelf('args: gr_16, gr_8   code: $0FBE prefix: prOperand  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  m_8   code: $0FBE prefix: prOperand  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32, gr_8   code: $0FBE prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  m_8   code: $0FBE prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32, gr_16  code: $0FBF prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  m_16  code: $0FBF prefix:      modRM:"/r"');
  LibraryInstance.AddNewLibMnem('mov.u')
    .AddMnemonicRetSelf('args: gr_8,  gr_8   code: $8A   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_8,   m_8   code: $8A   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_8,   c_8   code: $B0   prefix:      modRM:"/+"')
    .AddMnemonicRetSelf('args:  m_8,  gr_8   code: $88   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_8,   c_8   code: $C6   prefix:      modRM:"/0"')
    .AddMnemonicRetSelf('args: gr_16, gr_16  code: $8B   prefix: prOperand  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  m_16  code: $8B   prefix: prOperand  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  c_16  code: $B8   prefix: prOperand  modRM:"/+"')
    .AddMnemonicRetSelf('args:  m_16, gr_16  code: $89   prefix: prOperand  modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_16,  c_16  code: $C7   prefix: prOperand  modRM:"/0"')
    .AddMnemonicRetSelf('args: gr_32, gr_32  code: $8B   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  m_32  code: $8B   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  c_32  code: $B8   prefix:      modRM:"/+"')
    .AddMnemonicRetSelf('args:  m_32, gr_32  code: $89   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_32,  c_32  code: $C7   prefix:      modRM:"/0"')
    .AddMnemonicRetSelf('args: gr_16, gr_8   code: $0FB6 prefix: prOperand  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  m_8   code: $0FB6 prefix: prOperand  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32, gr_8   code: $0FB6 prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  m_8   code: $0FB6 prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32, gr_16  code: $0FB7 prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  m_16  code: $0FB7 prefix:      modRM:"/r"');
  LibraryInstance.AddNewLibMnem('nop')
    .AddMnemonicRetSelf('code: $90');
  LibraryInstance.AddNewLibMnem('push')
    .AddMnemonicRetSelf('args:  c_8   code: $6A prefix:      modRM:')
    .AddMnemonicRetSelf('args:  m_16  code: $FF prefix: prOperand  modRM:"/6"')
    .AddMnemonicRetSelf('args: gr_16  code: $50 prefix: prOperand  modRM:"/+"')
    .AddMnemonicRetSelf('args:  c_16  code: $68 prefix: prOperand  modRM:')
    .AddMnemonicRetSelf('args:  m_32  code: $FF prefix:      modRM:"/6"')
    .AddMnemonicRetSelf('args: gr_32  code: $50 prefix:      modRM:"/+"')
    .AddMnemonicRetSelf('args:  c_32  code: $68 prefix:      modRM:');
  LibraryInstance.AddNewLibMnem('pop')
    .AddMnemonicRetSelf('args:  m_16  code: $8F prefix: prOperand  modRM:"/0"')
    .AddMnemonicRetSelf('args: gr_16  code: $58 prefix: prOperand  modRM:"/+"')
    .AddMnemonicRetSelf('args:  m_32  code: $8F prefix:      modRM:"/0"')
    .AddMnemonicRetSelf('args: gr_32  code: $58 prefix:      modRM:"/+"');
  LibraryInstance.AddNewLibMnem('lea')
    .AddMnemonicRetSelf('args: gr_16,  m_16  code: $8D prefix: prOperand  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  m_32  code: $8D prefix:      modRM:"/r"');
  LibraryInstance.AddNewLibMnem('i.add')
    .AddMnemonicRetSelf('args: gr_8,  gr_8   code: $02 prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_8,   m_8   code: $02 prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_8,   c_8   code: $80 prefix:     modRM:"/0"')
    .AddMnemonicRetSelf('args:  m_8,   c_8   code: $80 prefix:     modRM:"/0"')
    .AddMnemonicRetSelf('args:  m_8,  gr_8   code: $00 prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16, gr_16  code: $03 prefix: prOperand modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  m_16  code: $03 prefix: prOperand modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  c_16  code: $81 prefix: prOperand modRM:"/0"')
    .AddMnemonicRetSelf('args:  m_16,  c_16  code: $81 prefix: prOperand modRM:"/0"')
    .AddMnemonicRetSelf('args:  m_16, gr_16  code: $01 prefix: prOperand modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32, gr_32  code: $03 prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  m_32  code: $03 prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  c_32  code: $81 prefix:     modRM:"/0"')
    .AddMnemonicRetSelf('args:  m_32,  c_32  code: $81 prefix:     modRM:"/0"')
    .AddMnemonicRetSelf('args:  m_32, gr_32  code: $01 prefix:     modRM:"/r"');
  LibraryInstance.AddNewLibMnem('i.sub')
    .AddMnemonicRetSelf('args: gr_8,  gr_8   code: $2A prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_8,   m_8   code: $2A prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_8,   c_8   code: $80 prefix:     modRM:"/5"')
    .AddMnemonicRetSelf('args:  m_8,   c_8   code: $80 prefix:     modRM:"/5"')
    .AddMnemonicRetSelf('args:  m_8,  gr_8   code: $28 prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16, gr_16  code: $2B prefix: prOperand modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  m_16  code: $2B prefix: prOperand modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  c_16  code: $81 prefix: prOperand modRM:"/5"')
    .AddMnemonicRetSelf('args:  m_16,  c_16  code: $81 prefix: prOperand modRM:"/5"')
    .AddMnemonicRetSelf('args:  m_16, gr_16  code: $29 prefix: prOperand modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32, gr_32  code: $2B prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  m_32  code: $2B prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  c_32  code: $81 prefix:     modRM:"/5"')
    .AddMnemonicRetSelf('args:  m_32,  c_32  code: $81 prefix:     modRM:"/5"')
    .AddMnemonicRetSelf('args:  m_32, gr_32  code: $29 prefix:     modRM:"/r"');
  LibraryInstance.AddNewLibMnem('i.mul.u')
    .AddMnemonicRetSelf('args: gr_8   code: $F6 prefix:     modRM:"/4"')
    .AddMnemonicRetSelf('args:  m_8   code: $F6 prefix:     modRM:"/4"')
    .AddMnemonicRetSelf('args: gr_16  code: $F7 prefix: prOperand modRM:"/4"')
    .AddMnemonicRetSelf('args:  m_16  code: $F7 prefix: prOperand modRM:"/4"')
    .AddMnemonicRetSelf('args: gr_32  code: $F7 prefix:     modRM:"/4"')
    .AddMnemonicRetSelf('args:  m_32  code: $F7 prefix:     modRM:"/4"');
  LibraryInstance.AddNewLibMnem('i.mul.s')
    .AddMnemonicRetSelf('args: gr_8           code: $F6   prefix:     modRM:"/5"')
    .AddMnemonicRetSelf('args:  m_8           code: $F6   prefix:     modRM:"/5"')
    .AddMnemonicRetSelf('args: gr_16          code: $F7   prefix: prOperand modRM:"/5"')
    .AddMnemonicRetSelf('args:  m_16          code: $F7   prefix: prOperand modRM:"/5"')
    .AddMnemonicRetSelf('args: gr_16,  gr_16  code: $0FAF prefix: prOperand modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,   m_16  code: $0FAF prefix: prOperand modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,   c_16  code: $69   prefix: prOperand modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32          code: $F7   prefix:     modRM:"/5"')
    .AddMnemonicRetSelf('args:  m_32          code: $F7   prefix:     modRM:"/5"')
    .AddMnemonicRetSelf('args: gr_32,  gr_32  code: $0FAF prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,   m_32  code: $0FAF prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,   c_32  code: $69   prefix:     modRM:"/r"');
  LibraryInstance.AddNewLibMnem('i.div.u')
    .AddMnemonicRetSelf('args: gr_8   code: $F6 prefix:     modRM:"/6"')
    .AddMnemonicRetSelf('args:  m_8   code: $F6 prefix:     modRM:"/6"')
    .AddMnemonicRetSelf('args: gr_16  code: $F7 prefix: prOperand modRM:"/6"')
    .AddMnemonicRetSelf('args:  m_16  code: $F7 prefix: prOperand modRM:"/6"')
    .AddMnemonicRetSelf('args: gr_32  code: $F7 prefix:     modRM:"/6"')
    .AddMnemonicRetSelf('args:  m_32  code: $F7 prefix:     modRM:"/6"');
  LibraryInstance.AddNewLibMnem('i.div.s')
    .AddMnemonicRetSelf('args: gr_8   code: $F6 prefix:     modRM:"/7"')
    .AddMnemonicRetSelf('args:  m_8   code: $F6 prefix:     modRM:"/7"')
    .AddMnemonicRetSelf('args: gr_16  code: $F7 prefix: prOperand modRM:"/7"')
    .AddMnemonicRetSelf('args:  m_16  code: $F7 prefix: prOperand modRM:"/7"')
    .AddMnemonicRetSelf('args: gr_32  code: $F7 prefix:     modRM:"/7"')
    .AddMnemonicRetSelf('args:  m_32  code: $F7 prefix:     modRM:"/7"');
  LibraryInstance.AddNewLibMnem('i.extend.s')
    .AddMnemonicRetSelf('args:  ax  code: $98')
    .AddMnemonicRetSelf('args: eax  code: $99');
  LibraryInstance.AddNewLibMnem('int3')
    .AddMnemonicRetSelf('code: $CC prefix: modRM:');
  LibraryInstance.AddNewLibMnem('ret')
    .AddMnemonicRetSelf('args:  c_16   code: $C2 prefix: modRM:')
    .AddMnemonicRetSelf('args:         code: $C3 prefix: modRM:');
  LibraryInstance.AddNewLibMnem('call')
    .AddMnemonicRetSelf('args:  c_16   code: $E8 prefix: prOperand  modRM:')
    .AddMnemonicRetSelf('args:  c_32   code: $E8 prefix:      modRM:')
    .AddMnemonicRetSelf('args: gr_32   code: $FF prefix:      modRM:"/2"')
    .AddMnemonicRetSelf('args:  m_32   code: $FF prefix:      modRM:"/2"');
  LibraryInstance.AddNewLibMnem('jmp')
    .AddMnemonicRetSelf('args:  c_8   code: $EB prefix:      modRM:')
    .AddMnemonicRetSelf('args:  m_16  code: $FF prefix: prAddress  modRM:"/4"')
    .AddMnemonicRetSelf('args: gr_16  code: $FF prefix: prAddress  modRM:"/4"')
    .AddMnemonicRetSelf('args:  c_16  code: $E9 prefix: prAddress  modRM:')
    .AddMnemonicRetSelf('args:  m_32  code: $FF prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args: gr_32  code: $FF prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:  c_32  code: $E9 prefix:      modRM:');
  LibraryInstance.AddNewLibMnem('cmp')
    .AddMnemonicRetSelf('args:  m_8,  gr_8   code: $38 prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_8,   c_8   code: $80 prefix:     modRM:"/7"')
    .AddMnemonicRetSelf('args: gr_8,  gr_8   code: $38 prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_8,   m_8   code: $3A prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_8,   c_8   code: $80 prefix:     modRM:"/7"')
    .AddMnemonicRetSelf('args:  m_16,  c_8   code: $83 prefix: prOperand modRM:"/7"')
    .AddMnemonicRetSelf('args:  m_16,  c_16  code: $81 prefix: prOperand modRM:"/7"')
    .AddMnemonicRetSelf('args:  m_16, gr_16  code: $39 prefix: prOperand modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  c_8   code: $83 prefix: prOperand modRM:"/7"')
    .AddMnemonicRetSelf('args: gr_16,  c_16  code: $81 prefix: prOperand modRM:"/7"')
    .AddMnemonicRetSelf('args: gr_16,  m_16  code: $3B prefix: prOperand modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16, gr_16  code: $39 prefix: prOperand modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_32, gr_32  code: $39 prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_32,  c_8   code: $83 prefix:     modRM:"/7"')
    .AddMnemonicRetSelf('args:  m_32,  c_32  code: $81 prefix:     modRM:"/7"')
    .AddMnemonicRetSelf('args: gr_32,  c_8   code: $83 prefix:     modRM:"/7"')
    .AddMnemonicRetSelf('args: gr_32,  c_32  code: $81 prefix:     modRM:"/7"')
    .AddMnemonicRetSelf('args: gr_32,  m_32  code: $3B prefix:     modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32, gr_32  code: $39 prefix:     modRM:"/r"');
  LibraryInstance.AddNewLibMnem('sahf')
    .AddMnemonicRetSelf('code: $9E');
  LibraryInstance.AddNewLibMnem('je')
    .AddMnemonicRetSelf('args:  c_8   code: $74   prefix:      modRM:')
    .AddMnemonicRetSelf('args:  c_16  code: $0F84 prefix: prAddress  modRM:')
    .AddMnemonicRetSelf('args:  c_32  code: $0F84 prefix:      modRM:');
  LibraryInstance.AddNewLibMnem('jne')
    .AddMnemonicRetSelf('args:  c_8   code: $75   prefix:      modRM:')
    .AddMnemonicRetSelf('args:  c_16  code: $0F85 prefix: prAddress  modRM:')
    .AddMnemonicRetSelf('args:  c_32  code: $0F85 prefix:      modRM:');
  LibraryInstance.AddNewLibMnem('jle')
    .AddMnemonicRetSelf('args:  c_8   code: $7E   prefix:      modRM:')
    .AddMnemonicRetSelf('args:  c_16  code: $0F8E prefix: prAddress  modRM:')
    .AddMnemonicRetSelf('args:  c_32  code: $0F8E prefix:      modRM:');
  LibraryInstance.AddNewLibMnem('jbe')
    .AddMnemonicRetSelf('args:  c_8   code: $76   prefix:      modRM:')
    .AddMnemonicRetSelf('args:  c_16  code: $0F86 prefix: prAddress  modRM:')
    .AddMnemonicRetSelf('args:  c_32  code: $0F86 prefix:      modRM:');
  LibraryInstance.AddNewLibMnem('jl')
    .AddMnemonicRetSelf('args:  c_8   code: $7C   prefix:      modRM:')
    .AddMnemonicRetSelf('args:  c_16  code: $0F8C prefix: prAddress  modRM:')
    .AddMnemonicRetSelf('args:  c_32  code: $0F8C prefix:      modRM:');
  LibraryInstance.AddNewLibMnem('jb')
    .AddMnemonicRetSelf('args:  c_8   code: $72   prefix:      modRM:')
    .AddMnemonicRetSelf('args:  c_16  code: $0F82 prefix: prAddress  modRM:')
    .AddMnemonicRetSelf('args:  c_32  code: $0F82 prefix:      modRM:');
  LibraryInstance.AddNewLibMnem('jge')
    .AddMnemonicRetSelf('args:  c_8   code: $7D   prefix:      modRM:')
    .AddMnemonicRetSelf('args:  c_16  code: $0F8D prefix: prAddress  modRM:')
    .AddMnemonicRetSelf('args:  c_32  code: $0F8D prefix:      modRM:');
  LibraryInstance.AddNewLibMnem('jae')
    .AddMnemonicRetSelf('args:  c_8   code: $73   prefix:      modRM:')
    .AddMnemonicRetSelf('args:  c_16  code: $0F83 prefix: prAddress  modRM:')
    .AddMnemonicRetSelf('args:  c_32  code: $0F83 prefix:      modRM:');
  LibraryInstance.AddNewLibMnem('jg')
    .AddMnemonicRetSelf('args:  c_8   code: $7F   prefix:      modRM:')
    .AddMnemonicRetSelf('args:  c_16  code: $0F8F prefix: prAddress  modRM:')
    .AddMnemonicRetSelf('args:  c_32  code: $0F8F prefix:      modRM:');
  LibraryInstance.AddNewLibMnem('ja')
    .AddMnemonicRetSelf('args:  c_8   code: $77   prefix:      modRM:')
    .AddMnemonicRetSelf('args:  c_16  code: $0F87 prefix: prAddress  modRM:')
    .AddMnemonicRetSelf('args:  c_32  code: $0F87 prefix:      modRM:');
  LibraryInstance.AddNewLibMnem('not')
    .AddMnemonicRetSelf('args:  gr_8   code: $F6   prefix:      modRM:"/2"')
    .AddMnemonicRetSelf('args:   m_8   code: $F6   prefix:      modRM:"/2"')
    .AddMnemonicRetSelf('args: gr_16   code: $F7   prefix: prAddress  modRM:"/2"')
    .AddMnemonicRetSelf('args:  m_16   code: $F7   prefix: prAddress  modRM:"/2"')
    .AddMnemonicRetSelf('args: gr_32   code: $F7   prefix:      modRM:"/2"')
    .AddMnemonicRetSelf('args:  m_32   code: $F7   prefix:      modRM:"/2"')
    .AddMnemonicRetSelf('args: gr_64   code: $F7   prefix:      modRM:"/2"')
    .AddMnemonicRetSelf('args:  m_64   code: $F7   prefix:      modRM:"/2"');
  LibraryInstance.AddNewLibMnem('and')
    .AddMnemonicRetSelf('args:   al,    c_8   code: $24   prefix:      modRM:""')
    .AddMnemonicRetSelf('args:   ax,   c_16   code: $25   prefix: prAddress  modRM:""')
    .AddMnemonicRetSelf('args:  eax,   c_32   code: $25   prefix:      modRM:""')
    .AddMnemonicRetSelf('args:  gr_8,   c_8   code: $80   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args: gr_16,  c_16   code: $81   prefix: prAddress  modRM:"/4"')
    .AddMnemonicRetSelf('args: gr_32,  c_32   code: $81   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:   m_8,   c_8   code: $80   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:  m_16,  c_16   code: $81   prefix: prAddress  modRM:"/4"')
    .AddMnemonicRetSelf('args:  m_32,  c_32   code: $81   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args: gr_16,   c_8   code: $83   prefix: prAddress  modRM:"/4"')
    .AddMnemonicRetSelf('args: gr_32,   c_8   code: $83   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:  m_16,   c_8   code: $83   prefix: prAddress  modRM:"/4"')
    .AddMnemonicRetSelf('args:  m_32,   c_8   code: $83   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:  gr_8,  gr_8   code: $20   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16, gr_16   code: $21   prefix: prAddress  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32, gr_32   code: $21   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:   m_8,  gr_8   code: $20   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_16, gr_16   code: $21   prefix: prAddress  modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_32, gr_32   code: $21   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:  gr_8,   m_8   code: $22   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  m_16   code: $23   prefix: prAddress  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  m_32   code: $23   prefix:      modRM:"/r"');
  LibraryInstance.AddNewLibMnem('or')
    .AddMnemonicRetSelf('args:   al,    c_8   code: $0C   prefix:      modRM:""')
    .AddMnemonicRetSelf('args:   ax,   c_16   code: $0D   prefix: prAddress  modRM:""')
    .AddMnemonicRetSelf('args:  eax,   c_32   code: $0D   prefix:      modRM:""')
    .AddMnemonicRetSelf('args:  gr_8,   c_8   code: $80   prefix:      modRM:"/1"')
    .AddMnemonicRetSelf('args: gr_16,  c_16   code: $81   prefix: prAddress  modRM:"/1"')
    .AddMnemonicRetSelf('args: gr_32,  c_32   code: $81   prefix:      modRM:"/1"')
    .AddMnemonicRetSelf('args:   m_8,   c_8   code: $80   prefix:      modRM:"/1"')
    .AddMnemonicRetSelf('args:  m_16,  c_16   code: $81   prefix: prAddress  modRM:"/1"')
    .AddMnemonicRetSelf('args:  m_32,  c_32   code: $81   prefix:      modRM:"/1"')
    .AddMnemonicRetSelf('args: gr_16,   c_8   code: $83   prefix: prAddress  modRM:"/1"')
    .AddMnemonicRetSelf('args: gr_32,   c_8   code: $83   prefix:      modRM:"/1"')
    .AddMnemonicRetSelf('args:  m_16,   c_8   code: $83   prefix: prAddress  modRM:"/1"')
    .AddMnemonicRetSelf('args:  m_32,   c_8   code: $83   prefix:      modRM:"/1"')
    .AddMnemonicRetSelf('args:  gr_8,  gr_8   code: $08   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16, gr_16   code: $09   prefix: prAddress  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32, gr_32   code: $09   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:   m_8,  gr_8   code: $08   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_16, gr_16   code: $09   prefix: prAddress  modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_32, gr_32   code: $09   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:  gr_8,   m_8   code: $0A   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  m_16   code: $0B   prefix: prAddress  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  m_32   code: $0B   prefix:      modRM:"/r"');
  LibraryInstance.AddNewLibMnem('xor')
    .AddMnemonicRetSelf('args:   al,    c_8   code: $34   prefix:      modRM:""')
    .AddMnemonicRetSelf('args:   ax,   c_16   code: $35   prefix: prAddress  modRM:""')
    .AddMnemonicRetSelf('args:  eax,   c_32   code: $35   prefix:      modRM:""')
    .AddMnemonicRetSelf('args:  gr_8,   c_8   code: $80   prefix:      modRM:"/6"')
    .AddMnemonicRetSelf('args: gr_16,  c_16   code: $81   prefix: prAddress  modRM:"/6"')
    .AddMnemonicRetSelf('args: gr_32,  c_32   code: $81   prefix:      modRM:"/6"')
    .AddMnemonicRetSelf('args:   m_8,   c_8   code: $80   prefix:      modRM:"/6"')
    .AddMnemonicRetSelf('args:  m_16,  c_16   code: $81   prefix: prAddress  modRM:"/6"')
    .AddMnemonicRetSelf('args:  m_32,  c_32   code: $81   prefix:      modRM:"/6"')
    .AddMnemonicRetSelf('args: gr_16,   c_8   code: $83   prefix: prAddress  modRM:"/6"')
    .AddMnemonicRetSelf('args: gr_32,   c_8   code: $83   prefix:      modRM:"/6"')
    .AddMnemonicRetSelf('args:  m_16,   c_8   code: $83   prefix: prAddress  modRM:"/6"')
    .AddMnemonicRetSelf('args:  m_32,   c_8   code: $83   prefix:      modRM:"/6"')
    .AddMnemonicRetSelf('args:  gr_8,  gr_8   code: $30   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16, gr_16   code: $31   prefix: prAddress  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32, gr_32   code: $31   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:   m_8,  gr_8   code: $30   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_16, gr_16   code: $31   prefix: prAddress  modRM:"/r"')
    .AddMnemonicRetSelf('args:  m_32, gr_32   code: $31   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args:  gr_8,   m_8   code: $32   prefix:      modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_16,  m_16   code: $33   prefix: prAddress  modRM:"/r"')
    .AddMnemonicRetSelf('args: gr_32,  m_32   code: $33   prefix:      modRM:"/r"');
  LibraryInstance.AddNewLibMnem('shl.1')
    .AddMnemonicRetSelf('args:   gr_8   code: $D0   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:    m_8   code: $D0   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:  gr_16   code: $D1   prefix: prAddress  modRM:"/4"')
    .AddMnemonicRetSelf('args:   m_16   code: $D1   prefix: prAddress  modRM:"/4"')
    .AddMnemonicRetSelf('args:  gr_32   code: $D1   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:   m_32   code: $D1   prefix:      modRM:"/4"');
  LibraryInstance.AddNewLibMnem('shl.c8')
    .AddMnemonicRetSelf('args:   gr_8, c_8   code: $C0   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:    m_8, c_8    code: $C0   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:  gr_16, c_8    code: $C1   prefix: prAddress  modRM:"/4"')
    .AddMnemonicRetSelf('args:   m_16, c_8    code: $C1   prefix: prAddress  modRM:"/4"')
    .AddMnemonicRetSelf('args:  gr_32, c_8    code: $C1   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:   m_32, c_8    code: $C1   prefix:      modRM:"/4"');
  LibraryInstance.AddNewLibMnem('shl.cl')
    .AddMnemonicRetSelf('args:   gr_8   code: $D2   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:    m_8   code: $D2   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:  gr_16   code: $D3   prefix: prAddress  modRM:"/4"')
    .AddMnemonicRetSelf('args:   m_16   code: $D3   prefix: prAddress  modRM:"/4"')
    .AddMnemonicRetSelf('args:  gr_32   code: $D3   prefix:      modRM:"/4"')
    .AddMnemonicRetSelf('args:   m_32   code: $D3   prefix:      modRM:"/4"');
  LibraryInstance.AddNewLibMnem('shr.1')
    .AddMnemonicRetSelf('args:   gr_8   code: $D0   prefix:      modRM:"/5"')
    .AddMnemonicRetSelf('args:    m_8   code: $D0   prefix:      modRM:"/5"')
    .AddMnemonicRetSelf('args:  gr_16   code: $D1   prefix: prAddress  modRM:"/5"')
    .AddMnemonicRetSelf('args:   m_16   code: $D1   prefix: prAddress  modRM:"/5"')
    .AddMnemonicRetSelf('args:  gr_32   code: $D1   prefix:      modRM:"/5"')
    .AddMnemonicRetSelf('args:   m_32   code: $D1   prefix:      modRM:"/5"');
  LibraryInstance.AddNewLibMnem('shr.c8')
    .AddMnemonicRetSelf('args:   gr_8, c_8    code: $C0   prefix:      modRM:"/5"')
    .AddMnemonicRetSelf('args:    m_8, c_8    code: $C0   prefix:      modRM:"/5"')
    .AddMnemonicRetSelf('args:  gr_16, c_8    code: $C1   prefix: prAddress  modRM:"/5"')
    .AddMnemonicRetSelf('args:   m_16, c_8    code: $C1   prefix: prAddress  modRM:"/5"')
    .AddMnemonicRetSelf('args:  gr_32, c_8    code: $C1   prefix:      modRM:"/5"')
    .AddMnemonicRetSelf('args:   m_32, c_8    code: $C1   prefix:      modRM:"/5"');
  LibraryInstance.AddNewLibMnem('shr.cl')
    .AddMnemonicRetSelf('args:   gr_8   code: $D2   prefix:      modRM:"/5"')
    .AddMnemonicRetSelf('args:    m_8   code: $D2   prefix:      modRM:"/5"')
    .AddMnemonicRetSelf('args:  gr_16   code: $D3   prefix: prAddress  modRM:"/5"')
    .AddMnemonicRetSelf('args:   m_16   code: $D3   prefix: prAddress  modRM:"/5"')
    .AddMnemonicRetSelf('args:  gr_32   code: $D3   prefix:      modRM:"/5"')
    .AddMnemonicRetSelf('args:   m_32   code: $D3   prefix:      modRM:"/5"');
  LibraryInstance.AddNewLibMnem('f.load.f')
    .AddMnemonicRetSelf('args:   m_32   code: $D9     modRM:"/0"')
    .AddMnemonicRetSelf('args:   m_64   code: $DD     modRM:"/0"')
    .AddMnemonicRetSelf('args:   m_80   code: $DB     modRM:"/5"')
    .AddMnemonicRetSelf('args:   st     code: $D9C0   modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.load.i')
    .AddMnemonicRetSelf('args:   m_16   code: $DF     modRM:"/0"')
    .AddMnemonicRetSelf('args:   m_32   code: $DB     modRM:"/0"')
    .AddMnemonicRetSelf('args:   m_64   code: $DF     modRM:"/5"');
  LibraryInstance.AddNewLibMnem('f.load.1')
    .AddMnemonicRetSelf('code: $D9E8');
  LibraryInstance.AddNewLibMnem('f.load.0')
    .AddMnemonicRetSelf('code: $D9EE');
  LibraryInstance.AddNewLibMnem('f.load.pi')
    .AddMnemonicRetSelf('code: $D9EB');
  LibraryInstance.AddNewLibMnem('f.load.log2e')
    .AddMnemonicRetSelf('code: $D9EA');
  LibraryInstance.AddNewLibMnem('f.load.loge2')
    .AddMnemonicRetSelf('code: $D9ED');
  LibraryInstance.AddNewLibMnem('f.load.log210')
    .AddMnemonicRetSelf('code: $D9E9');
  LibraryInstance.AddNewLibMnem('f.load.log102')
    .AddMnemonicRetSelf('code: $D9EC');
  LibraryInstance.AddNewLibMnem('f.store.f')
    .AddMnemonicRetSelf('args:   m_32   code: $D9      modRM:"/2"')
    .AddMnemonicRetSelf('args:   m_64   code: $DD      modRM:"/2"')
    .AddMnemonicRetSelf('args:   st     code: $DDD0    modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.store.f.pop')
    .AddMnemonicRetSelf('args:   m_32   code: $D9      modRM:"/3"')
    .AddMnemonicRetSelf('args:   m_64   code: $DD      modRM:"/3"')
    .AddMnemonicRetSelf('args:   m_80   code: $DB      modRM:"/7"')
    .AddMnemonicRetSelf('args:   st     code: $DDD8    modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.store.i')
    .AddMnemonicRetSelf('args:   m_16   code: $DF      modRM:"/2"')
    .AddMnemonicRetSelf('args:   m_32   code: $DB      modRM:"/2"');
  LibraryInstance.AddNewLibMnem('f.store.i.pop')
    .AddMnemonicRetSelf('args:   m_16   code: $DF      modRM:"/3"')
    .AddMnemonicRetSelf('args:   m_32   code: $DB      modRM:"/3"')
    .AddMnemonicRetSelf('args:   m_64   code: $DF      modRM:"/7"');
  LibraryInstance.AddNewLibMnem('f.store.sw')
    .AddMnemonicRetSelf('args:        code: $DFE0      modRM:""')
    .AddMnemonicRetSelf('args: m_16   code: $DD        modRM:"/7"');
  LibraryInstance.AddNewLibMnem('f.mul.f')
    .AddMnemonicRetSelf('args:   m_32     code: $D8     modRM:"/1"')
    .AddMnemonicRetSelf('args:   m_64     code: $DC     modRM:"/1"')
    .AddMnemonicRetSelf('args:   st0, st  code: $D8C8   modRM:"/+"')
    .AddMnemonicRetSelf('args:   st , st0 code: $DCC8   modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.mul.f.pop')
    .AddMnemonicRetSelf('args:   st , st0 code: $DEC8   modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.mul.i')
    .AddMnemonicRetSelf('args:   m_16     code: $DE     modRM:"/1"')
    .AddMnemonicRetSelf('args:   m_32     code: $DA     modRM:"/1"');
  LibraryInstance.AddNewLibMnem('f.div.f')
    .AddMnemonicRetSelf('args:   m_32     code: $D8     modRM:"/6"')
    .AddMnemonicRetSelf('args:   m_64     code: $DC     modRM:"/6"')
    .AddMnemonicRetSelf('args:   st0, st  code: $D8F0   modRM:"/+"')
    .AddMnemonicRetSelf('args:   st , st0 code: $DCF8   modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.div.f.pop')
    .AddMnemonicRetSelf('args:   st , st0 code: $DEF8   modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.div.i')
    .AddMnemonicRetSelf('args:   m_16     code: $DE     modRM:"/6"')
    .AddMnemonicRetSelf('args:   m_32     code: $DA     modRM:"/6"');
  LibraryInstance.AddNewLibMnem('f.add.f')
    .AddMnemonicRetSelf('args:   m_32     code: $D8     modRM:"/0"')
    .AddMnemonicRetSelf('args:   m_64     code: $DC     modRM:"/0"')
    .AddMnemonicRetSelf('args:   st0, st  code: $D8C0   modRM:"/+"')
    .AddMnemonicRetSelf('args:   st , st0 code: $DCC0   modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.add.f.pop')
    .AddMnemonicRetSelf('args:   st , st0 code: $DEC0   modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.add.i')
    .AddMnemonicRetSelf('args:   m_16     code: $DE     modRM:"/0"')
    .AddMnemonicRetSelf('args:   m_32     code: $DA     modRM:"/0"');
  LibraryInstance.AddNewLibMnem('f.sub.f')
    .AddMnemonicRetSelf('args:   m_32     code: $D8     modRM:"/4"')
    .AddMnemonicRetSelf('args:   m_64     code: $DC     modRM:"/4"')
    .AddMnemonicRetSelf('args:   st0, st  code: $D8E0   modRM:"/+"')
    .AddMnemonicRetSelf('args:   st , st0 code: $DCE8   modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.sub.f.pop')
    .AddMnemonicRetSelf('args:   st , st0 code: $DEE8   modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.sub.i')
    .AddMnemonicRetSelf('args:   m_16     code: $DE     modRM:"/4"')
    .AddMnemonicRetSelf('args:   m_32     code: $DA     modRM:"/4"');
  LibraryInstance.AddNewLibMnem('f.xch')
    .AddMnemonicRetSelf('args: st  code: $D9C8  modRM:""');
  LibraryInstance.AddNewLibMnem('f.cmp.f')
    .AddMnemonicRetSelf('args: m_32     code: $D8    modRM:"/2"')
    .AddMnemonicRetSelf('args: m_64     code: $DC    modRM:"/2"')
    .AddMnemonicRetSelf('args: st       code: $D8D0  modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.cmp.f.pop')
    .AddMnemonicRetSelf('args: m_32     code: $D8    modRM:"/3"')
    .AddMnemonicRetSelf('args: m_64     code: $DC    modRM:"/3"')
    .AddMnemonicRetSelf('args: st       code: $D8D8  modRM:"/+"');
  LibraryInstance.AddNewLibMnem('f.cmp.i')
    .AddMnemonicRetSelf('args: m_16     code: $DE    modRM:"/2"')
    .AddMnemonicRetSelf('args: m_32     code: $DA    modRM:"/2"');
  LibraryInstance.AddNewLibMnem('f.cmp.i.pop')
    .AddMnemonicRetSelf('args: m_16     code: $DE    modRM:"/3"')
    .AddMnemonicRetSelf('args: m_32     code: $DA    modRM:"/3"');
  LibraryInstance.AddNewLibMnem('f.cmp.f.pop.pop')
    .AddMnemonicRetSelf('args:          code: $DED9  modRM:""');
  LibraryInstance.AddNewLibMnem('f.wait')
    .AddMnemonicRetSelf('code: $9B');
  LibraryInstance.AddNewLibMnem('f.init')
    .AddMnemonicRetSelf('code: $DBE3');
  LibraryInstance.AddNewLibMnem('f.free')
    .AddMnemonicRetSelf('args: st  code: $DDC0  morRm:"/+"');
finalization
  LibraryInstance.Free;
end.
