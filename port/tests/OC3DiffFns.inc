{ ---- the functions the engine gives to the scripts (part of OC3Diff.lpr) ----
  Both sides register their script functions with a stand-in for the script unit, which keeps the declaration text
  and the address. So every function is known with its name, its parameters and the address on both sides, and one
  runner can call them all: the arguments are drawn by the type and the name of each parameter (a handle of a game
  object, of a group, of a player ...), the result, the var parameters and every field of the small world that the
  call changed are compared. The original runs first; an input it does not finish (it needs the system, or an
  object this world does not have) is not given to the port, so the port never reaches the disk or a window here. }

type
  TFnParam = record
    Name: ShortString;
    Kind: AnsiChar;      { i integer, f float, b boolean, s string, p pointer, y byte, c char, w word, h smallint }
    IsVar: Boolean;
    Role: AnsiChar;      { of an integer: g game object, r group, l player, m state machine, t state, o any object, n number }
  end;
  TFn = record
    Name: ShortString;
    Decl: AnsiString;
    AUnit: Integer;
    Orig, Port: Pointer;
    Params: array of TFnParam;
    Res: AnsiChar;       { #0: a procedure }
  end;

const
  cFnUnits: array[0..18] of ShortString = ('Behaviour', 'Camera', 'Debug', 'Editor', 'Enviroment', 'ObjectCore',
    'GameObject', 'Group', 'Gui', 'Lan', 'Map', 'Misc', 'Parser', 'Player', 'Project', 'QueryMachine', 'Sound',
    'StateMachine', 'User');
  cFnRegister: array[0..18] of LongWord = ($6D8954, $5FB8C8, $6EB640, $5F84B8, $601140, $62BA2C, $633498, $65791C,
    $665CC8, $67E420, $686CBC, $608238, $6E7CEC, $68B7D8, $69A70C, $6E0900, $6B8EB4, $6BE510, $6C60AC);

var
  Fns: array of TFn;
  FnCount: Integer = 0;
  FnUnit: Integer = 0;
  FnFill: Integer = 0;

type
  TAllCatcher = class(TDSUnit)
    function Sub_0051A78C(const Declaration: string; Proc: Pointer): TDSFunction; override;
    function Sub_0051A620(const Text: string): TDSConstant; override;
    function Sub_0051A6E8(const AName: string; DataType: TDSTypeBase; Value: Variant): TDSConstant; override;
    function Sub_0051A468(const AName: string; Low, High: Integer; ElemType: TDSTypeBase): TDSTypeBase; override;
    function Sub_0051A9CC(const AName: string; Kind: Byte; Ancestor, Unused: Integer): TDSTypeClass; override;
    function Sub_0051A3D4(const AName: string; DataType: TDSTypeBase; Address: Pointer): TDSVariable; override;
    function Sub_0051A444(const AName: string; DataType: TDSTypeBase; Address: Pointer): TDSVariable; override;
  end;

function TAllCatcher.Sub_0051A620(const Text: string): TDSConstant;
begin
  Result := nil;
end;

function TAllCatcher.Sub_0051A6E8(const AName: string; DataType: TDSTypeBase; Value: Variant): TDSConstant;
begin
  Result := nil;
end;

function TAllCatcher.Sub_0051A468(const AName: string; Low, High: Integer; ElemType: TDSTypeBase): TDSTypeBase;
begin
  Result := nil;
end;

function TAllCatcher.Sub_0051A9CC(const AName: string; Kind: Byte; Ancestor, Unused: Integer): TDSTypeClass;
begin
  Result := nil;
end;

function TAllCatcher.Sub_0051A3D4(const AName: string; DataType: TDSTypeBase; Address: Pointer): TDSVariable;
begin
  Result := nil;
end;

function TAllCatcher.Sub_0051A444(const AName: string; DataType: TDSTypeBase; Address: Pointer): TDSVariable;
begin
  Result := nil;
end;

{ the port registers in the same order as the original }
function TAllCatcher.Sub_0051A78C(const Declaration: string; Proc: Pointer): TDSFunction;
begin
  Result := nil;
  if (FnFill < FnCount) and (LowerCase(Trim(Declaration)) = LowerCase(Trim(string(Fns[FnFill].Decl)))) then
    Fns[FnFill].Port := Proc
  else
    WriteLn('script function ', FnFill, ' of ', cFnUnits[FnUnit], ': the port registers "', Declaration, '"');
  Inc(FnFill);
end;

function CatchFn(Self, Decl, Proc: Pointer): Pointer;
begin
  Result := nil;
  if FnCount >= Length(Fns) then
    SetLength(Fns, FnCount + 512);
  Fns[FnCount].Decl := StrOf(Decl);
  Fns[FnCount].AUnit := FnUnit;
  Fns[FnCount].Orig := Proc;
  Inc(FnCount);
end;

function Catch0(Self, A: Pointer): Pointer;
begin
  Result := nil;
end;

function Catch1(Self, A, B, C: Pointer): Pointer;
begin
  Result := nil;
end;

function Catch2(Self, A, B, C, D: Pointer): Pointer;
begin
  Result := nil;
end;

function FnKind(const T: string): AnsiChar;
begin
  if T = 'integer' then Result := 'i'
  else if (T = 'float') or (T = 'single') then Result := 'f'
  else if T = 'boolean' then Result := 'b'
  else if T = 'string' then Result := 's'
  else if T = 'pointer' then Result := 'p'
  else if T = 'byte' then Result := 'y'
  else if T = 'char' then Result := 'c'
  else if T = 'word' then Result := 'w'
  else if T = 'smallint' then Result := 'h'
  else Result := '?';
end;

function FnRole(const N: string): AnsiChar;
begin
  Result := 'n';
  if (Pos('handle', N) = 0) and (Pos('hnd', N) = 0) then
    Exit;
  if (Pos('go', N) = 1) or (Pos('togo', N) = 1) or (Pos('targetgo', N) = 1) or (Pos('objhnd', N) = 1) then
    Result := 'g'
  else if (Pos('gr', N) = 1) or (Pos('togr', N) = 1) or (Pos('agr', N) = 1) then
    Result := 'r'
  else if (Pos('pl', N) = 1) or (Pos('topl', N) = 1) or (Pos('cpl', N) = 1) then
    Result := 'l'
  else if (Pos('sm', N) = 1) or (Pos('statemachine', N) = 1) then
    Result := 'm'
  else if Pos('state', N) = 1 then
    Result := 't'
  else
    Result := 'o';
end;

procedure ParseFn(var F: TFn);
var
  S, Part, Names, T: string;
  P, Q: Integer;
  V: Boolean;

  procedure AddParam(const N: string);
  begin
    SetLength(F.Params, Length(F.Params) + 1);
    with F.Params[High(F.Params)] do
    begin
      Name := N;
      Kind := FnKind(T);
      IsVar := V;
      Role := FnRole(N);
    end;
  end;

begin
  S := LowerCase(Trim(string(F.Decl)));
  F.Res := #0;
  if Pos('function', S) = 1 then
    F.Res := '?';
  Delete(S, 1, Pos(' ', S));
  S := Trim(S);
  P := 1;
  while (P <= Length(S)) and (S[P] in ['a'..'z', '0'..'9', '_']) do
    Inc(P);
  F.Name := Copy(Trim(Copy(string(F.Decl), Pos(' ', Trim(string(F.Decl))) + 1, 255)), 1, P - 1);
  F.Name := Copy(S, 1, P - 1);
  Delete(S, 1, P - 1);
  S := Trim(S);
  if (S <> '') and (S[1] = '(') then
  begin
    Q := Pos(')', S);
    Names := Copy(S, 2, Q - 2) + ';';
    Delete(S, 1, Q);
    while Pos(';', Names) > 0 do
    begin
      Part := Trim(Copy(Names, 1, Pos(';', Names) - 1));
      Delete(Names, 1, Pos(';', Names));
      if Part = '' then
        Continue;
      V := (Pos('var ', Part) = 1) or (Pos('out ', Part) = 1);
      if V then
        Delete(Part, 1, 4);
      if Pos('const ', Part) = 1 then
        Delete(Part, 1, 6);
      T := Trim(Copy(Part, Pos(':', Part) + 1, 99));
      Part := Copy(Part, 1, Pos(':', Part) - 1) + ',';
      while Pos(',', Part) > 0 do
      begin
        AddParam(Trim(Copy(Part, 1, Pos(',', Part) - 1)));
        Delete(Part, 1, Pos(',', Part));
      end;
    end;
  end;
  if F.Res <> #0 then
  begin
    Delete(S, 1, Pos(':', S));
    S := Trim(S);
    while (S <> '') and (S[Length(S)] = ';') do
      SetLength(S, Length(S) - 1);
    F.Res := FnKind(Trim(S));
  end;
end;

type
  TOrigReg = procedure(AUnit: Pointer);

procedure CollectFns;
var
  O: Pointer;
  C: TAllCatcher;
  K, N: Integer;
begin
  O := ONew('TDSUnit');
  OSlot(O, 12, @CatchFn);
  OSlot(O, 13, @Catch0);
  OSlot(O, 14, @Catch1);
  OSlot(O, 15, @Catch2);
  OSlot(O, 16, @Catch2);
  OSlot(O, 17, @Catch1);
  OSlot(O, 18, @Catch1);
  C := TAllCatcher(TAllCatcher.NewInstance);
  for K := 0 to High(cFnUnits) do
  begin
    FnUnit := K;
    N := FnCount;
    TOrigReg(OA(cFnRegister[K]))(O);
    FnFill := N;
    case K of
      0: XDScriptBehaviour.Sub_006D8954(C);
      1: XDScriptCamera.Sub_005FB8C8(C);
      2: XDScriptDebug.Sub_006EB640(C);
      3: XDScriptEditor.Sub_005F84B8(C);
      4: XDScriptEnviroment.Sub_00601140(C);
      5: XDScriptGameObject.Sub_0062BA2C(C);
      6: XDScriptGameObject.Sub_00633498(C);
      7: XDScriptGroup.Sub_0065791C(C);
      8: XDScriptGui.Sub_00665CC8(C);
      9: XDScriptLan.Sub_0067E420(C);
      10: XDScriptMap.Sub_00686CBC(C);
      11: XDScriptMisc.Sub_00608238(C);
      12: XDScriptParser.Sub_006E7CEC(C);
      13: XDScriptPlayer.Sub_0068B7D8(C);
      14: XDScriptProject.RegisterUnit(C);
      15: XDScriptQueryMachine.Sub_006E0900(C);
      16: XDScriptSound.Sub_006B8EB4(C);
      17: XDScriptStateMachine.Sub_006BE510(C);
      18: XDScriptUser.Sub_006C60AC(C);
    end;
    if FnFill <> FnCount then
      WriteLn('script functions of ', cFnUnits[K], ': ', FnCount - N, ' in the original, ', FnFill - N, ' in the port');
  end;
  for K := 0 to FnCount - 1 do
    ParseFn(Fns[K]);
end;

{ ---- the call ---- }

type
  TFnRes = packed record
    Eax: LongWord;
    F: Extended;
    Left: LongInt;     { bytes left on the stack: 0 when the routine takes the parameters it is given }
  end;

var
  FnFillWord: LongWord = 0;     { what lies on the stack and in the registers before the call }
  FnCode: Pointer;

{ stdcall with N 32-bit words, Args[0] at the lowest address }
procedure CallStd(Code: Pointer; Args: PLongWord; N: Integer; Fl: LongBool; var R: TFnRes); assembler; nostackframe;
asm
  push ebp
  mov ebp, esp
  push ebx
  push esi
  push edi
  sub esp, 8
  mov ebx, eax
  mov esi, edx
  mov [ebp - 16], esp
  mov eax, ecx
  shl eax, 2
  sub esp, eax
  mov edi, esp
  cld
  rep movsd
  mov eax, FnFillWord      { a register the routine reads without a value shows the word of the run }
  mov ecx, eax
  mov edx, eax
  mov esi, eax
  mov edi, eax
  mov FnCode, ebx
  mov ebx, eax
  call FnCode
  mov edx, [ebp + 8]       { var R }
  mov [edx], eax
  mov ecx, [ebp - 16]
  sub ecx, esp
  mov [edx + 14], ecx
  cmp dword ptr [ebp + 12], 0
  je @@1
  fstp tbyte ptr [edx + 4]
@@1:
  lea esp, [ebp - 12]
  pop edi
  pop esi
  pop ebx
  pop ebp
  ret 8
end;

{ ---- the memory of the world ----
  The world of both sides is built once with every block in one piece of memory, and a copy of that piece is put
  back before every call: a call finds the same world whatever the calls before it did, those that ended in an
  exception included. }

const
  cArenaSize = $400000;

var
  Arena, ArenaCopy: PByte;
  ArenaUsed: PtrUInt = 0;
  ArenaOn: Boolean = False;
  ArenaReady: Boolean = False;
  HeapManager: TMemoryManager;

function InArena(P: Pointer): Boolean; inline;
begin
  Result := (PByte(P) >= Arena) and (PByte(P) < Arena + cArenaSize);
end;

function ArenaGetMem(Size: PtrUInt): Pointer;
begin
  if not ArenaOn then
    Exit(HeapManager.GetMem(Size));
  if ArenaUsed + Size + 32 > cArenaSize then
  begin
    ArenaOn := False;
    WriteLn('OC3DiffFns: the world is larger than its memory');
    Halt(2);
  end;
  Result := Arena + ArenaUsed + 16;
  PPtrUInt(PByte(Result) - 8)^ := Size;
  Inc(ArenaUsed, (Size + 31) and not 15);
end;

function ArenaAllocMem(Size: PtrUInt): Pointer;
begin
  if not ArenaOn then
    Exit(HeapManager.AllocMem(Size));
  Result := ArenaGetMem(Size);
  FillChar(Result^, Size, 0);
end;

function ArenaFreeMem(P: Pointer): PtrUInt;
begin
  if InArena(P) then
    Exit(PPtrUInt(PByte(P) - 8)^);
  Result := HeapManager.FreeMem(P);
end;

function ArenaFreeMemSize(P: Pointer; Size: PtrUInt): PtrUInt;
begin
  if InArena(P) then
    Exit(Size);
  Result := HeapManager.FreeMemSize(P, Size);
end;

function ArenaMemSize(P: Pointer): PtrUInt;
begin
  if InArena(P) then
    Exit(PPtrUInt(PByte(P) - 8)^);
  Result := HeapManager.MemSize(P);
end;

function ArenaReallocMem(var P: Pointer; Size: PtrUInt): Pointer;
var
  Old: PtrUInt;
begin
  if not InArena(P) and not (ArenaOn and (P = nil)) then
    Exit(HeapManager.ReallocMem(P, Size));
  if Size = 0 then
  begin
    P := nil;
    Exit(nil);
  end;
  Result := ArenaGetMem(Size);
  if P <> nil then
  begin
    Old := PPtrUInt(PByte(P) - 8)^;
    if Old > Size then
      Old := Size;
    Move(P^, Result^, Old);
  end;
  P := Result;
end;

procedure ArenaInstall;
var
  M: TMemoryManager;
begin
  Arena := VirtualAlloc(nil, cArenaSize, MEM_COMMIT or MEM_RESERVE, PAGE_READWRITE);
  ArenaCopy := VirtualAlloc(nil, cArenaSize, MEM_COMMIT or MEM_RESERVE, PAGE_READWRITE);
  GetMemoryManager(HeapManager);
  M := HeapManager;
  M.GetMem := @ArenaGetMem;
  M.AllocMem := @ArenaAllocMem;
  M.FreeMem := @ArenaFreeMem;
  M.FreeMemSize := @ArenaFreeMemSize;
  M.MemSize := @ArenaMemSize;
  M.ReallocMem := @ArenaReallocMem;
  SetMemoryManager(M);
end;

{ ---- the fields a call changed ---- }

type
  TPropInfo = record
    Ofs: Integer;               { in TXProperties }
    Name: ShortString;
    Cls: TClass;
    Spec, Strs: AnsiString;     { the fields of the original without a pointer (see Shake), the strings }
  end;

const
  cProps: array[0..21] of TPropInfo = (
    (Ofs: $08; Name: 'TXMainProperty'; Cls: TXMainProperty;
      Spec: 'i18 i20 b24 b25 b26'; Strs: '0C 10 14 1C'),
    (Ofs: $0C; Name: 'TXDebugProperty'; Cls: TXDebugProperty;
      Spec: 'b0C b0D'; Strs: ''),
    (Ofs: $10; Name: 'TXDesignProperty'; Cls: TXDesignProperty;
      Spec: 'b0C i10'; Strs: ''),
    (Ofs: $14; Name: 'TXStringProperty'; Cls: TXStringProperty;
      Spec: 'i18'; Strs: '0C 10'),
    (Ofs: $18; Name: 'TXCollisionMaskProperty'; Cls: TXCollisionMaskProperty;
      Spec: 'i0C i10 i14 f18 b1C'; Strs: ''),
    (Ofs: $1C; Name: 'TXCollisionMeshProperty'; Cls: TXCollisionMeshProperty;
      Spec: 'b0C b0D i10 b14 b15 b16 v18 v24 f30 b3C b3D b3E b3F f40 b44 b4C b4D f50 f54 f58 ' +
      'f5C f60 f64 f68 f6C f70 f74 f78 i7C i80 b84 b85 b86 f88 b8C f90 b94 b95 f98 b9C ' +
      'b9D fA0 bA4 bA5 fA8 bAC bAD bAE fB0 bB4 bB5 fB8 bBC bBD'; Strs: '34 38 48'),
    (Ofs: $20; Name: 'TXActorProperty'; Cls: TXActorProperty;
      Spec: 'b10 b1C'; Strs: '0C 14'),
    (Ofs: $24; Name: 'TXMaterialProperty'; Cls: TXMaterialProperty;
      Spec: ''; Strs: ''),
    (Ofs: $28; Name: 'TXStateMachineProperty'; Cls: TXStateMachineProperty;
      Spec: 'b0C i24 i2C i34 i3C i44'; Strs: '14 18 1C 28 30 38 40'),
    (Ofs: $2C; Name: 'TXMoveProperty'; Cls: TXMoveProperty;
      Spec: 'f0C i10 f14 v18'; Strs: ''),
    (Ofs: $30; Name: 'TXRotateProperty'; Cls: TXRotateProperty;
      Spec: 'i0C f10 f14 v18'; Strs: ''),
    (Ofs: $34; Name: 'TXSoundProperty'; Cls: TXSoundProperty;
      Spec: 'f14 f18'; Strs: '0C 10'),
    (Ofs: $38; Name: 'TXPFXProperty'; Cls: TXPFXProperty;
      Spec: 'i0C b28 b29'; Strs: '10 14 18 20 38'),
    (Ofs: $3C; Name: 'TXFrameAnimationProperty'; Cls: TXFrameAnimationProperty;
      Spec: 'b12'; Strs: '0C 14 18'),
    (Ofs: $40; Name: 'TXScaleProperty'; Cls: TXScaleProperty;
      Spec: 'v0C b18 f1C f20 f24'; Strs: ''),
    (Ofs: $44; Name: 'TXDirectionUpProperty'; Cls: TXDirectionUpProperty;
      Spec: 'b2C f30 f34 b38 f3C f40 b44 f48 f4C'; Strs: ''),
    (Ofs: $48; Name: 'TXDispersitionProperty'; Cls: TXDispersitionProperty;
      Spec: 'b0C f10 f14'; Strs: ''),
    (Ofs: $4C; Name: 'TXOffsetProperty'; Cls: TXOffsetProperty;
      Spec: 'v0C b18 b19 b1A b1B f1C b20 b21'; Strs: ''),
    (Ofs: $50; Name: 'TXAutoChildrenProperty'; Cls: TXAutoChildrenProperty;
      Spec: 'b10'; Strs: ''),
    (Ofs: $54; Name: 'TXSelectionProperty'; Cls: TXSelectionProperty;
      Spec: 'f10 f14 b18 b19 f1C'; Strs: '24 28'),
    (Ofs: $58; Name: 'TXDecalProperty'; Cls: TXDecalProperty;
      Spec: 'b0C b14'; Strs: '10'),
    (Ofs: $5C; Name: 'TXCmdsProperty'; Cls: TXCmdsProperty;
      Spec: ''; Strs: ''));

type
  TRegion = record
    Obj: Pointer;
    Kind: TKind;
    Raw: Boolean;       { the port has the same layout }
    First, Count: Integer;
    What: ShortString;
    Old: array of LongWord;
  end;

var
  Regions: array[0..1] of array of TRegion;

function RotateLogic: Pointer;
begin
  if NetSide = 0 then
    Result := GetP(W^.Players, $7C)
  else
    Result := TXPlayers(W^.Players).FFrmRotate;
end;

procedure AddRegion(Obj: Pointer; Kind: TKind; Raw: Boolean; First, Last: Integer; const What: ShortString);
var
  N: Integer;
begin
  if Obj = nil then
    Exit;
  N := Length(Regions[NetSide]);
  SetLength(Regions[NetSide], N + 1);
  Regions[NetSide][N].Obj := Obj;
  Regions[NetSide][N].Kind := Kind;
  Regions[NetSide][N].Raw := Raw;
  Regions[NetSide][N].First := First;
  Regions[NetSide][N].Count := (Last - First) div 4 + 1;
  Regions[NetSide][N].What := What;
  SetLength(Regions[NetSide][N].Old, Regions[NetSide][N].Count);
end;

procedure MakeRegions;
var
  K, M, N: Integer;
  G: Pointer;
  Nm: ShortString;
begin
  for K := 0 to cObjects - 1 do
    if W^.GO[K] <> nil then
    begin
      G := W^.GO[K];
      Str(K, Nm);
      Nm := 'go' + Nm;
      AddRegion(G, kSC, False, $58, $9C, Nm + '.base');
      AddRegion(G, kGO, False, $A0, $1A8, Nm);         { from $1AC on the layout differs }
      for N := 0 to High(cProps) do
        AddRegion(GetP(PPointer(GoF(G, $C8))^, cProps[N].Ofs), kPLAIN, True, 8, OSize(cProps[N].Name) - 4,
          Nm + '.p' + ShortString(IntToHex(cProps[N].Ofs, 2)));
      AddRegion(CoordsF(PPointer(FA(G, $50, kSC))^), kGO, True, 0, $C, Nm + '.scale');
      AddRegion(PPointer(GoF(G, $198))^, kGO, True, 4, OSize('TXCollisionInertia') - 4, Nm + '.inertia');
      AddRegion(PPointer(GoF(G, $D0))^, kGO, True, 8, $50, Nm + '.coll');
      for N := 0 to 2 do
        AddRegion(CoordsF(PPointer(FA(G, $44 + N * 4, kSC))^), kGO, True, 0, $C, Nm + '.crd' + AnsiChar(48 + N));
      AddRegion(PPointer(GoF(G, $CC))^, kGO, True, 4, OSize('TXTrackPoint') - 4, Nm + '.track');
    end;
  for K := 0 to cPlayers - 1 do
  begin
    AddRegion(W^.Pl[K], kGO, True, 4, OSize('TXPlayer') - 4, 'pl' + AnsiChar(48 + K));
    AddRegion(W^.PlSM[K], kGO, True, 4, OSize('TXStateMachine') - 4, 'plsm' + AnsiChar(48 + K));
    for M := 0 to cGroups - 1 do
    begin
      Nm := 'gr' + AnsiChar(48 + K) + AnsiChar(48 + M);
      AddRegion(W^.Gr[K, M], kGR, False, $C, $1A0, Nm);
      AddRegion(CoordsF(PPointer(GrF(W^.Gr[K, M], $38))^), kGO, True, 0, $C, Nm + '.crd');
      AddRegion(PPointer(GrF(W^.Gr[K, M], $14))^, kGrid, False, 8, $38, Nm + '.grid');
      AddRegion(W^.GrSM[K, M], kGO, True, 4, OSize('TXStateMachine') - 4, Nm + 'sm');
    end;
  end;
  AddRegion(W^.Rec, kGO, True, $18, $144, 'rec');
  AddRegion(W^.Map, kPLAIN, True, 8, $60, 'map');
  AddRegion(RotateLogic, kPLAIN, True, 8, $B0, 'rotate');
  AddRegion(GetP(FA(W^.Prj, $68, kPRJ), 0), kPLAIN, True, 8, $110, 'manager');
  AddRegion(W^.Prj, kPRJ, False, $80, $A0, 'project');
  AddRegion(W^.Prj, kPRJ, False, $E8, $1A8, 'project');
  AddRegion(GetP(FA(W^.Prj, $1A8, kPRJ), 0), kPLAIN, True, 4, OSize('TXMapGenerator') - 4, 'mapgen');
  AddRegion(GetP(FA(W^.Prj, $1B0, kPRJ), 0), kPLAIN, True, 4, OSize('TXGlobalMapGenerator') - 4, 'globalmapgen');
  AddRegion(PS^.Topo, kPLAIN, True, 4, OSize('TXTopology') - 4, 'topology');
  for K := 0 to cPlayers - 1 do
    AddRegion(GetP(W^.Pl[K], $18), kPLAIN, True, 8, $20, 'sections' + AnsiChar(48 + K));
  AddRegion(W^.GoSM, kGO, True, 4, OSize('TXStateMachine') - 4, 'gosm');
end;

function RegionAt(const R: TRegion; N: Integer): PLongWord;
begin
  if R.Raw then
    Result := PLongWord(PByte(R.Obj) + R.First + N * 4)
  else
    Result := FA(R.Obj, R.First + N * 4, R.Kind);
end;

procedure SnapRegions;
var
  K, N: Integer;
begin
  for K := 0 to High(Regions[NetSide]) do
    for N := 0 to Regions[NetSide][K].Count - 1 do
      Regions[NetSide][K].Old[N] := RegionAt(Regions[NetSide][K], N)^;
end;

{ a number, or which object of the world a pointer is }
procedure LogWord(V: LongWord);
var
  K, M: Integer;
  P: Pointer;
begin
  P := Pointer(V);
  if (V < $10000) or not Readable(P) then
  begin
    LogX(V);
    Exit;
  end;
  for K := 0 to High(Regions[NetSide]) do
    if Regions[NetSide][K].Obj = P then
    begin
      LogS(Regions[NetSide][K].What + ' ');
      Exit;
    end;
  for K := 0 to cStates - 1 do
    for M := 0 to cPlayers - 1 do
      if ListItem(GetP(W^.PlSM[M], $14), K) = P then
      begin
        LogS('state ');
        Exit;
      end;
  LogS('ptr ');
end;

procedure LogChanges;
var
  K, N: Integer;
  V: LongWord;
begin
  for K := 0 to High(Regions[NetSide]) do
    for N := 0 to Regions[NetSide][K].Count - 1 do
    begin
      V := RegionAt(Regions[NetSide][K], N)^;
      { a NaN that was copied: the original moves the bits, the port may pass it through the FPU, which sets the quiet bit }
      if (V <> Regions[NetSide][K].Old[N]) and ((V xor Regions[NetSide][K].Old[N] <> $400000) or (V and $7F800000 <> $7F800000)) then
      begin
        LogS(Regions[NetSide][K].What + '+' + IntToHex(Regions[NetSide][K].First + N * 4, 1) + '=');
        LogWord(V);
      end;
    end;
end;

{ ---- the arguments ---- }

const
  cFnTexts: array[0..19] of AnsiString = ('', 'State0', 'State1', 'State3', 'v0', 'v1', 'v3', 'player0', 'group1', 'a',
    'Abc', '12', '-3.5', '1,2,3', 'a|b|c', 'true', 'none', 'wall0', 'data\file.ext', 'x=1');

var
  FnNow: Integer = -1;
  FnTextPort: array[0..15] of AnsiString;
  FnVars: array[0..15] of array[0..63] of Byte;
  FnPure: Boolean;
  FnArgs, FnArgs0: string;

function AnyMachine: Pointer;
begin
  case Rnd mod 4 of
    0: Result := W^.GoSM;
    1: Result := W^.PlSM[Rnd mod cPlayers];
    2: Result := W^.GrSM[Rnd mod cPlayers, Rnd mod cGroups];
  else
    Result := W^.GuiSM;
  end;
end;

function DrawInt(Role: AnsiChar): LongWord;
var
  K: Integer;
begin
  K := Rnd mod 24;
  if (Role <> 'n') and (K = 0) then
    Exit(0);
  case Role of
    'g':
      begin
        repeat
          Result := LongWord(W^.GO[Rnd mod cObjects]);
        until Result <> 0;
        if K = 1 then
          Result := LongWord(W^.Pl[0]);
      end;
    'r':
      begin
        Result := $80008000 or (Rnd mod cPlayers) or ((Rnd mod cGroups) shl 16);
        if K = 1 then
          Result := Rnd;
      end;
    'l':
      begin
        Result := LongWord(W^.Pl[Rnd mod cPlayers]);
        if K = 1 then
          Result := LongWord(W^.GO[1]);
      end;
    'm': Result := LongWord(AnyMachine);
    't': Result := LongWord(ListItem(GetP(AnyMachine, $14), Rnd mod cStates));
    'o':
      case Rnd mod 4 of
        0: Result := LongWord(W^.GO[1 + Rnd mod 4]);
        1: Result := LongWord(W^.Pl[Rnd mod cPlayers]);
        2: Result := LongWord(AnyMachine);
      else
        Result := 0;
      end;
  else
    if FnPure and (Rnd mod 3 = 0) then
      Result := LongWord(RndInt)
    else if Rnd mod 6 = 0 then
      Result := LongWord(Integer(Rnd mod 40) - 1)
    else
      Result := Rnd mod 5;
  end;
end;

function DrawFloat: Single;
begin
  if FnPure then
    Result := GenS(100)
  else if Rnd and 1 = 0 then
    Result := RndF(-16, 16)            { a place on the map }
  else
    Result := RndPos;
end;

{ the objects this world adds to the one of OC3DiffWorld.inc }
procedure RicherWorld;
type
  TPtrs = array[0..15] of Pointer;
  PPtrs = ^TPtrs;
  TPtrs2 = array[0..15] of PPtrs;
var
  K, J, C, N, Rows: Integer;
  G, T, L, D: Pointer;
  Cells: ^TPtrs2;
begin
  for K := 0 to cObjects - 1 do
    if W^.GO[K] <> nil then
    begin
      G := W^.GO[K];
      if NetSide = 0 then
        T := TT_NewP(OA($7D2B88))(OVMT('TXTrackPoint'), 1, G)
      else
        T := TXTrackPoint.Create(TXGameObject(G));
      PPointer(GoF(G, $CC))^ := T;
      PPointer(GoF(G, $A8))^ := W^.Pl[K mod cPlayers];
      { every property of its .prop file }
      L := PPointer(GoF(G, $C8))^;
      for J := 0 to High(cProps) do
      begin
        if cProps[J].Ofs <> $28 then
        begin
          PutP(L, cProps[J].Ofs, RawNew(cProps[J].Name, cProps[J].Cls));
          PutByte(GetP(L, cProps[J].Ofs), 8, 1);
        end;
        PutP(GetP(L, cProps[J].Ofs), 4, L);
        for C := 1 to (Length(cProps[J].Strs) + 1) div 3 do
          SetStr(GetP(L, cProps[J].Ofs), StrToInt('$' + string(Copy(cProps[J].Strs, C * 3 - 2, 2))),
            'State' + AnsiChar(48 + (K + C) mod 8));
      end;
      { scale, actor, collision mask and the collision of bodies, as each unit of the game has them }
      PPointer(FA(G, $50, kSC))^ := NewCoords(3);
      SetV(CoordsF(PPointer(FA(G, $50, kSC))^), 1, 1.5, 1);
      PPointer(GoF(G, $A4))^ := RawNew('TXLODProxyActor', TXLODProxyActor);
      PPointer(FA(G, $70, kSC))^ := NewCoords(1);
      PPointer(FA(G, $38, kSC))^ := AllocMem(64);        { the matrix in the world }
      if NetSide = 0 then
        T := TT_NewP(OA($82BA04))(OVMT('TXCollisionInertia'), 1, G)
      else
        T := TXCollisionInertia.Create(TXGameObject(G));
      PPointer(GoF(G, $198))^ := T;
      PByte(GoF(G, $19C))^ := 1;
      L := RawNew('TXCollisionInterface', TXCollisionInterface);
      D := RawNew('TXCollisionMask', TXCollisionMask);
      PutP(L, 8, D);
      PutP(L, $10, G);
      PutL(D, 8, 2);
      PutL(D, $C, 1 + K mod 2);
      Cells := DynNew(1 + K mod 2, SizeOf(Pointer));
      for J := 0 to K mod 2 do
      begin
        Cells^[J] := DynNew(2, 1);
        PByte(Cells^[J])^ := K and 1;
        PByteArray(Cells^[J])^[1] := J;
      end;
      PutP(D, 4, Cells);
      PPointer(GoF(G, $D0))^ := L;
    end;
  if NetSide = 0 then
    for K := 0 to cPlayers * cGroups - 1 do       { the ID the collection gives its items }
      PutL(W^.Gr[K div cGroups, K mod cGroups], 8, K mod cGroups);
  { places and directions of the objects }
  for K := 0 to cObjects - 1 do
    if W^.GO[K] <> nil then
    begin
      G := W^.GO[K];
      SetV(CoordsF(PPointer(FA(G, $44, kSC))^), (K * 7) mod 23 - 11.25, K * 0.125, (K * 5) mod 19 - 8.5);
      SetV(CoordsF(PPointer(FA(G, $48, kSC))^), 0.6, 0, 0.8);
      SetV(CoordsF(PPointer(FA(G, $4C, kSC))^), 0, 1, 0);
    end;
  { the ground, the cells with their topology, the logic that turns a formation, the sections of the progress, the
    generators of the map; the player's cursor }
  NeedTerrain;
  if NetSide = 0 then
    PutP(W^.Tree, $B4, Ters[0])
  else
    TXRenderTree(W^.Tree).FTerrain := TXTerrain(Ters[1]);
  Seed := 12345;
  NewPath;
  TN_P0(NM($7DCBC0, @TXTopology.Sub_007DCBC0))(PS^.Topo);
  PutP(W^.Map, 4, PS^.World);
  PutL(W^.Map, 8, PathW div 4);
  PutL(W^.Map, $C, PathH div 4);
  PutP(W^.Map, $10, W^.Prj);
  if NetSide = 0 then
  begin
    PutP(W^.Players, $7C, ONew('TXFormationLogicRotate'));
    PutP(W^.Players, $34, W^.Prj);
  end
  else
  begin
    TXPlayers(W^.Players).FFrmRotate := TXFormationLogicRotate(TXFormationLogicRotate.NewInstance);
    TXPlayers(W^.Players).FProject := TXProject(W^.Prj);
  end;
  D := RawNew('TXGameManager', TXGameManager);
  PutP(D, 4, W^.Prj);
  PutP(FA(W^.Prj, $68, kPRJ), 0, D);
  PutP(FA(W^.Prj, $1A8, kPRJ), 0, RawNew('TXMapGenerator', TXMapGenerator));
  PutP(FA(W^.Prj, $1B0, kPRJ), 0, RawNew('TXGlobalMapGenerator', TXGlobalMapGenerator));
  for K := 0 to cPlayers - 1 do
  begin
    if NetSide = 0 then
      D := TT_NewP(OA($78DF0C))(OVMT('TXProgressPartition'), 1, W^.Pl[K])
    else
      D := TXProgressPartition.Create(TXPlayer(W^.Pl[K]));
    PutP(W^.Pl[K], $18, D);
    PutP(W^.Pl[K], $10, NewList);
    PutP(W^.Pl[K], $14, NewList);
    ListAdd(GetP(W^.Pl[K], $10), W^.Pl[(K + 1) mod cPlayers]);
    ListAdd(GetP(W^.Pl[K], $14), W^.Pl[(K + 2) mod cPlayers]);
  end;
  for K := 0 to cObjects - 1 do
    if W^.GO[K] <> nil then
      TN_PP(NM($78E054, @TXProgressPartition.Sub_0078E054))(GetP(W^.Pl[K mod cPlayers], $18), W^.GO[K]);
  { groups with their units in a formation of three columns, as the scripts set it up }
  for K := 0 to cPlayers * cGroups - 1 do
  begin
    G := W^.Gr[K div cGroups, K mod cGroups];
    L := PPointer(GrF(G, $10))^;
    D := PPointer(GrF(G, $14))^;
    N := ListCount(L);
    Rows := (N + 2) div 3;
    Cells := DynNew(Rows + 1, SizeOf(Pointer));
    for J := 0 to Rows do
    begin
      Cells^[J] := DynNew(3, SizeOf(Pointer));
      for C := 0 to 2 do
        if J * 3 + C < N then
        begin
          Cells^[J]^[C] := ListItem(L, J * 3 + C);
          if J = 0 then
            PLongInt(FA(D, $40, kGrid))^ := C;
          PLongInt(FA(D, $44, kGrid))^ := J;
        end;
    end;
    PPointer(FA(D, 4, kGrid))^ := Cells;
    PLongInt(FA(D, $C, kGrid))^ := N;
    PLongInt(FA(D, $10, kGrid))^ := 3;
    PLongInt(FA(D, $14, kGrid))^ := 3;
    PLongInt(FA(D, $18, kGrid))^ := Rows;
    PPointer(FA(D, $20, kGrid))^ := G;
    PSingle(GrF(G, $88))^ := 0.5;
    PSingle(GrF(G, $8C))^ := 0.75;
    PSingle(GrF(G, $90))^ := 0.1;
    PSingle(GrF(G, $94))^ := 0.1;
    PByte(GrF(G, $BD))^ := K and 1;
    PSingle(GrF(G, $9C))^ := K * 35;
    SetV(GrF(G, $48), K - 3.5, 0.25, 4.5 - 2 * K);
    SetV(GrF(G, $54), -0.8, 0, 0.6);
    SetV(GrF(G, $64), 12.5 - K, 0, 3 * K);
    SetV(GrF(G, $70), 0.28, 0, -0.96);
    SetV(GrF(G, $7C), 1, 0, 0);
  end;
end;

procedure FnWorlds;
var
  Side: Integer;
begin
  ArenaInstall;
  { the pools and lists the game keeps between calls are made outside of the world }
  for Side := 0 to 1 do
  begin
    NetSide := Side;
    DetourSelect(dgLog or dgSockets);
    FillChar(Worlds[Side], SizeOf(Worlds[Side]), 0);
    ArenaOn := True;
    BuildWorld;
    RicherWorld;
    ArenaOn := False;
    MakeRegions;
  end;
  Move(Arena^, ArenaCopy^, ArenaUsed);
  ArenaReady := True;
end;

{ other values in the fields without a pointer, the same on both sides: a getter of a field that never changes
  tests nothing }
procedure Shake(Obj: Pointer; Kind: TKind; const Spec: AnsiString);
var
  A, K, Ofs: Integer;
begin
  if Obj = nil then
    Exit;
  A := 1;
  for K := 1 to Length(Spec) + 1 do
    if (K > Length(Spec)) or (Spec[K] = ' ') then
    begin
      Ofs := StrToInt('$' + string(Copy(Spec, A + 1, K - A - 1)));
      case Spec[A] of
        'f': PSingle(FA(Obj, Ofs, Kind))^ := GenS(50);
        'v': SetV(FA(Obj, Ofs, Kind), GenS(50), GenS(50), GenS(50));
        'b': PByte(FA(Obj, Ofs, Kind))^ := Rnd and 1;
        'c': PByte(FA(Obj, Ofs, Kind))^ := Rnd mod 5;        { one of several kinds }
        'd': PByte(FA(Obj, Ofs, Kind))^ := Rnd mod 3;
      else
        PLongInt(FA(Obj, Ofs, Kind))^ := Integer(Rnd mod 12) - 1;
      end;
      A := K + 1;
    end;
end;

procedure ShakeWorld;
const
  cGo = 'bA0 vB8 vDC vE8 vF4 v100 b10C i134 i138 i13C f140 b150 i154 i158 b15C i160 i164 i168 i16C i170 f178 i17C ' +
    'i188 i18C b19C i1A4 b1A8';
  cTrack = 'b4 v10 b1C v20 i2C f30 i34 f38 f3C f40 i44 c48 c49 f54 i6C i70 c7C v80 v8C b9C vA0 vAC vB8 fC4 fC8 fCC ' +
    'fD0 fD4 fD8 bDC fE4 iE8 fF0 fF4 fF8 cFC cFD cFE bFF b108 f10C f110 b114 b115 f124 i128 i12C b134 f138 f13C ' +
    'f140 f144 f148 b158 b168 f16C f170 i174';
  cInertia = 'b8 fC f10 f14 f18 f1C f20 f24 f28 f2C f30 f34 i38 b3C i40 i44 v48 v54 v60 v6C v78 i84 f88 b8C b8D iA0 ' +
    'bA4 bA5 bB0';
  cPlayer = 'd1C i20 b2C b2D i34 i38 f3C i40 b44 i4C i50 i54 b70 b7C b7D b7E b7F';
var
  K, N: Integer;
  G, C: Pointer;
begin
  for K := 0 to cObjects - 1 do
    if W^.GO[K] <> nil then
    begin
      G := W^.GO[K];
      Shake(G, kGO, cGo);
      for N := 0 to High(cProps) do
      begin
        C := GetP(PPointer(GoF(G, $C8))^, cProps[N].Ofs);
        if cProps[N].Spec <> '' then
          Shake(C, kPLAIN, cProps[N].Spec);
        if cProps[N].Ofs <> $28 then
          PutByte(C, 8, Ord(Rnd mod 5 <> 0));
      end;
      Shake(PPointer(GoF(G, $CC))^, kPLAIN, cTrack);
      Shake(PPointer(GoF(G, $198))^, kPLAIN, cInertia);
      Shake(PPointer(GoF(G, $D0))^, kPLAIN, 'i14 i18 f20');
      C := PPointer(FA(G, $50, kSC))^;
      SetV(CoordsF(C), GenS(4), GenS(4), GenS(4));
      C := PPointer(FA(G, $70, kSC))^;
      SetV(CoordsF(C), GenS(180), GenS(180), GenS(180));
    end;
  for K := 0 to cPlayers - 1 do
    Shake(W^.Pl[K], kPLAIN, cPlayer);
  Shake(RotateLogic, kPLAIN, 'f48 f4C b50 i54 b58 b59 f5C v60 f6C f70 b74 b75 b76 f78 f7C f80 f84 f88 b8C b8D v90 v9C vA8');
end;

procedure RunFn(N, Side: Integer);
var
  Args: array[0..31] of LongWord;
  K, A: Integer;
  V: Single;
  R: TFnRes;
  P: Pointer;
  PS: AnsiString;
begin
  Move(ArenaCopy^, Arena^, ArenaUsed);
  FnPure := cFnUnits[Fns[N].AUnit] = 'Misc';
  RecBegin(Side, dgLog or dgSockets);
  CalmPos := CallCW <> $127F;
  ShakeWorld;
  { distances between the places of a formation as the scripts set them: with 0 or NaN the ring of 0x7B7264 and
    0x7B65FC, which grows until it has a place for each unit, never ends (in the original too) }
  for K := 0 to cPlayers * cGroups - 1 do
    for A := 0 to 1 do
      PSingle(GrF(W^.Gr[K div cGroups, K mod cGroups], $88 + A * 4))^ := 0.5 + A * 0.25;
  { the machine that runs: of a game object, a group or a player }
  K := 1 + Rnd mod 4;
  PutP(W^.GoSM, $10, W^.GO[K]);
  case Rnd mod 4 of
    0: P := nil;
    1: P := W^.PlSM[Rnd mod cPlayers];
    2: P := W^.GrSM[Rnd mod cPlayers, Rnd mod cGroups];
  else
    P := W^.GoSM;
  end;
  if (P = nil) or (Pos('my', LowerCase(string(Fns[N].Name))) > 0) then
    if Rnd mod 8 <> 0 then
      P := W^.GoSM;
  if Pos('fromgroupdirection', LowerCase(string(Fns[N].Name))) > 0 then
    P := W^.GoSM;               { these take the owner of the running machine for a game object without a test }
  PutP(W^.Dms, $50, P);
  K := Rnd;
  if Side = 0 then
    OrigPokeLong($8F2008, K)
  else
    OC3Random.RandSeed := K;
  SnapRegions;
  FnTextPort[15] := '';
  LogReset;
  A := 0;
  P := nil;
  PS := '';
  if Fns[N].Res = 's' then      { the address of a string result comes first }
  begin
    if Side = 0 then
      Args[0] := LongWord(@P)
    else
      Args[0] := LongWord(@FnTextPort[15]);
    A := 1;
  end;
  FnArgs := '';
  for K := 0 to High(Fns[N].Params) do
    with Fns[N].Params[K] do
    begin
      FillChar(FnVars[K], SizeOf(FnVars[K]), 0);
      case Kind of
        'f':
          begin
            V := DrawFloat;
            Args[A] := PLongWord(@V)^;
          end;
        'b': Args[A] := Rnd and 1;
        's', 'c':
          begin
            if (PS = '') or (Rnd mod 3 <> 0) then      { else the text before: a search that finds something }
              PS := cFnTexts[Rnd mod 20];
            if Kind = 'c' then
              Args[A] := Ord(AnsiChar(',')) + Rnd mod 3
            else if Side = 0 then
              Args[A] := LongWord(OLit(PS))
            else
            begin
              FnTextPort[K] := PS;
              UniqueString(FnTextPort[K]);
              if IsVar then
                Args[A] := 0
              else
                Args[A] := LongWord(Pointer(FnTextPort[K]));
            end;
          end;
        'p':
          begin

            FillChar(FnVars[K], SizeOf(FnVars[K]), 1 + K);
            Args[A] := LongWord(@FnVars[K]);
          end;
        'y': Args[A] := Rnd mod 12;
        'w', 'h': Args[A] := Rnd mod 300;
      else
        Args[A] := DrawInt(Role);
      end;
      if (Kind = 's') then
        FnArgs := FnArgs + ' "' + PS + '"'
      else if Kind = 'f' then
        FnArgs := FnArgs + ' ' + FloatToStr(V)
      else
        FnArgs := FnArgs + ' ' + IntToHex(Args[A], 1);
      if IsVar then
      begin
        PLongWord(@FnVars[K])^ := Args[A];
        Args[A] := LongWord(@FnVars[K]);
        if (Kind = 's') and (Side = 1) then
          Args[A] := LongWord(@FnTextPort[K]);
      end;
      Inc(A);
    end;
  PS := '';
  FillChar(R, SizeOf(R), 0);
  StackFill(FnFillWord);
  if Side = 0 then
    CallStd(Fns[N].Orig, @Args, A, Fns[N].Res = 'f', R)
  else
    CallStd(Fns[N].Port, @Args, A, Fns[N].Res = 'f', R);
  if R.Left <> 0 then
  begin
    LogS('stack ');
    LogI(R.Left);
  end;
  case Fns[N].Res of
    'i', 'p': LogWord(R.Eax);
    'b': LogI(Ord(R.Eax and $FF <> 0));
    'y', 'c': LogI(R.Eax and $FF);
    'w', 'h': LogI(R.Eax and $FFFF);
    'f':
      begin
        V := R.F;
        LogFields(@V, 'f0');
      end;
    's':
      if Side = 0 then
      begin
        LogStr(P);
        FreeOrigStr(P);
      end
      else
        LogStr(Pointer(FnTextPort[15]));
  end;
  for K := 0 to High(Fns[N].Params) do
    with Fns[N].Params[K] do
      if IsVar then
        case Kind of
          's':
            if Side = 0 then
            begin
              LogStr(PPointer(@FnVars[K])^);
              FreeOrigStr(PPointer(@FnVars[K])^);
            end
            else
              LogStr(Pointer(FnTextPort[K]));
          'f': LogFields(@FnVars[K], 'f0');
        else
          LogWord(PLongWord(@FnVars[K])^);
        end
      else if Kind = 'p' then
        LogHex(@FnVars[K], 16);
  LogChanges;
end;

procedure R_Fn(Side: Integer; var I: TInp; var O: TOut);
begin
  RunFn(FnNow, Side);
  O.Text := LogText;
end;

const
  { not in the permanent comparison }
  cFnSkip: array[0..28] of ShortString = (
    { memory by its address: a wrong one ends the program }
    'reallocmem', 'freemem', 'mergestreamtypebase',
    { a loop or a buffer as large as the number drawn here, or with its steps: billions in the original too }
    'topologysetbuffersize', 'getmapaverageheight', 'getmapminheight', 'getmapmaxheight', 'getmapminmaxheight', 'getmapaverageangle', 'getmapaverageheightinrect',
    'getmapminheightinrect', 'getmapmaxheightinrect', 'getmapminmaxheightinrect', 'mapdrawcollision',
    'tracelinequadtree', 'tracelinequadtreeext', 'mapworldupdateterraindata',
    { this computer, or a value of the start of the program, which the mapped original has not run }
    'lanmyinfohost', 'lanmyinfoip', 'lanmyinfoplayer', 'getrandomkey', 'getrandomextkey64',
    'getkeynamebycode', 'getkeycodebyname', 'getformatsyntaxtag', 'getformatsyntaxarg', 'randomext',
    { the original reads past the end of an array: 0x7C1290 one row and one column, 0x78D138 the army -1 }
    'getgroupgameobjecthandlebygridcolrownearest', 'getplayerarmyrelativequartertogroupbyhandle');

  { and of the unit Misc everything that works on a file, a bitmap or a routine by its address }
  cFnSkipPart: array[0..6] of ShortString = ('file', 'bitmap', 'seek', 'read', 'write', 'buffer', 'procaddress');

function FnSkipped(const AUnit, Name: string): Boolean;
var
  K: Integer;
begin
  Result := True;
  for K := 0 to High(cFnSkip) do
    if (Name = string(cFnSkip[K])) or ((Pos('getformatsyntax', Name) = 1) and (Pos(string(cFnSkip[K]), Name) = 1)) then
      Exit;
  if Pos('varscount', Name) > 0 then
    Exit;
  if AUnit = 'Misc' then
    for K := 0 to High(cFnSkipPart) do
      if Pos(string(cFnSkipPart[K]), Name) > 0 then
        Exit;
  Result := False;
end;

{ -fns <unit, part of a name or =unit> <runs> <first>: every function on its own, one line each:
  runs the original finished, runs that differ, the first difference
  -fnstest <runs>: all of them but cFnSkip, as a test; with -part }
function FnsMeasure(const Filter: string; Runs, First: Integer; Test: Boolean): Integer;
var
  N, K, J, Fin, Bad, Undef, Done, Some: Integer;
  Seen: array of AnsiString;       { the results that differ from each other: 1 means that nothing was tested }
  T: TTest;
  I: TInp;
  O0, O1: TOut;
  S: LongWord;
  D, X: string;
begin
  Result := 0;
  Done := 0;
  Some := 0;
  FnWorlds;
  FillChar(I, SizeOf(I), 0);
  T := Default(TTest);
  T.Run := R_Fn;
  for N := First to FnCount - 1 do
  begin
    if Copy(Filter, 1, 1) = '=' then
    begin
      if LowerCase(Copy(Filter, 2, 99)) <> LowerCase(string(cFnUnits[Fns[N].AUnit])) then
        Continue;
    end
    else if (Filter <> '') and (Filter <> '*') and (LowerCase(Filter) <> LowerCase(string(cFnUnits[Fns[N].AUnit]))) and
      (Pos(LowerCase(Filter), LowerCase(string(Fns[N].Name))) = 0) then
      Continue;
    if (Fns[N].Orig = nil) or (Fns[N].Port = nil) then
      Continue;
    if Test and ((N mod Parts <> Part) or (cFnUnits[Fns[N].AUnit] = 'Debug') or FnSkipped(string(cFnUnits[Fns[N].AUnit]), LowerCase(string(Fns[N].Name)))) then
      Continue;
    Write(N, ' ', cFnUnits[Fns[N].AUnit], ' ', Fns[N].Name, ' ', IntToHex(PtrUInt(Fns[N].Orig) - PtrUInt(OA(0)), 6));
    Flush(Output);
    FnNow := N;
    Fin := 0;
    Bad := 0;
    Undef := 0;
    Seen := nil;
    D := '';
    X := '';
    Seed := $2545F491 xor LongWord(N * 7919) xor SeedOption;
    for K := 1 to Runs do
    begin
      { not the generator's own result put back as its seed: that runs into a short circle }
      S := (LongWord(N * 1009 + K) xor SeedOption) * LongWord($9E3779B1);
      RunSide(T, 0, I, O0, S);
      if O0.Exc <> '' then
      begin
        X := string(O0.Exc);
        Continue;
      end;
      { the same call with other words on the stack: a result that changes is one the original never sets }
      FnFillWord := $41414141;
      RunSide(T, 0, I, O1, S);
      FnFillWord := 0;
      if not SameOut(O0, O1) then
      begin
        Inc(Undef);
        Continue;
      end;
      Inc(Fin);
      FnArgs0 := FnArgs;
      J := High(Seen);
      while (J >= 0) and (Seen[J] <> O0.Text) do
        Dec(J);
      if J < 0 then
      begin
        SetLength(Seen, Length(Seen) + 1);
        Seen[High(Seen)] := O0.Text;
      end;
      if Fin <= Show - 10 then              { -show 15: the first five results }
        WriteLn('  ', FnArgs, ' = ', Esc(Copy(O0.Text, 1, 300)));
      RunSide(T, 1, I, O1, S);
      if not SameOut(O0, O1) then
      begin
        Inc(Bad);
        if D = '' then
          D := '  args' + FnArgs0 + #10'  args' + FnArgs + #10'  ORIG ' + Esc(Copy(O0.Text, 1, 300)) + #10'  PORT ' + Esc(Copy(O1.Text, 1, 300)) + ' ' + string(O1.Exc);
      end;
      StrPoolReset;
    end;
    WriteLn(' fin ', Fin, ' bad ', Bad, ' undef ', Undef, ' var ', Length(Seen), ' ', X);
    if D <> '' then
      WriteLn('  ', Fns[N].Decl, #10, D);
    Inc(Done, Ord(Fin > 0));
    Inc(Some, Ord(Length(Seen) > 1));
    if Bad > 0 then
    begin
      Inc(Result);
      WriteLn('  -> ', Bad, ' of ', Fin, ' differ');
    end;
  end;
  WriteLn('OC3Diff: ', Done, ' script functions, ', Result, ' differ, ', Runs, ' inputs each, ', Some,
    ' with more than one result');
end;
