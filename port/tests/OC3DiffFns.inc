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
      AddRegion(G, kGO, False, $A0, $1B4, Nm);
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
      if V <> Regions[NetSide][K].Old[N] then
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
  else
    Result := RndPos;
end;

{ the objects this world adds to the one of OC3DiffWorld.inc }
procedure RicherWorld;
var
  K: Integer;
  G, T: Pointer;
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
    end;
  if NetSide = 0 then
    for K := 0 to cPlayers * cGroups - 1 do       { the ID the collection gives its items }
      PutL(W^.Gr[K div cGroups, K mod cGroups], 8, K mod cGroups);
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

{ -fns <unit or part of a name> <runs> <first>: every function on its own, one line each:
  runs the original finished, runs that differ, the first difference }
procedure FnsMeasure(const Filter: string; Runs, First: Integer);
var
  N, K, Fin, Bad, Undef: Integer;
  T: TTest;
  I: TInp;
  O0, O1: TOut;
  S: LongWord;
  D, X: string;
begin
  FnWorlds;
  FillChar(I, SizeOf(I), 0);
  T := Default(TTest);
  T.Run := R_Fn;
  for N := First to FnCount - 1 do
  begin
    if (Filter <> '*') and (LowerCase(Filter) <> LowerCase(string(cFnUnits[Fns[N].AUnit]))) and
      (Pos(LowerCase(Filter), LowerCase(string(Fns[N].Name))) = 0) then
      Continue;
    if (Fns[N].Orig = nil) or (Fns[N].Port = nil) then
      Continue;
    Write(N, ' ', cFnUnits[Fns[N].AUnit], ' ', Fns[N].Name, ' ', IntToHex(PtrUInt(Fns[N].Orig) - PtrUInt(OA(0)), 6));
    Flush(Output);
    FnNow := N;
    Fin := 0;
    Bad := 0;
    Undef := 0;
    D := '';
    X := '';
    Seed := $2545F491 xor LongWord(N * 7919) xor SeedOption;
    for K := 1 to Runs do
    begin
      S := Rnd;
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
      RunSide(T, 1, I, O1, S);
      if not SameOut(O0, O1) then
      begin
        Inc(Bad);
        if D = '' then
          D := '  args' + FnArgs0 + #10'  args' + FnArgs + #10'  ORIG ' + Esc(Copy(O0.Text, 1, 300)) + #10'  PORT ' + Esc(Copy(O1.Text, 1, 300)) + ' ' + string(O1.Exc);
      end;
      StrPoolReset;
      Seed := S;
    end;
    WriteLn(' fin ', Fin, ' bad ', Bad, ' undef ', Undef, ' ', X);
    if D <> '' then
      WriteLn('  ', Fns[N].Decl, #10, D);
  end;
end;
