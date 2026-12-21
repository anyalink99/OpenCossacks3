unit XStateMachine;
{$I oc3.inc}

{ State machines of the game objects, groups, players, triggers and the GUI: TXStateMachine (list of states, the
  current state, the variable stack and the script argument values), TXBaseState / TXDWSState (a named script
  state compiled by the DMScript host), TXStateMachineStack (the name=value variables) and TXStateMachineArgs
  (the serialized script variables of a machine). Ported from this repository's decomp/ recovery of the native
  unit XStateMachine (code $00862740..$00866EF3 of the game image), checked against the disassembly of the game
  binary; field layout from port/decl.
  Stream formats (Save/Load of the machine, the stack and the argument values) keep the native field order and
  sizes: every length/count is a 32-bit value, flags are single bytes, strings are written by ValueReader. }

interface

uses Classes, SysUtils, OSWPersistentClasses, OSWVectorLists, OSWSerializer, dsBase;

type
  TXStateMachine = class;
  TXStateMachineArgs = class;

  { the element record of TXStateMachineStack.FItems: the native TypeInfo record TXStateMachineStackItem (size 12;
    Strings at 0 and 4, the byte at 8 read by Sub_008660B8). Not streamed as a block. }
  TXStateMachineStackItem = record
    Name: AnsiString;
    Value: AnsiString;
    Flag: Byte;
  end;
  TXStateMachineStackItems = array of TXStateMachineStackItem;

  { the name=value variable stack of a state machine }
  TXStateMachineStack = class(TObject)
  public
    FItems: TXStateMachineStackItems;            { 04 }
    FParserStruct: TOSWParserStruct;             { 08 }
    constructor Create;                                                        { 0x8652A4 }
    destructor Destroy; override;                                              { 0x8652E0 }
    procedure Sub_00865314;                                                    { clear the values }
    function Sub_00865328: Integer;                                            { count }
    function Sub_00865338(const Key: AnsiString): Integer;                     { index of a key, -1 }
    function Sub_00865374(Index: Integer): AnsiString;                         { key of an item }
    function Sub_008653AC(Index: Integer): AnsiString;                         { value of an item }
    function Sub_008653E4(const Key: AnsiString): AnsiString;                  { value of a key }
    procedure Sub_00865418(Index: Integer; const Value: AnsiString);           { set value + flags 3 }
    procedure Sub_00865458(const Key, Value: AnsiString);                      { set or append, flags 3 }
    procedure Sub_00865508(Index: Integer; const Value: AnsiString);           { set value only }
    procedure Sub_00865534(const Key, Value: AnsiString);                      { add (empty keys always append) }
    procedure Sub_0086565C(const Text: AnsiString);                            { add 'key=value' }
    procedure Sub_00865708(Source: TXStateMachineStack);                       { assign }
    procedure Sub_00865750(Dest: TPersistent);                                 { assign key=value lines to Dest }
    procedure Sub_0086581C(Index: Integer);                                    { delete }
    function Sub_00865888(Index: Integer): AnsiString;                         { 'key=value' }
    procedure Sub_008658DC(Stream: TStream; Machine: TXStateMachine);          { save }
    procedure Sub_00865A2C(Stream: TStream; Machine: TXStateMachine);          { load }
    procedure Sub_00865B5C(Stream: TStream; Quote: Boolean);                   { write 'key;value' lines }
    procedure Sub_00865CD8(Stream: TStream; Append: Boolean);                  { read 'key;value' lines }
    procedure Sub_00865F30(Node: TOSWParserStruct);                            { read from a parser node }
    procedure Sub_00866078(Node: TOSWParserStruct);                            { write to a parser node }
    function Sub_008660B8(Index: Integer): Byte;                               { flags of an item }
    function Sub_008660E8(const Key: AnsiString): Boolean;                     { key exists }
    function Sub_00866100(Index: Integer): Boolean;                            { index valid }
    function Sub_00866120: TOSWParserStruct;                                   { parser structure (created) }
    procedure Sub_00866140;                                                    { free the parser structure }
    property Count: Integer read Sub_00865328;
  end;

  { one serialized script variable of a machine (key, data size, type name) }
  TXArgInfo = class(TObject)
  public
    FKey: AnsiString;                            { 04 }
    FSize: Integer;                              { 08 }
    FActive: Boolean;                            { 0C }
    FTypeName: AnsiString;                       { 10 }
    FIndex: Integer;                             { 14 type index ('i'; -2 builtin) }
    FSaveIndex: Integer;                         { 18 archive index ('a'; -1 = written with names) }
  end;

  { the script variable values of a machine; the descriptions (TXArgInfo) live in the root (library) machine }
  TXStateMachineArgs = class(TObject)
  public
    FOwner: TXStateMachine;                      { 04 }
    FArgInfos: TPersistentObjectList;            { 08 TXArgInfo, not owning }
    FValues: TPtrList;                           { 0C data blocks (GetMem) }
    constructor Create(AOwner: TXStateMachine);                                { 0x866154 }
    destructor Destroy; override;                                              { 0x866184 }
    procedure Sub_008661B0(Source: TXStateMachineArgs);                        { "assign": only clears }
    procedure Sub_008661B8(Stream: TStream);                                   { save values }
    procedure Sub_008661C0(Stream: TStream);                                   { load values }
    procedure Sub_008661C8(Stream: TStream);
    procedure Sub_00866334(Stream: TStream);
    procedure Sub_00866878(Node: TOSWParserStruct);                            { read descriptions }
    procedure Sub_008669BC(Node: TOSWParserStruct);                            { write descriptions }
    procedure Sub_00866AB0;                                                    { free all }
    procedure Sub_00866AC4;                                                    { clear all }
    function Sub_00866AD8: TPtrList;
    procedure Sub_00866B00;
    procedure Sub_00866B1C;                                                    { finalize + free values }
    function Sub_00866B88: Integer;                                            { value count }
    function Sub_00866B98(Index: Integer): Pointer;                            { value (nil) }
    function Sub_00866BB4(Index: Integer): Pointer;                            { value (created) }
    function Sub_00866C44(const Name, TypeName: AnsiString; Size: Integer): Pointer;
    function Sub_00866C64: TXStateMachineArgs;                                 { args of the root machine }
    function Sub_00866C7C: TXStateMachine;                                     { root machine }
    function Sub_00866C94: TPersistentObjectList;                              { descriptions (created) }
    procedure Sub_00866CC0;
    procedure Sub_00866CDC;
    function Sub_00866CF0: Integer;                                            { description count }
    function Sub_00866D04: Integer;                                            { active description count }
    function Sub_00866D3C(Index: Integer): TXArgInfo;
    function Sub_00866D60(const Name: AnsiString; Size: Integer): Integer;
    function Sub_00866DD0(const Name, TypeName: AnsiString; Size: Integer): Integer;
    function Sub_00866E34(const Name, TypeName: AnsiString; Size: Integer): Integer;
    function Sub_00866E6C(Index: Integer): TDSBaseObject;                      { script type of a value }
  end;

  TXBaseState = class;

  TXStateMachine = class(TObject)
  public
    FField0572: TXStateMachine;                  { 04 the library (source) machine }
    FCurrentState: TXBaseState;                  { 08 }
    FField0198: Integer;                         { 0C current index }
    FField0842: TObject;                         { 10 owner object (game object, group, player, form...) }
    FStates: TPersistentObjectList;              { 14 }
    FStack: TXStateMachineStack;                 { 18 }
    FArgs: TXStateMachineArgs;                   { 1C }
    FFileScript: AnsiString;                     { 20 }
    FLastIndex: Integer;                         { 24 }
    FSaveVariables: Boolean;                     { 28 }
    constructor Create;                                                        { 0x862740 }
    destructor Destroy; override;                                              { 0x8627B8 }
    procedure Sub_008627F4(const FileName: AnsiString);                        { save as text file }
    procedure Sub_00862854(const FileName: AnsiString);                        { load a text file (.aix) }
    procedure Sub_008628BC;                                                    { clear }
    procedure Sub_008628F4;
    procedure Sub_00862918;                                                    { prepare load }
    procedure Sub_00862988(Node: TOSWParserStruct; Append: Boolean);          { read from a parser node }
    procedure Sub_00862CC4(Node: TOSWParserStruct);                            { write to a parser node }
    procedure Sub_00862FD4(Stream: TStream);                                   { read text }
    procedure Sub_0086333C(Stream: TStream);                                   { write text }
    procedure Sub_00863620(Stream: TStream);                                   { save }
    procedure Sub_00863780(Stream: TStream);                                   { load }
    procedure Sub_008638E0(const StateName: AnsiString);                       { execute a state by name }
    procedure Sub_00863934(Index: Integer);                                    { execute a state by index }
    procedure Sub_00863984;                                                    { execute the current state }
    procedure Sub_008639CC;                                                    { execute current, no record check }
    procedure Sub_008639FC;                                                    { clear (uncompile) own states }
    procedure Sub_00863A38(const Name: AnsiString);                            { select by name }
    procedure Sub_00863A54(Index: Integer);                                    { select by index }
    procedure Sub_00863A5C;                                                    { select 0 }
    procedure Sub_00863A64;                                                    { compile all }
    function Sub_00863AA0(Index: Integer): TXBaseState;
    procedure Sub_00863AC8(State: TXBaseState);                                { select a state object }
    procedure Sub_00863AF4(Index: Integer);
    function Sub_00863B2C: AnsiString;                                         { current state name }
    function Sub_00863B54: Integer;                                            { state count }
    procedure Sub_00863B5C(State: TXBaseState);                                { add }
    function Sub_00863B8C: TXBaseState;                                        { add a new TXDWSState }
    procedure Sub_00863BAC;                                                    { delete own states }
    procedure Sub_00863C0C(State: TXBaseState);                                { remove (free if own) }
    function Sub_00863C3C(const Name: AnsiString): Integer;                    { index of state }
    function Sub_00863D4C(const Name: AnsiString): TXBaseState;                { state by name }
    function Sub_00863E74(Index: Integer): AnsiString;                         { state name }
    procedure Sub_00863EAC(Index1, Index2: Integer);                           { exchange states }
    procedure Sub_00863EB8(Source: TXStateMachine);                            { copy from a library machine }
    function Sub_00863FB4(const Key: AnsiString): AnsiString;
    procedure Sub_00863FD0(const Key, Value: AnsiString);
    function Sub_00863FDC(const Key: AnsiString): Single;
    procedure Sub_00864040(const Key: AnsiString; Value: Single);
    function Sub_0086409C(const Key: AnsiString): Integer;
    procedure Sub_008640F4(const Key: AnsiString; Value: Integer);
    function Sub_0086414C(const Key: AnsiString): Boolean;
    procedure Sub_008641D8(const Key: AnsiString; Value: Boolean);
    function Sub_00864210(Index: Integer): AnsiString;
    procedure Sub_0086422C(Index: Integer; const Value: AnsiString);
    function Sub_00864238(Index: Integer): Single;
    procedure Sub_0086429C(Index: Integer; Value: Single);
    function Sub_008642F8(Index: Integer): Integer;
    procedure Sub_00864350(Index: Integer; Value: Integer);
    function Sub_008643A8(Index: Integer): Boolean;
    procedure Sub_0086444C(Index: Integer; Value: Boolean);
    function Sub_00864484(Index: Integer): AnsiString;                         { variable key }
    procedure Sub_008644A0(Index: Integer; const Value: AnsiString);
    function Sub_008644AC: Integer;                                            { variable count }
    procedure Sub_008644B8(NewCount: Integer);                                 { resize the variables }
    function Sub_0086450C(const Key: AnsiString): Boolean;
    function Sub_00864524(Index: Integer): Boolean;
    function Sub_00864544: Boolean;                                            { a state is changed }
    function Sub_0086457C: TXStateMachineArgs;                                 { args (created) }
    procedure Sub_0086459C;                                                    { free args }
    function Sub_008645B4: Integer;
    function Sub_008645E8: Integer;
    function Sub_0086461C: AnsiString;                                         { program hash }
    function Sub_008646D8: AnsiString;                                         { code hash }
    property Stack: TXStateMachineStack read FStack;
    property States: TPersistentObjectList read FStates;
    property FileScript: AnsiString read FFileScript write FFileScript;
    property CurrentIndex: Integer read FField0198;
    property CurrentState: TXBaseState read FCurrentState;
    property Owner: TObject read FField0842 write FField0842;
    property Args: TXStateMachineArgs read FArgs;
    property SaveVariables: Boolean read FSaveVariables write FSaveVariables;
  end;

  { FFlags bits: 1 ScenarioRecord, 2 LanServerRecord, 4 LanClientRecord, 8 LanClientExecute, $10 UsedFile,
    $20 debug compile, $40 range check compile }
  TXBaseState = class(TObject)
  public
    FOwner: TXStateMachine;                      { 04 }
    FName: AnsiString;                           { 08 }
    FDescription: AnsiString;                    { 0C }
    FField0176: Boolean;                         { 10 compile error }
    FCompiled: Boolean;                          { 11 }
    FFlags: Byte;                                { 12 }
    FUsedFileName: AnsiString;                   { 14 }
    FChanged: Boolean;                           { 18 }
    FIndex: Integer;                             { 1C }
    constructor Create; virtual;                                               { 0x8647A4, VMT +00 }
    destructor Destroy; override;                                              { 0x864828 }
    procedure Sub_00864850(Source: TXBaseState); virtual;                      { +04 assign }
    procedure Sub_00864AEC; virtual; abstract;                                 { +08 execute }
    procedure Sub_00864B74(Machine: TXStateMachine); virtual; abstract;        { +0C }
    procedure Sub_00864BB8(Machine: TXStateMachine; AOwner: TObject); virtual; abstract; { +10 }
    procedure Sub_00864C08(Machine: TXStateMachine); virtual; abstract;        { +14 }
    procedure Sub_00864C34(Machine: TXStateMachine; AOwner: TObject); virtual; abstract; { +18 }
    procedure Sub_00864D68; virtual; abstract;                                 { +1C clear }
    procedure Sub_00864C6C; virtual; abstract;                                 { +20 compile }
    function Sub_00864DA0: Boolean; virtual; abstract;                         { +24 load the used file }
    function Sub_00864F34: Boolean; virtual; abstract;                         { +28 save the used file }
    function Sub_00864890: Integer; virtual;                                   { +2C }
    function Sub_00864894: Integer; virtual;                                   { +30 }
    function Sub_00864898: Integer; virtual;                                   { +34 }
    procedure Sub_0086479C(Value: TXStateMachine);                             { set owner }
    function Sub_008647A0: TXStateMachine;                                     { owner }
    function Sub_00864888: Boolean;                                            { UsedFile flag }
    property Name: AnsiString read FName write FName;
    property Description: AnsiString read FDescription write FDescription;
    property Owner: TXStateMachine read FOwner write FOwner;
    property UsedFileName: AnsiString read FUsedFileName write FUsedFileName;
    property Flags: Byte read FFlags write FFlags;
    property Index: Integer read FIndex write FIndex;
  end;

  TXBreakpoints = array of Integer;

  TXDWSState = class(TXBaseState)
  public
    FCode: TStringList;                          { 20 }
    FProgram: TDSBaseObject;                     { 24 TDSProgram }
    FBreakpoints: TXBreakpoints;                 { 28 }
    FField0108: TIntegerList;                    { 2C argument value indexes }
    constructor Create; override;                                              { 0x864914 }
    destructor Destroy; override;                                              { 0x86498C }
    procedure Sub_00864850(Source: TXBaseState); override;                     { 0x86489C }
    procedure Sub_00864AEC; override;
    procedure Sub_00864B74(Machine: TXStateMachine); override;
    procedure Sub_00864BB8(Machine: TXStateMachine; AOwner: TObject); override;
    procedure Sub_00864C08(Machine: TXStateMachine); override;
    procedure Sub_00864C34(Machine: TXStateMachine; AOwner: TObject); override;
    procedure Sub_00864D68; override;
    procedure Sub_00864C6C; override;
    function Sub_00864DA0: Boolean; override;
    function Sub_00864F34: Boolean; override;
    function Sub_00864890: Integer; override;                                  { 0x865234 }
    function Sub_00864894: Integer; override;                                  { 0x865244 }
    function Sub_00864898: Integer; override;                                  { 0x865254 }
    procedure Sub_0086489C(Source: TXBaseState);
    procedure Sub_008649D8(Sender: TObject);                                   { FCode.OnChange }
    function Sub_008649F8: Cardinal;                                           { compile options set }
    function Sub_00864A3C: Boolean;
    procedure Sub_00864A44(Value: Boolean);
    function Sub_00864A80: Boolean;
    procedure Sub_00864A88(Value: Boolean);
    procedure Sub_00864AC4(AProgram: TDSBaseObject);                           { set a compiled program }
    function Sub_008650D0: Integer;
    function Sub_008650E0: TIntegerList;
    procedure Sub_00865108;
    procedure Sub_00865118;
    procedure Sub_00865130;                                                    { bind the program arguments }
    function Sub_008651E0(Value: Integer): Integer;
    function Sub_008651F4(const Name: AnsiString; Size: Integer): Integer;
    function Sub_00865234: Integer;
    function Sub_00865244: Integer;
    function Sub_00865254: Integer;
    property Code: TStringList read FCode;
    property Breakpoints: TXBreakpoints read FBreakpoints write FBreakpoints;
  end;

const
  { unit data $008FACB4 / $008FACC4 (finalized by the unit finalization) }
  G_008FACB4: array[0..3] of AnsiString = ('smpoVisible', 'smpoAlways', 'smpoActive', 'smpoNever');
  G_008FACC4: array[0..3] of AnsiString = ('smpcoHigherPriority', 'smpcoLowerPriority', 'smpcoAnyPriority',
    'smpcoNever');

{ standalone aliases of methods called without a typed receiver by other units }
procedure Sub_00863A5C(Machine: TXStateMachine); inline;
procedure Sub_00863FD0(Machine: TXStateMachine; const Key, Value: AnsiString); inline;
function Sub_00863FDC(Machine: TXStateMachine; const Key: AnsiString): Single; inline;
procedure Sub_0086422C(Machine: TXStateMachine; Index: Integer; const Value: AnsiString); inline;
function Sub_00864238(Machine: TXStateMachine; Index: Integer): Single; inline;
procedure Sub_008644A0(Machine: TXStateMachine; Index: Integer; const Value: AnsiString); inline;
function Sub_008644AC(Machine: TXStateMachine): Integer; inline;

implementation

uses
  D7StrFloat, StrUtils, OSWUtils, OSWApplicationFileIO, ValueReader, debug, XHash, DSProgram, XDMScript, XProject, XRecordManager,
  XStateMachineLibrary, OC3Diag;

const
  cStackFlagsSet = 3;          { byte at $00865454 }
  cStackFlagsDefault = 0;      { byte at $008660E4 }
  cDWSDebug = $40;             { $00864A30 }
  cDWSNoDebug = $80;           { $00864A34 }
  cDWSRange = $10000;          { $00864A38 }
  cStateFlagDebug = $20;       { $00864A7C region: bit 5 }
  cStateFlagRange = $40;

{ ---------------------------------------------------------------------------------------------------------------- }
{ standalone aliases }

procedure Sub_00863A5C(Machine: TXStateMachine);
begin
  Machine.Sub_00863A5C;
end;

procedure Sub_00863FD0(Machine: TXStateMachine; const Key, Value: AnsiString);
begin
  Machine.Sub_00863FD0(Key, Value);
end;

function Sub_00863FDC(Machine: TXStateMachine; const Key: AnsiString): Single;
begin
  Result := Machine.Sub_00863FDC(Key);
end;

procedure Sub_0086422C(Machine: TXStateMachine; Index: Integer; const Value: AnsiString);
begin
  Machine.Sub_0086422C(Index, Value);
end;

function Sub_00864238(Machine: TXStateMachine; Index: Integer): Single;
begin
  Result := Machine.Sub_00864238(Index);
end;

procedure Sub_008644A0(Machine: TXStateMachine; Index: Integer; const Value: AnsiString);
begin
  Machine.Sub_008644A0(Index, Value);
end;

function Sub_008644AC(Machine: TXStateMachine): Integer;
begin
  Result := Machine.Sub_008644AC;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXStateMachine }

constructor TXStateMachine.Create;
begin
  inherited Create;
  FField0572 := nil;
  FCurrentState := nil;
  FField0198 := -1;
  FField0842 := nil;
  FStates := TPersistentObjectList.Create;
  FStack := TXStateMachineStack.Create;
  FArgs := nil;
  FLastIndex := -1;
end;

destructor TXStateMachine.Destroy;
begin
  Sub_008628BC;
  FStack.Free;
  FStates.Free;
  inherited Destroy;
end;

procedure TXStateMachine.Sub_008627F4(const FileName: AnsiString);
var
  Stream: TStream;
begin
  FFileScript := FileName;
  Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $FFFF, False); { PORT: $FFFF = Delphi 7 fmCreate, as native }
  try
    Sub_0086333C(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXStateMachine.Sub_00862854(const FileName: AnsiString);
var
  Stream: TStream;
begin
  FFileScript := FileName;
  if not OSWApplicationFileIO.Sub_004C3618(FileName) then
    Exit;
  Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, 0, False);
  try
    Sub_00862FD4(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXStateMachine.Sub_008628BC;
begin
  Sub_008639FC;
  Sub_00863BAC;
  FStack.Sub_00865314;
  FCurrentState := nil;
  FField0198 := -1;
  FField0842 := nil;
  Sub_0086459C;
  FField0572 := nil;
end;

procedure TXStateMachine.Sub_008628F4;
begin
  Sub_008639FC;
  Sub_00863BAC;
  FCurrentState := nil;
  FField0198 := -1;
  FField0842 := nil;
end;

procedure TXStateMachine.Sub_00862918;
var
  I: Integer;
begin
  for I := Sub_00863B54 - 1 downto 0 do
    if Sub_00863AA0(I).Sub_008647A0 = Self then
      Sub_00863C0C(Sub_00863AA0(I));
  Sub_008639FC;
  FStack.Sub_00865314;
  FCurrentState := nil;
  FField0198 := -1;
  FField0842 := nil;
  if FField0572 = nil then
    Sub_0086459C;
end;

procedure TXStateMachine.Sub_00862988(Node: TOSWParserStruct; Append: Boolean);
var
  I: Integer;
  S: AnsiString;
  L: TOSWParserStruct;
  O: TXBaseState;
begin
  if not Append then
    Sub_008628BC;
  L := Node.Sub_008959F8('States');
  if (L <> nil) and (L.Sub_008959B0 > 0) then
    for I := 0 to L.Sub_008959B0 - 1 do
    begin
      Node := L.Sub_00895D5C(I);
      if (L.Sub_008959B0 - 1 = I) and (Node.Sub_0089847C('Variables') or Node.Sub_0089847C('CurrentState')) then
      begin
        S := Node.Sub_00896BAC('CurrentState', '');
        FStack.Sub_00865F30(Node.Sub_008959F8('Variables'));
        Sub_00863A38(S);
      end
      else
      begin
        O := TXDWSState.Create;
        Sub_00863B5C(O);
        O.FName := Node.Sub_00896BAC('Name', '');
        O.FDescription := Node.Sub_00897A90('Description', O.FDescription, True);
        O.FFlags := 0;
        if Node.Sub_008967B4('ScenarioRecord', False) then O.FFlags := O.FFlags or $01;
        if Node.Sub_008967B4('LanClientRecord', False) then O.FFlags := O.FFlags or $04;
        if Node.Sub_008967B4('LanServerRecord', False) then O.FFlags := O.FFlags or $02;
        if Node.Sub_008967B4('LanClientExecute', False) then O.FFlags := O.FFlags or $08;
        if Node.Sub_008967B4('UsedFile', False) then O.FFlags := O.FFlags or $10;
        O.FUsedFileName := Node.Sub_00896BAC('UsedFileName', '');
        if O.Sub_00864888 then
          O.Sub_00864DA0
        else
          Node.Sub_008978C0('Code', TXDWSState(O).FCode, True);
        O.FChanged := False;
      end;
    end;
end;

procedure TXStateMachine.Sub_00862CC4(Node: TOSWParserStruct);
var
  N, E: TOSWParserStruct;
  I: Integer;
begin
  N := Node.Sub_00895430('States');
  for I := 0 to Sub_00863B54 - 1 do
  begin
    E := N.Sub_00895430('*');
    E.Sub_008971C4('Name', Sub_00863AA0(I).FName);
    if not Sub_00863AA0(I).Sub_00864888 then
      E.Sub_00897C50('Description', Sub_00863AA0(I).FDescription, True);
    if (Sub_00863AA0(I).FFlags and $01) <> 0 then E.Sub_00896E90('ScenarioRecord', True);
    if (Sub_00863AA0(I).FFlags and $04) <> 0 then E.Sub_00896E90('LanClientRecord', True);
    if (Sub_00863AA0(I).FFlags and $02) <> 0 then E.Sub_00896E90('LanServerRecord', True);
    if (Sub_00863AA0(I).FFlags and $08) <> 0 then E.Sub_00896E90('LanClientExecute', True);
    if (Sub_00863AA0(I).FFlags and $10) <> 0 then E.Sub_00896E90('UsedFile', True);
    E.Sub_008971C4('UsedFileName', Sub_00863AA0(I).FUsedFileName);
    if Sub_00863AA0(I).Sub_00864888 then
    begin
      if Sub_00863AA0(I).FChanged then
        Sub_00863AA0(I).Sub_00864F34;
    end
    else
      E.Sub_00897B0C('Code', TXDWSState(Sub_00863AA0(I)).FCode, True);
    Sub_00863AA0(I).FChanged := False;
  end;
  E := N.Sub_00895430('*');
  E.Sub_008971C4('CurrentState', Sub_00863B2C);
  FStack.Sub_00866078(E.Sub_00895430('Variables'));
end;

procedure TXStateMachine.Sub_00862FD4(Stream: TStream);
var
  I: Integer;
  S: AnsiString;
  X: TOSWParserEx;
  N: TOSWParserStruct;
  Item: TXBaseState;
begin
  X := TOSWParserEx.Create;
  X.Sub_0089917C(Stream);
  Sub_008628BC;
  S := '';
  if X.Sub_0089909C > 0 then
    for I := 0 to X.Sub_0089909C - 1 do
    begin
      N := X.Sub_008990A4(I);
      if (X.Sub_0089909C - 1 = I) and (N.Sub_0089847C('Variables') or N.Sub_0089847C('CurrentState')) then
      begin
        S := N.Sub_00896BAC('CurrentState', '');
        FSaveVariables := N.Sub_008967B4('SaveVariables', True);
        if FSaveVariables then
          FStack.Sub_00865F30(N.Sub_008959F8('Variables'));
        Sub_00863A38(S);
      end
      else
      begin
        Item := TXDWSState.Create;
        Sub_00863B5C(Item);
        Item.FName := N.Sub_00896BAC('Name', Item.FName);
        Item.FDescription := N.Sub_00897A90('Description', Item.FDescription, True);
        Item.FFlags := 0;
        if N.Sub_008967B4('ScenarioRecord', False) then Item.FFlags := Item.FFlags or $01;
        if N.Sub_008967B4('LanClientRecord', False) then Item.FFlags := Item.FFlags or $04;
        if N.Sub_008967B4('LanServerRecord', False) then Item.FFlags := Item.FFlags or $02;
        if N.Sub_008967B4('LanClientExecute', False) then Item.FFlags := Item.FFlags or $08;
        if N.Sub_008967B4('UsedFile', False) then Item.FFlags := Item.FFlags or $10;
        Item.FUsedFileName := N.Sub_00896BAC('UsedFileName', '');
        if Item.Sub_00864888 then
          Item.Sub_00864DA0
        else
          N.Sub_008978C0('Code', TXDWSState(Item).FCode, True);
        Item.FChanged := False;
      end;
    end;
  X.Free;
end;

procedure TXStateMachine.Sub_0086333C(Stream: TStream);
var
  I: Integer;
  Doc: TOSWParserEx;
  It: TXBaseState;
  N: TOSWParserStruct;
begin
  Doc := TOSWParserEx.Create;
  for I := 0 to Sub_00863B54 - 1 do
  begin
    It := Sub_00863AA0(I);
    N := Doc.Sub_00899DBC(nil, '', '', '');
    N.Sub_008971C4('Name', It.FName);
    if not It.Sub_00864888 then
      N.Sub_00897C50('Description', It.FDescription, True);
    if (It.FFlags and $01) <> 0 then N.Sub_00896E90('ScenarioRecord', True);
    if (It.FFlags and $04) <> 0 then N.Sub_00896E90('LanClientRecord', True);
    if (It.FFlags and $02) <> 0 then N.Sub_00896E90('LanServerRecord', True);
    if (It.FFlags and $08) <> 0 then N.Sub_00896E90('LanClientExecute', True);
    if (It.FFlags and $10) <> 0 then N.Sub_00896E90('UsedFile', True);
    N.Sub_008971C4('UsedFileName', It.FUsedFileName);
    if It.Sub_00864888 then
    begin
      if It.FChanged then
        It.Sub_00864F34;
    end
    else
      N.Sub_00897B0C('Code', TXDWSState(It).FCode, True);
    It.FChanged := False;
  end;
  N := Doc.Sub_00899DBC(nil, '', '', '');
  N.Sub_008971C4('CurrentState', Sub_00863B2C);
  N.Sub_00896E90('SaveVariables', FSaveVariables);
  if FSaveVariables then
    FStack.Sub_00866078(N.Sub_00895430('Variables'));
  Doc.Sub_00899ADC(Stream);
  Doc.Free;
end;

{ Save: Count (4), per state: own (4: 1/0) [Name, Description, Code text (strings), Flags (1),
  UsedFile: UsedFileName (string)], current state name (string), stack. }
procedure TXStateMachine.Sub_00863620(Stream: TStream);
var
  I, N: Integer;
  S: TXBaseState;
begin
  if Stream <> nil then
  begin
    N := Sub_00863B54;
    Stream.Write(N, 4);
    for I := 0 to Sub_00863B54 - 1 do
    begin
      S := Sub_00863AA0(I);
      if S.Sub_008647A0 = Self then
      begin
        N := 1;
        Stream.Write(N, 4);
        ValueReader.Sub_00846A88(Stream, S.FName);
        ValueReader.Sub_00846A88(Stream, S.FDescription);
        ValueReader.Sub_00846A88(Stream, TXDWSState(S).FCode.Text);
        Stream.Write(S.FFlags, 1);
        if S.Sub_00864888 then
        begin
          ValueReader.Sub_00846A88(Stream, S.FUsedFileName);
          if S.FChanged then
            S.Sub_00864F34;
        end;
        S.FChanged := False;
      end
      else
      begin
        N := 0;
        Stream.Write(N, 4);
      end;
    end;
    ValueReader.Sub_00846A88(Stream, Sub_00863B2C);
    FStack.Sub_008658DC(Stream, Self);
  end;
end;

procedure TXStateMachine.Sub_00863780(Stream: TStream);
var
  Name: AnsiString;
  K, N, I: Integer;
  S: TXBaseState;
begin
  if Stream <> nil then
  begin
    Sub_00862918;
    Stream.Read(N, 4);
    for I := 0 to N - 1 do
    begin
      Stream.Read(K, 4);
      if K = 1 then
      begin
        S := TXDWSState.Create;
        Sub_00863B5C(S);
        S.FName := ValueReader.Sub_00846A44(Stream);
        S.FDescription := ValueReader.Sub_00846A44(Stream);
        TXDWSState(S).FCode.Text := ValueReader.Sub_00846A44(Stream);
        Stream.Read(S.FFlags, 1);
        if S.Sub_00864888 then
        begin
          S.FUsedFileName := ValueReader.Sub_00846A44(Stream);
          S.Sub_00864DA0;
        end;
        S.FChanged := False;
      end;
    end;
    Name := ValueReader.Sub_00846A44(Stream);
    Sub_00863A38(Name);
    FStack.Sub_00865A2C(Stream, Self);
  end;
end;

procedure TXStateMachine.Sub_008638E0(const StateName: AnsiString);
var
  I: Integer;
  Save: TXStateMachine;
begin
  I := Sub_00863C3C(StateName);
  if (I >= 0) and XDMScript.Sub_00705944.F4C.FRecordManager.Sub_00732414(Self, I) then
  begin
    Save := XDMScript.Sub_00705944.F50;
    XDMScript.Sub_00705944.F50 := Self;
    Sub_00863AA0(I).Sub_00864AEC;
    XDMScript.Sub_00705944.F50 := Save;
  end;
end;

procedure TXStateMachine.Sub_00863934(Index: Integer);
var
  Save: TXStateMachine;
begin
  if (Index >= 0) and XDMScript.Sub_00705944.F4C.FRecordManager.Sub_00732414(Self, Index) then
  begin
    Save := XDMScript.Sub_00705944.F50;
    XDMScript.Sub_00705944.F50 := Self;
    Sub_00863AA0(Index).Sub_00864AEC;
    XDMScript.Sub_00705944.F50 := Save;
  end;
end;

procedure TXStateMachine.Sub_00863984;
var
  Old: TXStateMachine;
begin
  if (FCurrentState <> nil) and XDMScript.Sub_00705944.F4C.FRecordManager.Sub_00732414(Self, FField0198) then
  begin
    Old := XDMScript.Sub_00705944.F50;
    XDMScript.Sub_00705944.F50 := Self;
    FCurrentState.Sub_00864AEC;
    XDMScript.Sub_00705944.F50 := Old;
  end;
end;

procedure TXStateMachine.Sub_008639CC;
var
  Old: TXStateMachine;
begin
  if FCurrentState <> nil then
  begin
    Old := XDMScript.Sub_00705944.F50;
    XDMScript.Sub_00705944.F50 := Self;
    FCurrentState.Sub_00864AEC;
    XDMScript.Sub_00705944.F50 := Old;
  end;
end;

procedure TXStateMachine.Sub_008639FC;
var
  I: Integer;
begin
  for I := Sub_00863B54 - 1 downto 0 do
    if Sub_00863AA0(I).Sub_008647A0 = Self then
      Sub_00863AA0(I).Sub_00864D68;
end;

procedure TXStateMachine.Sub_00863A38(const Name: AnsiString);
begin
  Sub_00863A54(Sub_00863C3C(Name));
end;

procedure TXStateMachine.Sub_00863A54(Index: Integer);
begin
  Sub_00863AF4(Index);
end;

procedure TXStateMachine.Sub_00863A5C;
begin
  Sub_00863A54(0);
end;

procedure TXStateMachine.Sub_00863A64;
var
  I: Integer;
begin
  for I := Sub_00863B54 - 1 downto 0 do
    if not Sub_00863AA0(I).FCompiled then
      Sub_00863AA0(I).Sub_00864C6C;
end;

function TXStateMachine.Sub_00863AA0(Index: Integer): TXBaseState;
begin
  if (Index >= 0) and (Index < Sub_00863B54) then
    Result := TXBaseState(FStates.Sub_0089DF30(Index))
  else
    Result := nil;
end;

procedure TXStateMachine.Sub_00863AC8(State: TXBaseState);
begin
  if (State <> nil) and ((State.FOwner = FField0572) or (State.FOwner = Self)) then
  begin
    FCurrentState := State;
    FField0198 := State.FIndex;
  end
  else if State = nil then
  begin
    FCurrentState := nil;
    FField0198 := -1;
  end;
end;

procedure TXStateMachine.Sub_00863AF4(Index: Integer);
begin
  if (Index >= 0) and (Index < Sub_00863B54) then
  begin
    FCurrentState := TXBaseState(FStates.Sub_0089DF30(Index));
    FField0198 := Index;
    Exit;
  end;
  FCurrentState := nil;
  FField0198 := -1;
end;

function TXStateMachine.Sub_00863B2C: AnsiString;
begin
  if FCurrentState <> nil then
    Result := FCurrentState.FName
  else
    Result := '';
end;

function TXStateMachine.Sub_00863B54: Integer;
begin
  Result := FStates.Count;
end;

procedure TXStateMachine.Sub_00863B5C(State: TXBaseState);
begin
  if State.Sub_008647A0 = nil then
  begin
    State.Sub_0086479C(Self);
    State.FIndex := FStates.Count;
  end;
  FStates.Sub_0089DD90(State);
end;

function TXStateMachine.Sub_00863B8C: TXBaseState;
begin
  Result := TXDWSState.Create;
  Sub_00863B5C(Result);
end;

procedure TXStateMachine.Sub_00863BAC;
var
  I: Integer;
begin
  for I := Sub_00863B54 - 1 downto 0 do
  begin
    if Sub_00863AA0(I).Sub_008647A0 = Self then
    begin
      Sub_00863AA0(I).Sub_0086479C(nil);
      Sub_00863AA0(I).Free;
    end;
    { PORT: the freed object is still the list item here, as native; Sub_00863AA0 inlined (its cast,
      checked with -CR, would read the freed object) }
    FStates.Sub_0089E038(FStates.Sub_0089DF30(I));
  end;
end;

procedure TXStateMachine.Sub_00863C0C(State: TXBaseState);
begin
  FStates.Sub_0089E038(State);
  if State.Sub_008647A0 <> Self then
    Exit;
  State.Sub_0086479C(nil);
  State.Free;
end;

function TXStateMachine.Sub_00863C3C(const Name: AnsiString): Integer;
var
  State: TXBaseState;
  I: Integer;
begin
  Result := FLastIndex;
  State := Sub_00863AA0(FLastIndex);
  if (State <> nil) and SameText(State.FName, Name) then
    Exit;
  FLastIndex := -1;
  for I := 0 to Sub_00863B54 - 1 do
    if SameText(Sub_00863AA0(I).FName, Name) then
    begin
      FLastIndex := I;
      Break;
    end;
  Result := FLastIndex;
  if (Result = -1) and (Name <> '') then
    debug.Sub_008CEC54('error (%s): TXStateMachine.IndexOfState(%s)', [FFileScript, Name]);
end;

function TXStateMachine.Sub_00863D4C(const Name: AnsiString): TXBaseState;
var
  I: Integer;
begin
  Result := Sub_00863AA0(FLastIndex);
  if (Result = nil) or not SameText(Result.FName, Name) then
  begin
    FLastIndex := -1;
    Result := nil;
    for I := 0 to Sub_00863B54 - 1 do
      if SameText(Sub_00863AA0(I).FName, Name) then
      begin
        FLastIndex := I;
        Result := Sub_00863AA0(I);
        Break;
      end;
    if (Result = nil) and (Name <> '') then
      debug.Sub_008CEC54('error (%s): TXStateMachine.StateByName(%s)', [FFileScript, Name]);
  end;
end;

function TXStateMachine.Sub_00863E74(Index: Integer): AnsiString;
begin
  if (Index >= 0) and (Index < FStates.Count) then
    Result := Sub_00863AA0(Index).FName
  else
    Result := '';
end;

procedure TXStateMachine.Sub_00863EAC(Index1, Index2: Integer);
begin
  FStates.Sub_0089DEC0(Index1, Index2);
end;

procedure TXStateMachine.Sub_00863EB8(Source: TXStateMachine);
var
  I: Integer;
begin
  if Source <> nil then
  begin
    Sub_008628BC;
    FField0842 := Source.FField0842;
    FSaveVariables := Source.FSaveVariables;
    for I := 0 to Source.Sub_00863B54 - 1 do
      Sub_00863B5C(Source.Sub_00863AA0(I));
    FStack.Sub_00865708(Source.FStack);
    FFileScript := Source.FFileScript;
    if Source.FCurrentState <> nil then
      Sub_00863A38(Source.Sub_00863B2C)
    else
      Sub_00863A54(-1);
    if Source.FField0572 = nil then
      FField0572 := Source
    else
      FField0572 := Source.FField0572;
    if Source.FArgs = nil then
      Sub_0086459C
    else
    begin
      Sub_0086457C;
      FArgs.Sub_008661B0(Source.FArgs);
    end;
  end;
end;

function TXStateMachine.Sub_00863FB4(const Key: AnsiString): AnsiString;
begin
  Result := FStack.Sub_008653E4(Key);
end;

procedure TXStateMachine.Sub_00863FD0(const Key, Value: AnsiString);
begin
  FStack.Sub_00865458(Key, Value);
end;

function TXStateMachine.Sub_00863FDC(const Key: AnsiString): Single;
begin
  Result := OSWUtils.Sub_0089A5D4(FStack.Sub_008653E4(Key), 0);
end;

procedure TXStateMachine.Sub_00864040(const Key: AnsiString; Value: Single);
var
  S: AnsiString;
begin
  S := OSWUtils.Sub_0089A60C(Value);
  FStack.Sub_00865458(Key, S);
end;

function TXStateMachine.Sub_0086409C(const Key: AnsiString): Integer;
begin
  Result := D7StrToIntDef(FStack.Sub_008653E4(Key), 0);
end;

procedure TXStateMachine.Sub_008640F4(const Key: AnsiString; Value: Integer);
var
  S: AnsiString;
begin
  S := IntToStr(Value);
  FStack.Sub_00865458(Key, S);
end;

function TXStateMachine.Sub_0086414C(const Key: AnsiString): Boolean;
var
  S: AnsiString;
begin
  S := FStack.Sub_008653E4(Key);
  Result := (S = '1') or SameText(S, 'true');
end;

procedure TXStateMachine.Sub_008641D8(const Key: AnsiString; Value: Boolean);
begin
  if Value then
    FStack.Sub_00865458(Key, '1')
  else
    FStack.Sub_00865458(Key, '0');
end;

function TXStateMachine.Sub_00864210(Index: Integer): AnsiString;
begin
  Result := FStack.Sub_008653AC(Index);
end;

procedure TXStateMachine.Sub_0086422C(Index: Integer; const Value: AnsiString);
begin
  FStack.Sub_00865418(Index, Value);
end;

function TXStateMachine.Sub_00864238(Index: Integer): Single;
begin
  Result := OSWUtils.Sub_0089A5D4(FStack.Sub_008653AC(Index), 0);
end;

procedure TXStateMachine.Sub_0086429C(Index: Integer; Value: Single);
var
  S: AnsiString;
begin
  S := OSWUtils.Sub_0089A60C(Value);
  FStack.Sub_00865418(Index, S);
end;

function TXStateMachine.Sub_008642F8(Index: Integer): Integer;
begin
  Result := D7StrToIntDef(FStack.Sub_008653AC(Index), 0);
end;

procedure TXStateMachine.Sub_00864350(Index: Integer; Value: Integer);
var
  S: AnsiString;
begin
  S := IntToStr(Value);
  FStack.Sub_00865418(Index, S);
end;

function TXStateMachine.Sub_008643A8(Index: Integer): Boolean;
begin
  Result := (FStack.Sub_008653AC(Index) = '1') or SameText(FStack.Sub_008653AC(Index), 'true');
end;

procedure TXStateMachine.Sub_0086444C(Index: Integer; Value: Boolean);
begin
  if Value then
    FStack.Sub_00865418(Index, '1')
  else
    FStack.Sub_00865418(Index, '0');
end;

function TXStateMachine.Sub_00864484(Index: Integer): AnsiString;
begin
  Result := FStack.Sub_00865374(Index);
end;

procedure TXStateMachine.Sub_008644A0(Index: Integer; const Value: AnsiString);
begin
  FStack.Sub_00865508(Index, Value);
end;

function TXStateMachine.Sub_008644AC: Integer;
begin
  Result := FStack.Sub_00865328;
end;

procedure TXStateMachine.Sub_008644B8(NewCount: Integer);
begin
  if NewCount < FStack.Sub_00865328 then
  begin
    while NewCount < FStack.Sub_00865328 do
      FStack.Sub_0086581C(FStack.Sub_00865328 - 1);
  end
  else
    while NewCount > FStack.Sub_00865328 do
      FStack.Sub_00865534('', '');
end;

function TXStateMachine.Sub_0086450C(const Key: AnsiString): Boolean;
begin
  Result := FStack.Sub_00865338(Key) >= 0;
end;

function TXStateMachine.Sub_00864524(Index: Integer): Boolean;
begin
  if (Index < 0) or (Index >= FStack.Sub_00865328) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TXStateMachine.Sub_00864544: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := Sub_00863B54 - 1 downto 0 do
    if Sub_00863AA0(I).FChanged then
    begin
      Result := True;
      Break;
    end;
end;

function TXStateMachine.Sub_0086457C: TXStateMachineArgs;
begin
  if FArgs = nil then
    FArgs := TXStateMachineArgs.Create(Self);
  Result := FArgs;
end;

procedure TXStateMachine.Sub_0086459C;
begin
  if FArgs <> nil then
  begin
    FArgs.Free;
    FArgs := nil;
  end;
end;

function TXStateMachine.Sub_008645B4: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := Sub_00863B54 - 1 downto 0 do
    Inc(Result, Sub_00863AA0(I).Sub_00864894);   { slot +30 }
end;

function TXStateMachine.Sub_008645E8: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := Sub_00863B54 - 1 downto 0 do
    Result := Result + Sub_00863AA0(I).Sub_00864898;   { slot +34 }
end;

function TXStateMachine.Sub_0086461C: AnsiString;
var
  I, A, B: Integer;
begin
  Result := '';
  for I := 0 to Sub_00863B54 - 1 do
  begin
    A := Sub_00863AA0(I).Sub_00864890;
    B := Sub_00863AA0(I).Sub_00864894;
    Result := Result + XHash.Sub_006BE410(A, B);
  end;
  Result := XHash.Sub_006BE484(Result);
end;

function TXStateMachine.Sub_008646D8: AnsiString;
var
  I: Integer;
begin
  Result := '';
  for I := 0 to Sub_00863B54 - 1 do
    if Sub_00863AA0(I) is TXDWSState then
      Result := Result + XHash.Sub_006BE484(TXDWSState(Sub_00863AA0(I)).FCode.Text);
  Result := XHash.Sub_006BE484(Result);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXBaseState }

constructor TXBaseState.Create;
begin
  inherited Create;
  FOwner := nil;
  FName := 'NewState';
  FDescription := '';
  FCompiled := False;
  FFlags := 0;
  FUsedFileName := '';
  FIndex := -1;
end;

destructor TXBaseState.Destroy;
begin
  inherited Destroy;
end;

procedure TXBaseState.Sub_00864850(Source: TXBaseState);
begin
  if Source = nil then
    Exit;
  FName := Source.FName;
  FDescription := Source.FDescription;
  FFlags := Source.FFlags;
  FUsedFileName := Source.FUsedFileName;
end;

function TXBaseState.Sub_00864890: Integer;
begin
  Result := 0;
end;

function TXBaseState.Sub_00864894: Integer;
begin
  Result := 0;
end;

function TXBaseState.Sub_00864898: Integer;
begin
  Result := 0;
end;

procedure TXBaseState.Sub_0086479C(Value: TXStateMachine);
begin
  FOwner := Value;
end;

function TXBaseState.Sub_008647A0: TXStateMachine;
begin
  Result := FOwner;
end;

function TXBaseState.Sub_00864888: Boolean;
begin
  Result := (FFlags and $10) <> 0;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXDWSState }

constructor TXDWSState.Create;
begin
  inherited Create;
  FCode := TStringList.Create;
  FCode.OnChange := Sub_008649D8;
  FChanged := True;
  FProgram := nil;
  FCompiled := False;
  FOwner := nil;
  FBreakpoints := nil;
  FField0108 := nil;
end;

destructor TXDWSState.Destroy;
begin
  Sub_00864D68;
  FCode.Free;
  FBreakpoints := nil;
  Sub_00865118;
  inherited Destroy;
end;

procedure TXDWSState.Sub_00864850(Source: TXBaseState);
begin
  Sub_0086489C(Source);
end;

procedure TXDWSState.Sub_0086489C(Source: TXBaseState);
var
  S: AnsiString;
begin
  inherited Sub_00864850(Source);
  if Source is TXDWSState then
  begin
    S := TXDWSState(Source).FCode.Text;
    FCode.Text := S;
    FChanged := False;
    Sub_00864D68;
  end;
end;

procedure TXDWSState.Sub_008649D8(Sender: TObject);
begin
  FChanged := True;
  if XDMScript.Sub_0070599C then
    XDMScript.Sub_00705944.Sub_0070EA28;   { 0x8649EF: EDX = Self is not read by 0x70EA28 }
end;

function TXDWSState.Sub_008649F8: Cardinal;
begin
  if Sub_00864A80 then
    Result := cDWSDebug
  else
    Result := cDWSNoDebug;
  if Sub_00864A3C then
    Result := cDWSRange or Result;
end;

function TXDWSState.Sub_00864A3C: Boolean;
begin
  Result := (FFlags and cStateFlagRange) <> 0;
end;

procedure TXDWSState.Sub_00864A44(Value: Boolean);
begin
  if Value <> Sub_00864A3C then
  begin
    if Value then
      FFlags := FFlags or cStateFlagRange
    else
      FFlags := FFlags and not cStateFlagRange;
    FCompiled := False;
  end;
end;

function TXDWSState.Sub_00864A80: Boolean;
begin
  Result := (FFlags and cStateFlagDebug) <> 0;
end;

procedure TXDWSState.Sub_00864A88(Value: Boolean);
begin
  if Value <> Sub_00864A80 then
  begin
    if Value then
      FFlags := FFlags or cStateFlagDebug
    else
      FFlags := FFlags and not cStateFlagDebug;
    FCompiled := False;
  end;
end;

procedure TXDWSState.Sub_00864AC4(AProgram: TDSBaseObject);
begin
  Sub_00864D68;
  FProgram := AProgram;
  FCompiled := True;
  if FProgram = nil then
    Exit;
  TDSProgram(FProgram).F60 := Self;
  Sub_00865130;
end;

{ PORT: the native code pushes the argument pointers (index Count-1 first, so index 0 is the first parameter) and
  calls the compiled script procedure (stdcall, callee pops); here the call is made through typed stdcall
  procedure pointers by count. }
type
  TXStateProc0 = procedure; stdcall;
  TXStateProc1 = procedure(A0: Pointer); stdcall;
  TXStateProc2 = procedure(A0, A1: Pointer); stdcall;
  TXStateProc3 = procedure(A0, A1, A2: Pointer); stdcall;
  TXStateProc4 = procedure(A0, A1, A2, A3: Pointer); stdcall;
  TXStateProc5 = procedure(A0, A1, A2, A3, A4: Pointer); stdcall;
  TXStateProc6 = procedure(A0, A1, A2, A3, A4, A5: Pointer); stdcall;
  TXStateProc7 = procedure(A0, A1, A2, A3, A4, A5, A6: Pointer); stdcall;
  TXStateProc8 = procedure(A0, A1, A2, A3, A4, A5, A6, A7: Pointer); stdcall;
  TXStateProc9 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8: Pointer); stdcall;
  TXStateProc10 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9: Pointer); stdcall;
  TXStateProc11 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10: Pointer); stdcall;
  TXStateProc12 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11: Pointer); stdcall;
  TXStateProc13 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12: Pointer); stdcall;
  TXStateProc14 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13: Pointer); stdcall;
  TXStateProc15 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14: Pointer); stdcall;
  TXStateProc16 = procedure(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15: Pointer); stdcall;

procedure CallStateProc(Code: Pointer; const A: array of Pointer);
begin
  case Length(A) of
    0: TXStateProc0(Code)();
    1: TXStateProc1(Code)(A[0]);
    2: TXStateProc2(Code)(A[0], A[1]);
    3: TXStateProc3(Code)(A[0], A[1], A[2]);
    4: TXStateProc4(Code)(A[0], A[1], A[2], A[3]);
    5: TXStateProc5(Code)(A[0], A[1], A[2], A[3], A[4]);
    6: TXStateProc6(Code)(A[0], A[1], A[2], A[3], A[4], A[5]);
    7: TXStateProc7(Code)(A[0], A[1], A[2], A[3], A[4], A[5], A[6]);
    8: TXStateProc8(Code)(A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7]);
    9: TXStateProc9(Code)(A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7], A[8]);
    10: TXStateProc10(Code)(A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7], A[8], A[9]);
    11: TXStateProc11(Code)(A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7], A[8], A[9], A[10]);
    12: TXStateProc12(Code)(A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7], A[8], A[9], A[10], A[11]);
    13: TXStateProc13(Code)(A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7], A[8], A[9], A[10], A[11], A[12]);
    14: TXStateProc14(Code)(A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7], A[8], A[9], A[10], A[11], A[12],
      A[13]);
    15: TXStateProc15(Code)(A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7], A[8], A[9], A[10], A[11], A[12],
      A[13], A[14]);
  else
    TXStateProc16(Code)(A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7], A[8], A[9], A[10], A[11], A[12],
      A[13], A[14], A[15]); { PORT: more than 16 script arguments not supported }
  end;
end;

procedure TXDWSState.Sub_00864AEC;
var
  Code: Pointer;
  Converter: TXStateMachineArgs;
  Args: array of Pointer;
  I: Integer;
begin
  if not FCompiled then
    Sub_00864C6C;
  if FProgram <> nil then
    if (FField0108 = nil) or (FField0108.Count = 0) then
      TDSProgram(FProgram).Sub_0051D464
    else if TDSProgram(FProgram).Address <> nil then
    begin
      Code := TDSProgram(FProgram).Address;
      Converter := XDMScript.Sub_00705944.F50.Sub_0086457C;
      SetLength(Args, FField0108.Count);
      for I := FField0108.Count - 1 downto 0 do
        Args[I] := Converter.Sub_00866BB4(FField0108.Sub_004AA618(I));
      CallStateProc(Code, Args);
    end;
end;

procedure TXDWSState.Sub_00864B74(Machine: TXStateMachine);
var
  Old: TXStateMachine;
begin
  if XDMScript.Sub_00705944.F4C.FRecordManager.Sub_00732414(Machine, FIndex) then
  begin
    Old := XDMScript.Sub_00705944.F50;
    XDMScript.Sub_00705944.F50 := Machine;
    Sub_00864AEC;
    XDMScript.Sub_00705944.F50 := Old;
  end;
end;

procedure TXDWSState.Sub_00864BB8(Machine: TXStateMachine; AOwner: TObject);
var
  SavedOwner: TObject;
  Old: TXStateMachine;
begin
  if XDMScript.Sub_00705944.F4C.FRecordManager.Sub_00732414(Machine, FIndex) then
  begin
    SavedOwner := Machine.FField0842;
    Machine.FField0842 := AOwner;
    Old := XDMScript.Sub_00705944.F50;
    XDMScript.Sub_00705944.F50 := Machine;
    Sub_00864AEC;
    XDMScript.Sub_00705944.F50 := Old;
    Machine.FField0842 := SavedOwner;
  end;
end;

procedure TXDWSState.Sub_00864C08(Machine: TXStateMachine);
var
  Old: TXStateMachine;
begin
  Old := XDMScript.Sub_00705944.F50;
  XDMScript.Sub_00705944.F50 := Machine;
  Sub_00864AEC;
  XDMScript.Sub_00705944.F50 := Old;
end;

procedure TXDWSState.Sub_00864C34(Machine: TXStateMachine; AOwner: TObject);
var
  SavedOwner: TObject;
  Old: TXStateMachine;
begin
  SavedOwner := Machine.FField0842;
  Machine.FField0842 := AOwner;
  Old := XDMScript.Sub_00705944.F50;
  XDMScript.Sub_00705944.F50 := Machine;
  Sub_00864AEC;
  XDMScript.Sub_00705944.F50 := Old;
  Machine.FField0842 := SavedOwner;
end;

procedure TXDWSState.Sub_00864C6C;
var
  Text: AnsiString;
  Options: Cardinal;
begin
  Sub_00864D68;
  if Length(Trim(FCode.Text)) > 0 then
  begin
    Text := FCode.Text;
    Options := Sub_008649F8;
    OC3Diag.DiagCompileContext := 'script state ''' + FName + '''';  { PORT }
    { PORT: the file that holds the code: the state's own file (.inc), else the machine's file (.aix) }
    if Sub_00864888 and (FUsedFileName <> '') then
      OC3Diag.DiagCompileCodeFile := FUsedFileName
    else if FOwner <> nil then
      OC3Diag.DiagCompileCodeFile := FOwner.FFileScript
    else
      OC3Diag.DiagCompileCodeFile := '';
    FProgram := XDMScript.Sub_00705944.Sub_0070653C(Text, Options);
    OC3Diag.DiagCompileContext := '';
    OC3Diag.DiagCompileCodeFile := '';
    FField0176 := XDMScript.Sub_00705944.F48;
  end;
  FCompiled := True;
  if FProgram <> nil then
  begin
    TDSProgram(FProgram).F60 := Self;
    Sub_00865130;
    if FField0176 then
      debug.Sub_008CEC54('Compile script error: %s', [FName]);
  end;
end;

procedure TXDWSState.Sub_00864D68;
var
  P: TDSBaseObject;
begin
  P := FProgram;
  if (P <> nil) and (TDSBaseObject(XDMScript.Sub_00705944.F94) <> P) then
    FProgram.Free;
  FProgram := nil;
  FField0176 := False;
  FCompiled := False;
  Sub_00865108;
end;

function TXDWSState.Sub_00864DA0: Boolean;
var
  X: TOSWParserEx;
  I: Integer;
begin
  Result := False;
  if Sub_00864888 and OSWApplicationFileIO.Sub_004C3618(FUsedFileName) then
  begin
    X := TOSWParserEx.Create;
    try
      X.Sub_008990CC(FUsedFileName);
      for I := 0 to X.Sub_0089909C - 1 do
        if SameText(X.Sub_008990A4(I).Sub_00896BAC('Name', ''), FName) then
        begin
          if X.Sub_008990A4(I).Sub_0089847C('Description') then
            FDescription := X.Sub_008990A4(I).Sub_00897A90('Description', FDescription, True);
          X.Sub_008990A4(I).Sub_008978C0('Code', FCode, True);
          FChanged := False;
          Result := True;
          Break;
        end;
    finally
      X.Free;
    end;
  end;
end;

function TXDWSState.Sub_00864F34: Boolean;
var
  R: TOSWParserEx;
  I: Integer;
  N: TOSWParserStruct;
begin
  Result := False;
  if Sub_00864888 and (FUsedFileName <> '') then
  begin
    N := nil;
    R := TOSWParserEx.Create;
    try
      if OSWApplicationFileIO.Sub_004C3618(FUsedFileName) then
      begin
        R.Sub_008990CC(FUsedFileName);
        for I := 0 to R.Sub_0089909C - 1 do
          if SameText(R.Sub_008990A4(I).Sub_00896BAC('Name', ''), FName) then
          begin
            N := R.Sub_008990A4(I);
            Break;
          end;
      end;
      R.FWriting := True;
      if N = nil then
        N := R.Sub_00899DBC(nil, '', '', '');
      N.Sub_008971C4('Name', FName);
      N.Sub_00897C50('Description', FDescription, True);
      N.Sub_00897B0C('Code', FCode, True);
      R.Sub_0089940C(FUsedFileName);
      FChanged := False;
      Result := True;
    finally
      R.Free;
    end;
  end;
end;

function TXDWSState.Sub_008650D0: Integer;
begin
  if FField0108 <> nil then
    Result := FField0108.Count
  else
    Result := 0;
end;

function TXDWSState.Sub_008650E0: TIntegerList;
begin
  if FField0108 = nil then
  begin
    FField0108 := TIntegerList.Create;
    FField0108.ClearReleasesMemory := False;
  end;
  Result := FField0108;
end;

procedure TXDWSState.Sub_00865108;
begin
  if FField0108 <> nil then
    FField0108.Sub_004A96C4;
end;

procedure TXDWSState.Sub_00865118;
begin
  if FField0108 <> nil then
  begin
    FField0108.Free;
    FField0108 := nil;
  end;
end;

procedure TXDWSState.Sub_00865130;
var
  I: Integer;
  P: TDSProgram;
  V: TDSBaseDataObject;
begin
  P := TDSProgram(FProgram);
  if (P <> nil) and (P.Sub_00520F94 > 0) and (FOwner <> nil) then
  begin
    if FField0108 = nil then
      Sub_008650E0
    else
      Sub_00865108;
    FOwner.Sub_0086457C;
    for I := 0 to P.Sub_00520F94 - 1 do
    begin
      V := TDSBaseDataObject(P.Sub_00520F58(I));
      FField0108.Sub_004AA56C(FOwner.FArgs.Sub_00866E34(V.FName, V.FDataType.FName,
        V.FDataType.Sub_0051FBD0));
    end;
  end
  else
    Sub_00865108;
end;

function TXDWSState.Sub_008651E0(Value: Integer): Integer;
begin
  if FField0108 <> nil then
    Result := FField0108.Sub_004AA714(Value)
  else
    Result := -1;
end;

function TXDWSState.Sub_008651F4(const Name: AnsiString; Size: Integer): Integer;
var
  I: Integer;
begin
  if (FField0108 <> nil) and (FOwner <> nil) and (FOwner.FArgs <> nil) then
  begin
    I := FOwner.FArgs.Sub_00866D60(Name, Size);
    if I <> -1 then
      Result := Sub_008651E0(I)
    else
      Result := -1;
  end
  else
    Result := -1;
end;

function TXDWSState.Sub_00865234: Integer;
begin
  if FProgram <> nil then
    Result := Integer(PtrInt(TDSProgram(FProgram).F4C))   { code buffer address (32-bit in the game) }
  else
    Result := 0;
end;

function TXDWSState.Sub_00865244: Integer;
begin
  if FProgram <> nil then
    Result := TDSProgram(FProgram).F5C
  else
    Result := 0;
end;

function TXDWSState.Sub_00865254: Integer;
begin
  Result := Length(FCode.Text);
end;

function TXDWSState.Sub_00864890: Integer;
begin
  Result := Sub_00865234;
end;

function TXDWSState.Sub_00864894: Integer;
begin
  Result := Sub_00865244;
end;

function TXDWSState.Sub_00864898: Integer;
begin
  Result := Sub_00865254;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXStateMachineStack }

constructor TXStateMachineStack.Create;
begin
  FParserStruct := nil;
  inherited Create;
end;

destructor TXStateMachineStack.Destroy;
begin
  Sub_00865314;
  Sub_00866140;
  inherited Destroy;
end;

procedure TXStateMachineStack.Sub_00865314;
begin
  FItems := nil;
end;

function TXStateMachineStack.Sub_00865328: Integer;
begin
  Result := High(FItems) + 1;
end;

function TXStateMachineStack.Sub_00865338(const Key: AnsiString): Integer;
var
  I: Integer;
begin
  for I := High(FItems) downto 0 do
    if SameText(FItems[I].Name, Key) then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;

function TXStateMachineStack.Sub_00865374(Index: Integer): AnsiString;
begin
  if (Index >= 0) and (Index < Sub_00865328) then
    Result := FItems[Index].Name
  else
    Result := '';
end;

function TXStateMachineStack.Sub_008653AC(Index: Integer): AnsiString;
begin
  if (Index >= 0) and (Index < Sub_00865328) then
    Result := FItems[Index].Value
  else
    Result := '';
end;

function TXStateMachineStack.Sub_008653E4(const Key: AnsiString): AnsiString;
var
  I: Integer;
begin
  I := Sub_00865338(Key);
  if I >= 0 then
    Result := FItems[I].Value
  else
    Result := '';
end;

procedure TXStateMachineStack.Sub_00865418(Index: Integer; const Value: AnsiString);
begin
  if (Index >= 0) and (Index < Sub_00865328) then
  begin
    FItems[Index].Value := Value;
    FItems[Index].Flag := cStackFlagsSet;
  end;
end;

procedure TXStateMachineStack.Sub_00865458(const Key, Value: AnsiString);
var
  I: Integer;
begin
  I := Sub_00865338(Key);
  if I >= 0 then
  begin
    FItems[I].Value := Value;
    FItems[I].Flag := cStackFlagsSet;
  end
  else
  begin
    SetLength(FItems, High(FItems) + 2);
    FItems[High(FItems)].Name := Key;
    FItems[High(FItems)].Value := Value;
    FItems[High(FItems)].Flag := cStackFlagsSet;
  end;
end;

procedure TXStateMachineStack.Sub_00865508(Index: Integer; const Value: AnsiString);
begin
  if (Index >= 0) and (Index < Sub_00865328) then
    FItems[Index].Value := Value;
end;

procedure TXStateMachineStack.Sub_00865534(const Key, Value: AnsiString);
var
  I: Integer;
begin
  if Key <> '' then
  begin
    I := Sub_00865338(Key);
    if I >= 0 then
    begin
      FItems[I].Value := Value;
      FItems[I].Flag := cStackFlagsSet;
    end
    else
    begin
      SetLength(FItems, High(FItems) + 2);
      FItems[High(FItems)].Name := Key;
      FItems[High(FItems)].Value := Value;
      FItems[High(FItems)].Flag := cStackFlagsSet;
    end;
  end
  else
  begin
    SetLength(FItems, High(FItems) + 2);
    FItems[High(FItems)].Name := Key;
    FItems[High(FItems)].Value := Value;
    FItems[High(FItems)].Flag := cStackFlagsSet;
  end;
end;

procedure TXStateMachineStack.Sub_0086565C(const Text: AnsiString);
var
  I: Integer;
begin
  I := Pos('=', Text);
  if I > 0 then
    Sub_00865534(Copy(Text, 1, I - 1), Copy(Text, I + 1, Length(Text)))
  else
    Sub_00865534(Text, '');
end;

procedure TXStateMachineStack.Sub_00865708(Source: TXStateMachineStack);
begin
  FItems := Source.FItems; { PORT: shares the dynamic array (reference assignment), as native }
  Sub_00866140;
  if Source.FParserStruct <> nil then
  begin
    FParserStruct := TOSWParserStruct.Create(nil);
    FParserStruct.Sub_00898270(Source.FParserStruct, False);
  end;
end;

procedure TXStateMachineStack.Sub_00865750(Dest: TPersistent);
var
  L: TStringList;
  I, N: Integer;
begin
  L := TStringList.Create;
  L.Capacity := Sub_00865328;
  N := Sub_00865328 - 1;
  for I := 0 to N do
    L.Add(FItems[I].Name + '=' + FItems[I].Value);
  Dest.Assign(L);
  L.Free;
end;

procedure TXStateMachineStack.Sub_0086581C(Index: Integer);
var
  I: Integer;
begin
  if (Index >= 0) and (Index < Sub_00865328) then
  begin
    for I := Index to Sub_00865328 - 2 do
      FItems[I] := FItems[I + 1];
    SetLength(FItems, High(FItems));
  end;
end;

function TXStateMachineStack.Sub_00865888(Index: Integer): AnsiString;
begin
  if (Index >= 0) and (Index < Sub_00865328) then
    Result := FItems[Index].Name + '=' + FItems[Index].Value
  else
    Result := '';
end;

{ Stack stream: header (4) = PackWords(Count, PackFlags(parser present, args present)); per item 'key=value'
  (native string) and the flag byte; then the parser structure and the argument values when flagged. }
procedure TXStateMachineStack.Sub_008658DC(Stream: TStream; Machine: TXStateMachine);
var
  Text: AnsiString;
  Header: Integer;
  ParserPresent, ArgsPresent: Boolean;
  Kind: Byte;
  I, N: Integer;
  Flags: SmallInt;
begin
  N := Sub_00865328;
  if (FParserStruct = nil) or (FParserStruct.Sub_008959B0 = 0) then
    ParserPresent := False
  else
    ParserPresent := True;
  ArgsPresent := (Machine <> nil) and (Machine.FArgs <> nil) and (Machine.FArgs.Sub_00866B88 <> 0);
  Flags := ValueReader.Sub_00848508(Byte(ParserPresent), Byte(ArgsPresent));
  Header := ValueReader.Sub_008484E4(SmallInt(N), Flags);
  Stream.Write(Header, 4);
  for I := 0 to Sub_00865328 - 1 do
  begin
    Text := Sub_00865888(I);
    ValueReader.Sub_00846A88(Stream, Text);
    Kind := FItems[I].Flag;
    Stream.Write(Kind, 1);
  end;
  if (FParserStruct <> nil) and (FParserStruct.Sub_008959B0 > 0) then
    FParserStruct.Sub_008982D4(Stream);
  if (Machine <> nil) and (Machine.FArgs <> nil) and (Machine.FArgs.Sub_00866B88 > 0) then
    Machine.FArgs.Sub_008661B8(Stream);
end;

procedure TXStateMachineStack.Sub_00865A2C(Stream: TStream; Machine: TXStateMachine);
var
  Text: AnsiString;
  I, Header: Integer;
  N: SmallInt;
  LoadParser, LoadArgs: Byte;
  Flags: SmallInt;
  Kind: Byte;
begin
  Sub_00865314;
  Sub_00866140;
  Stream.Read(Header, 4);
  N := ValueReader.Sub_008484F8(Header, 0);
  Flags := ValueReader.Sub_008484F8(Header, 1);
  for I := 0 to N - 1 do
  begin
    Text := ValueReader.Sub_008469D8(Stream);
    Sub_0086565C(Text);
    Stream.Read(Kind, 1);
    FItems[I].Flag := Kind; { PORT: indexed by the loop counter, as native }
  end;
  LoadParser := ValueReader.Sub_0084851C(Flags, 0);
  LoadArgs := ValueReader.Sub_0084851C(Flags, 1);
  if LoadParser = 1 then
  begin
    FParserStruct := TOSWParserStruct.Create(nil);
    FParserStruct.Sub_008983A4(Stream);
  end;
  if (LoadArgs = 1) and (Machine <> nil) then
    Machine.Sub_0086457C.Sub_008661C0(Stream);
end;

procedure TXStateMachineStack.Sub_00865B5C(Stream: TStream; Quote: Boolean);
var
  I: Integer;
  N, V, S: AnsiString;
begin
  for I := 0 to Sub_00865328 - 1 do
  begin
    V := FItems[I].Value;
    V := StringReplace(V, #13#10, '@', [rfReplaceAll]);
    if Quote then
      V := StringReplace(V, '"', '""', [rfReplaceAll]);
    N := FItems[I].Name;
    if Quote then
      S := N + ';"' + V + '"'
    else
      S := N + ';' + V;
    OSWUtils.Sub_0089A38C(Stream, S);
  end;
end;

procedure TXStateMachineStack.Sub_00865CD8(Stream: TStream; Append: Boolean);
var
  A, B, L: AnsiString;
  I, J: Integer;
begin
  if not Append then
    Sub_00865314;
  while Stream.Position < Stream.Size do
  begin
    L := OSWUtils.Sub_0089A22C(Stream);
    A := '';
    B := '';
    I := 1;
    if L[I] = '"' then
      I := 2;
    J := PosEx(';', L, I);
    if L[J - 1] = '"' then
      A := Copy(L, I, J - I - 1)
    else
      A := Copy(L, I, J - I);
    if Length(L) >= J + 1 then
      B := Copy(L, J + 1, Length(L));
    if (Length(A) >= 2) and (A[1] = '"') then
    begin
      A := StringReplace(A, '""', '"', [rfReplaceAll]);
      A := Copy(A, 2, Length(A) - 2);
    end;
    if (Length(B) >= 2) and (B[1] = '"') then
    begin
      B := StringReplace(B, '""', '"', [rfReplaceAll]);
      B := Copy(B, 2, Length(B) - 2);
    end;
    B := StringReplace(B, '@', #13#10, [rfReplaceAll]);
    Sub_00865534(A, B);
  end;
end;

procedure TXStateMachineStack.Sub_00865F30(Node: TOSWParserStruct);
var
  L, A: TOSWParserStruct;
  I: Integer;
begin
  Sub_00865314;
  A := Node;
  if (A <> nil) and (A.Sub_008959B0 > 0) then
    if A.Sub_00895D5C(0).Sub_008959B0 > 0 then
    begin
      L := A.Sub_008959F8('Names');
      A := A.Sub_008959F8('Values');
      if (L <> nil) and (A <> nil) then
        for I := 0 to L.Sub_008959B0 - 1 do
          Sub_00865458(L.Sub_00895D5C(I).FValue, A.Sub_00896BAC(L.Sub_00895D5C(I).FName, ''));
    end
    else
      for I := 0 to A.Sub_008959B0 - 1 do
        Sub_00865458(A.Sub_00895D5C(I).FName, A.Sub_00895D5C(I).FValue);
end;

procedure TXStateMachineStack.Sub_00866078(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node <> nil then
    for I := 0 to Sub_00865328 - 1 do
      Node.Sub_008971C4(FItems[I].Name, FItems[I].Value);
end;

function TXStateMachineStack.Sub_008660B8(Index: Integer): Byte;
begin
  if (Index >= 0) and (Index < Sub_00865328) then
    Result := FItems[Index].Flag
  else
    Result := cStackFlagsDefault;
end;

function TXStateMachineStack.Sub_008660E8(const Key: AnsiString): Boolean;
begin
  Result := Sub_00865338(Key) >= 0;
end;

function TXStateMachineStack.Sub_00866100(Index: Integer): Boolean;
begin
  if (Index < 0) or (Index >= Sub_00865328) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TXStateMachineStack.Sub_00866120: TOSWParserStruct;
begin
  if FParserStruct = nil then
    FParserStruct := TOSWParserStruct.Create(nil);
  Result := FParserStruct;
end;

procedure TXStateMachineStack.Sub_00866140;
begin
  FParserStruct.Free;
  FParserStruct := nil;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXStateMachineArgs }

constructor TXStateMachineArgs.Create(AOwner: TXStateMachine);
begin
  FOwner := AOwner;
  FArgInfos := nil;
  FValues := nil;
end;

destructor TXStateMachineArgs.Destroy;
begin
  Sub_00866AB0;
  inherited Destroy;
end;

procedure TXStateMachineArgs.Sub_008661B0(Source: TXStateMachineArgs);
begin
  Sub_00866AB0; { PORT: Source is not read, as native }
end;

procedure TXStateMachineArgs.Sub_008661B8(Stream: TStream);
begin
  Sub_008661C8(Stream);
end;

procedure TXStateMachineArgs.Sub_008661C0(Stream: TStream);
begin
  Sub_00866334(Stream);
end;

{ Values stream: count (4); per active value: zero (4) when not serializable, else type size (4), data size (4),
  archive index (4), [key, type name (strings) when the archive index is -1], the value data (script host). }
procedure TXStateMachineArgs.Sub_008661C8(Stream: TStream);
var
  Data: Pointer;
  ValueType: TDSTypeBase;
  Count, Size, I: Integer;
  Info: TXArgInfo;
begin
  if Sub_00866B88 = 0 then
    Count := 0
  else
    Count := Sub_00866D04;
  Stream.Write(Count, 4);
  for I := 0 to Sub_00866B88 - 1 do
  begin
    Info := Sub_00866D3C(I);
    if Info.FActive then
    begin
      Data := Sub_00866B98(I);
      if (Data = nil) or (Info.FSize = 0) or (XDMScript.Sub_00705944 = nil) then
        OSWApplicationFileIO.Sub_004C31D4(Stream, 4)
      else
      begin
        ValueType := XDMScript.Sub_00705944.Sub_007071F0(Info.FTypeName, nil);
        if ValueType = nil then
          OSWApplicationFileIO.Sub_004C31D4(Stream, 4)
        else
        begin
          Size := XDMScript.Sub_00705944.Sub_0070B220(ValueType, Data, Info.FKey, FOwner, True);
          Stream.Write(Info.FSize, 4);
          Stream.Write(Size, 4);
          Stream.Write(Info.FSaveIndex, 4);
          if Info.FSaveIndex = -1 then
          begin
            ValueReader.Sub_00846A88(Stream, Info.FKey);
            ValueReader.Sub_00846A88(Stream, Info.FTypeName);
          end;
          XDMScript.Sub_00705944.Sub_0070B3B4(Stream, ValueType, Data, Info.FKey, FOwner, True);
        end;
      end;
    end;
  end;
end;

procedure TXStateMachineArgs.Sub_00866334(Stream: TStream);
const
  cNotFound = 'LoadDataFromStream() - serialized type of argument not found: ';
  cInvalid = 'LoadDataFromStream() - invalid serialized type of argument: ';
var
  Entry: TXArgInfo;
  Data: Pointer;
  SavedType, Current: TDSBaseObject;
  Name, TypeName: AnsiString;
  States: TXStateMachineArgs;
  Count, Index, TypeSize, DataSize, I: Integer;
  Lib: TXStateMachineLibrary;
begin
  Stream.Read(Count, 4);
  if Count > 0 then
  begin
    if (XDMScript.Sub_00705944 <> nil) and (XDMScript.Sub_00705944.Sub_00705E7C <> nil) then
    begin
      I := XDMScript.Sub_00705944.Sub_00705E7C.Sub_0056A984(Sub_00866C7C);
      Lib := XDMScript.Sub_00705944.Sub_00705E7C;
      States := TXStateMachineArgs(Lib.Sub_0056AAB8(I));
    end
    else
      States := nil;
    for I := 1 to Count do
    begin
      Stream.Read(TypeSize, 4);
      if TypeSize > 0 then
      begin
        Stream.Read(DataSize, 4);
        Stream.Read(Index, 4);
        if Index = -1 then
        begin
          Name := ValueReader.Sub_00846A44(Stream);
          TypeName := ValueReader.Sub_00846A44(Stream);
          if XDMScript.Sub_00705944 <> nil then
            Current := XDMScript.Sub_00705944.Sub_007071F0(TypeName, nil)
          else
            Current := nil;
          if (Current = nil) or (Current.Sub_0051FBD0 <> TypeSize) then
          begin
            Stream.Seek(Int64(DataSize), soCurrent);
            debug.Sub_008CECB0(cNotFound + Name + '=' + TypeName);
          end
          else
          begin
            Data := Sub_00866C44(Name, TypeName, Current.Sub_0051FBD0);
            XDMScript.Sub_00705944.Sub_0070B54C(Stream, nil, TDSTypeBase(Current), Data, Name, FOwner, True, True);
          end;
        end
        else
        begin
          if States <> nil then
            Entry := States.Sub_00866D3C(Index)
          else
            Entry := nil;
          if (XDMScript.Sub_00705944 <> nil) and (Entry <> nil) then
            Current := XDMScript.Sub_00705944.Sub_007071F0(Entry.FTypeName, nil)
          else
            Current := nil;
          if (Current = nil) or ((Entry <> nil) and (Entry.FSize <> TypeSize)) then
          begin
            Stream.Seek(Int64(DataSize), soCurrent);
            debug.Sub_008CECB0(cNotFound + Name + '=' + TypeName); { PORT: Name/TypeName of an earlier record, as native }
          end
          else
          begin
            if Entry.FIndex = -2 then
              SavedType := dsBase.Sub_0051F588(Entry.FTypeName)
            else if (Entry.FIndex >= 0) and (XDMScript.Sub_00705944.Sub_0070AFD8 > Entry.FIndex) then
              SavedType := XDMScript.Sub_00705944.Sub_0070AFA0(Entry.FIndex)
            else if XDMScript.Sub_00705944.FB4 <> nil then
              SavedType := XDMScript.Sub_00705944.FB4.Sub_0051FCB0(Entry.FTypeName)
            else
              SavedType := nil;
            if SavedType = nil then
            begin
              if Current.Sub_0051FBD0 <> TypeSize then
              begin
                Stream.Seek(Int64(DataSize), soCurrent);
                debug.Sub_008CECB0(cInvalid + Name + '=' + TypeName);
              end
              else
              begin
                Data := Sub_00866C44(Entry.FKey, Entry.FTypeName, Current.Sub_0051FBD0);
                XDMScript.Sub_00705944.Sub_0070B54C(Stream, nil, TDSTypeBase(Current), Data, Entry.FKey, FOwner, True, True);
              end;
            end
            else if SavedType.Sub_0051FBD0 <> TypeSize then
            begin
              Stream.Seek(Int64(DataSize), soCurrent);
              debug.Sub_008CECB0(cInvalid + Name + '=' + TypeName);
            end
            else if XDMScript.Sub_00705944.Sub_0070D3C4(TDSTypeBase(Current), TDSTypeBase(SavedType), False) then
            begin
              Data := Sub_00866C44(Entry.FKey, Entry.FTypeName, Current.Sub_0051FBD0);
              XDMScript.Sub_00705944.Sub_0070B54C(Stream, nil, TDSTypeBase(Current), Data, Entry.FKey, FOwner, True, True);
            end
            else if TDSTypeBase(Current).FKind = TDSTypeBase(SavedType).FKind then
            begin
              Data := Sub_00866C44(Entry.FKey, Entry.FTypeName, Current.Sub_0051FBD0);
              XDMScript.Sub_00705944.Sub_0070B54C(Stream, TDSTypeBase(SavedType), TDSTypeBase(Current), Data, Entry.FKey, FOwner, True, False);
            end
            else
            begin
              Stream.Seek(Int64(DataSize), soCurrent);
              debug.Sub_008CECB0(cInvalid + Name + '=' + TypeName);
            end;
          end;
        end;
      end;
    end;
  end;
end;

procedure TXStateMachineArgs.Sub_00866878(Node: TOSWParserStruct);
var
  Name, TypeName: AnsiString;
  I, Size, Index: Integer;
  E: TOSWParserStruct;
begin
  Sub_00866AC4;
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    E := Node.Sub_00895D5C(I);
    Name := E.Sub_00896BAC('k', '');
    Size := E.Sub_00896A8C('s', 0);
    TypeName := E.Sub_00896BAC('t', '');
    Index := Sub_00866E34(Name, TypeName, Size);
    Sub_00866D3C(Index).FIndex := E.Sub_00896A8C('i', 0);
    Sub_00866D3C(Index).FSaveIndex := E.Sub_00896A8C('a', 0);
  end;
end;

procedure TXStateMachineArgs.Sub_008669BC(Node: TOSWParserStruct);
var
  Serial, I: Integer;
  Info: TXArgInfo;
  E: TOSWParserStruct;
begin
  Serial := 0;
  for I := 0 to Sub_00866CF0 - 1 do
  begin
    Info := Sub_00866D3C(I);
    if Info.FActive then
    begin
      E := Node.Sub_00895430('*');
      E.Sub_008971C4('k', Info.FKey);
      E.Sub_008970B0('s', Info.FSize);
      E.Sub_008971C4('t', Info.FTypeName);
      E.Sub_008970B0('i', Info.FIndex);
      Info.FSaveIndex := Serial;
      E.Sub_008970B0('a', Info.FSaveIndex);
      Inc(Serial);
    end;
  end;
end;

procedure TXStateMachineArgs.Sub_00866AB0;
begin
  Sub_00866CC0;
  Sub_00866B00;
end;

procedure TXStateMachineArgs.Sub_00866AC4;
begin
  Sub_00866CDC;
  Sub_00866B1C;
end;

function TXStateMachineArgs.Sub_00866AD8: TPtrList;
begin
  if FValues = nil then
  begin
    FValues := TPtrList.Create;
    FValues.ClearReleasesMemory := False;
  end;
  Result := FValues;
end;

procedure TXStateMachineArgs.Sub_00866B00;
begin
  Sub_00866B1C;
  FValues.Free;
  FValues := nil;
end;

procedure TXStateMachineArgs.Sub_00866B1C;
var
  I: Integer;
  T: TDSBaseObject;
begin
  if FValues = nil then
    Exit;
  for I := 0 to FValues.Count - 1 do
    if FValues.List^[I] <> nil then
    begin
      T := Sub_00866E6C(I);
      XDMScript.Sub_00705944.Sub_0070D8D4(TDSTypeBase(T), FValues.List^[I]);
      FreeMem(FValues.List^[I]);
      FValues.List^[I] := nil;
    end;
  FValues.Sub_004A96C4;
end;

function TXStateMachineArgs.Sub_00866B88: Integer;
begin
  if FValues <> nil then
    Result := FValues.Count
  else
    Result := 0;
end;

function TXStateMachineArgs.Sub_00866B98(Index: Integer): Pointer;
begin
  if (FValues <> nil) and (Index >= 0) and (Index < FValues.Count) then
  begin
    Result := FValues.List^[Index];
    Exit;
  end;
  Result := nil;
end;

function TXStateMachineArgs.Sub_00866BB4(Index: Integer): Pointer;
var
  D: TXArgInfo;
  T: TDSBaseObject;
begin
  if Index >= Sub_00866B88 then
  begin
    Sub_00866AD8;
    FValues.Sub_004A95B4(Sub_00866CF0);
  end;
  Result := FValues.List^[Index];
  if Result = nil then
  begin
    D := Sub_00866D3C(Index);
    if (D <> nil) and (D.FSize > 0) then
    begin
      GetMem(Result, D.FSize);
      FillChar(Result^, D.FSize, 0);
      T := XDMScript.Sub_00705944.Sub_007071F0(D.FTypeName, nil);
      XDMScript.Sub_00705944.Sub_0070D704(TDSTypeBase(T), Result);
      FValues.List^[Index] := Result;
    end;
  end;
end;

function TXStateMachineArgs.Sub_00866C44(const Name, TypeName: AnsiString; Size: Integer): Pointer;
begin
  Result := Sub_00866BB4(Sub_00866E34(Name, TypeName, Size));
end;

function TXStateMachineArgs.Sub_00866C64: TXStateMachineArgs;
begin
  Result := Self;
  if (FOwner <> nil) and (FOwner.FField0572 <> nil) then
    Result := FOwner.FField0572.Sub_0086457C;
end;

function TXStateMachineArgs.Sub_00866C7C: TXStateMachine;
begin
  if FOwner = nil then
    Result := nil
  else if FOwner.FField0572 = nil then
    Result := FOwner
  else
    Result := FOwner.FField0572;
end;

function TXStateMachineArgs.Sub_00866C94: TPersistentObjectList;
var
  P: TXStateMachineArgs;
begin
  P := Sub_00866C64;
  if P.FArgInfos = nil then
  begin
    P.FArgInfos := TPersistentObjectList.Create;
    P.FArgInfos.OwnsItems := False;
  end;
  Result := P.FArgInfos;
end;

procedure TXStateMachineArgs.Sub_00866CC0;
begin
  Sub_00866CDC;
  FArgInfos.Free;
  FArgInfos := nil;
end;

procedure TXStateMachineArgs.Sub_00866CDC;
begin
  if FArgInfos <> nil then
    FArgInfos.Clean;
end;

function TXStateMachineArgs.Sub_00866CF0: Integer;
var
  P: TXStateMachineArgs;
begin
  P := Sub_00866C64;
  if P.FArgInfos = nil then
    Result := 0
  else
    Result := P.FArgInfos.Count;
end;

function TXStateMachineArgs.Sub_00866D04: Integer;
var
  I: Integer;
  P: TXStateMachineArgs;
begin
  Result := 0;
  P := Sub_00866C64;
  if P.FArgInfos <> nil then
    for I := 0 to P.FArgInfos.Count - 1 do
      if TXArgInfo(P.FArgInfos.List^[I]).FActive then
        Inc(Result);
end;

function TXStateMachineArgs.Sub_00866D3C(Index: Integer): TXArgInfo;
var
  P: TXStateMachineArgs;
begin
  P := Sub_00866C64;
  if (P.FArgInfos <> nil) and (Index >= 0) and (Index < P.FArgInfos.Count) then
  begin
    Result := TXArgInfo(P.FArgInfos.List^[Index]);
    Exit;
  end;
  Result := nil;
end;

function TXStateMachineArgs.Sub_00866D60(const Name: AnsiString; Size: Integer): Integer;
var
  P: TXStateMachineArgs;
  E: TXArgInfo;
  I: Integer;
begin
  Result := -1;
  P := Sub_00866C64;
  if P.FArgInfos <> nil then
    for I := 0 to P.FArgInfos.Count - 1 do
    begin
      E := TXArgInfo(P.FArgInfos.List^[I]);
      if (E <> nil) and E.FActive and (Size = E.FSize) and SameText(Name, E.FKey) then
      begin
        Result := I;
        Break;
      end;
    end;
end;

function TXStateMachineArgs.Sub_00866DD0(const Name, TypeName: AnsiString; Size: Integer): Integer;
var
  P: TXStateMachineArgs;
  O: TXArgInfo;
begin
  P := Sub_00866C64;
  O := TXArgInfo.Create;
  O.FKey := Name;
  O.FSize := Size;
  O.FActive := True;
  O.FTypeName := TypeName;
  O.FIndex := -1;
  O.FSaveIndex := -1;
  Result := P.Sub_00866C94.Sub_0089DD90(O);
end;

function TXStateMachineArgs.Sub_00866E34(const Name, TypeName: AnsiString; Size: Integer): Integer;
begin
  Result := Sub_00866D60(Name, Size);
  if Result = -1 then
    Result := Sub_00866DD0(Name, TypeName, Size);
end;

function TXStateMachineArgs.Sub_00866E6C(Index: Integer): TDSBaseObject;
var
  D: TXArgInfo;
begin
  D := Sub_00866D3C(Index);
  if D <> nil then
  begin
    Result := XDMScript.Sub_00705944.Sub_007071F0(D.FTypeName, nil);
    Exit;
  end;
  Result := nil;
end;

{ Initialization ($00866EEC) / finalization ($00866E90) only touch the compiler unit counter and finalize the two
  name tables (typed constants here). }

end.
