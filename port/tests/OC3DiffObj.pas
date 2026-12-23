unit OC3DiffObj;
{ Objects for the differential harness: instances of the original's classes (found by class name through their VMT,
  memory of this program's heap), strings and fields by offset, a log of fields that reads both sides the same way,
  and detours, which replace a routine of either side by one of the harness (sockets, message boxes).
  Nothing of the original is started: an instance is zeroed memory with the class pointer, as NewInstance makes it,
  and its fields are set by the test; a constructor is only called where it touches nothing of the system. }

{$mode delphi}
{$asmmode intel}

interface

uses
  Windows, SysUtils, OC3DiffImage, OC3Diag;

{ the class (VMT address in this process) of the original }
function OVMT(const Name: ShortString): Pointer;
function OSize(const Name: ShortString): Integer;
{ an instance without a constructor call }
function ONew(const Name: ShortString): Pointer;
{ an instance made by a constructor without parameters at Ctor }
function OCreate(const Name: ShortString; Ctor: LongWord): Pointer;
{ replaces the N-th virtual method of one object of the original (a copy of its class) }
procedure OSlot(Obj: Pointer; N: Integer; Code: Pointer);
{ a Delphi 7 string constant (reference count -1) that stays valid; released only by StrPoolReset }
function OLit(const S: AnsiString): Pointer;
procedure StrPoolReset;

{ fields by offset }
procedure PutL(Obj: Pointer; Ofs: Integer; V: LongWord);
procedure PutP(Obj: Pointer; Ofs: Integer; V: Pointer);
procedure PutByte(Obj: Pointer; Ofs: Integer; V: Byte);
procedure PutF(Obj: Pointer; Ofs: Integer; V: Single);
function GetL(Obj: Pointer; Ofs: Integer): LongWord;
function GetP(Obj: Pointer; Ofs: Integer): Pointer;
function GetByte(Obj: Pointer; Ofs: Integer): Byte;
{ the bytes of an AnsiString variable: the length is at -4 for Delphi 7 and for FPC }
function StrOf(P: Pointer): AnsiString;

{ the log of a run (becomes TOut.Text) }
procedure LogReset;
procedure LogS(const S: AnsiString);
procedure LogI(V: Integer);
procedure LogX(V: LongWord);
procedure LogStr(P: Pointer);
procedure LogHex(P: Pointer; N: Integer);
{ fields of an object: tokens '<kind><offset in hex>', kinds i (32 bits), w (16), b (8), f (32 bits, NaN is equal
  to NaN), s (string) }
procedure LogFields(Obj: Pointer; const Spec: AnsiString);
function LogText: AnsiString;

{ detours: a jump at the start of Target, in groups (bits); only the groups of the last DetourSelect are in place }
procedure Detour(Group: LongWord; Target, Hook: Pointer);
procedure DetourSelect(Groups: LongWord);
{ the target of the N-th call instruction (E8) from Code on: private routines of the port's units }
function CallTarget(Code: Pointer; N: Integer): Pointer;
{ committed memory that can be read }
function Readable(P: Pointer): Boolean;

implementation

type
  TPatch = record
    P: PByte;
    Group: LongWord;
    Active: Boolean;
    Old, New: array[0..4] of Byte;
  end;

var
  Names: array of record
    Name: ShortString;
    VMT: Pointer;
  end;
  Pool: array of Pointer;
  PoolCount: Integer = 0;
  Buf: AnsiString;
  BufLen: Integer = 0;
  Patches: array of TPatch;
  Selected: LongWord = 0;

function ScanVMT(const Name: ShortString): Pointer;
var
  P, E, N: PByte;
begin
  { a VMT of Delphi 7 is the address in its own field at -76; the class name is at -44 }
  P := OA($401000);
  E := OA($8F1DA8 - 80);
  while P < E do
  begin
    if PPointer(P)^ = P + 76 then
    begin
      N := PPointer(P + 32)^;
      if (N >= PByte(OA($401000))) and (N < E) and (PShortString(N)^ = Name) then
        Exit(P + 76);
    end;
    Inc(P, 4);
  end;
  WriteLn('OC3DiffObj: no class ', Name, ' in the original');
  Halt(2);
end;

function OVMT(const Name: ShortString): Pointer;
var
  K: Integer;
begin
  for K := 0 to High(Names) do
    if Names[K].Name = Name then
      Exit(Names[K].VMT);
  Result := ScanVMT(Name);
  SetLength(Names, Length(Names) + 1);
  Names[High(Names)].Name := Name;
  Names[High(Names)].VMT := Result;
end;

function OSize(const Name: ShortString): Integer;
begin
  Result := PInteger(PByte(OVMT(Name)) - 40)^;
end;

function ONew(const Name: ShortString): Pointer;
var
  N: Integer;
begin
  N := OSize(Name) + 256;
  Result := System.GetMem(N);
  FillChar(Result^, N, 0);
  PPointer(Result)^ := OVMT(Name);
end;

type
  TOrigCtor = function(Cls: Pointer; Alloc: Integer): Pointer;

function OCreate(const Name: ShortString; Ctor: LongWord): Pointer;
begin
  Result := TOrigCtor(OA(Ctor))(OVMT(Name), 1);
end;

var
  SlotVMTs: array of record
    Orig, Copy: Pointer;
    N: Integer;
    Code: Pointer;
  end;

procedure OSlot(Obj: Pointer; N: Integer; Code: Pointer);
var
  K: Integer;
  V, C: PByte;
begin
  V := PPointer(Obj)^;
  for K := 0 to High(SlotVMTs) do
    if (SlotVMTs[K].Orig = V) and (SlotVMTs[K].N = N) and (SlotVMTs[K].Code = Code) then
    begin
      PPointer(Obj)^ := SlotVMTs[K].Copy;
      Exit;
    end;
  C := System.GetMem(76 + 4 * 200);
  Move((V - 76)^, C^, 76 + 4 * 200);
  PPointer(C + 76 + N * 4)^ := Code;
  SetLength(SlotVMTs, Length(SlotVMTs) + 1);
  SlotVMTs[High(SlotVMTs)].Orig := V;
  SlotVMTs[High(SlotVMTs)].Copy := C + 76;
  SlotVMTs[High(SlotVMTs)].N := N;
  SlotVMTs[High(SlotVMTs)].Code := Code;
  PPointer(Obj)^ := C + 76;
end;

function OLit(const S: AnsiString): Pointer;
var
  P: PByte;
begin
  if S = '' then
    Exit(nil);
  P := System.GetMem(Length(S) + 12);
  PInteger(P)^ := -1;
  PInteger(P + 4)^ := Length(S);
  Move(PAnsiChar(S)^, P[8], Length(S) + 1);
  if PoolCount >= Length(Pool) then
    SetLength(Pool, PoolCount * 2 + 64);
  Pool[PoolCount] := P;
  Inc(PoolCount);
  Result := P + 8;
end;

procedure StrPoolReset;
begin
  while PoolCount > 0 do
  begin
    Dec(PoolCount);
    System.FreeMem(Pool[PoolCount]);
  end;
end;

procedure PutL(Obj: Pointer; Ofs: Integer; V: LongWord);
begin
  PLongWord(PByte(Obj) + Ofs)^ := V;
end;

procedure PutP(Obj: Pointer; Ofs: Integer; V: Pointer);
begin
  PPointer(PByte(Obj) + Ofs)^ := V;
end;

procedure PutByte(Obj: Pointer; Ofs: Integer; V: Byte);
begin
  PByte(PByte(Obj) + Ofs)^ := V;
end;

procedure PutF(Obj: Pointer; Ofs: Integer; V: Single);
begin
  PSingle(PByte(Obj) + Ofs)^ := V;
end;

function GetL(Obj: Pointer; Ofs: Integer): LongWord;
begin
  Result := PLongWord(PByte(Obj) + Ofs)^;
end;

function GetP(Obj: Pointer; Ofs: Integer): Pointer;
begin
  Result := PPointer(PByte(Obj) + Ofs)^;
end;

function GetByte(Obj: Pointer; Ofs: Integer): Byte;
begin
  Result := PByte(PByte(Obj) + Ofs)^;
end;

function StrOf(P: Pointer): AnsiString;
begin
  Result := '';
  if P <> nil then
    SetString(Result, PAnsiChar(P), PInteger(PByte(P) - 4)^);
end;

procedure LogReset;
begin
  BufLen := 0;
end;

procedure LogRaw(P: PAnsiChar; N: Integer);
begin
  if N <= 0 then
    Exit;
  if BufLen + N > Length(Buf) then
    SetLength(Buf, (BufLen + N) * 2 + 4096);
  Move(P^, PByte(PAnsiChar(Buf))[BufLen], N);
  Inc(BufLen, N);
end;

procedure LogS(const S: AnsiString);
begin
  LogRaw(PAnsiChar(S), Length(S));
end;

procedure LogI(V: Integer);
var
  S: ShortString;
begin
  Str(V, S);
  LogRaw(@S[1], Length(S));
  LogRaw(' ', 1);
end;

const
  Hex: array[0..15] of AnsiChar = '0123456789ABCDEF';

procedure LogX(V: LongWord);
var
  S: array[0..8] of AnsiChar;
  K: Integer;
begin
  for K := 0 to 7 do
    S[K] := Hex[(V shr (28 - 4 * K)) and 15];
  S[8] := ' ';
  LogRaw(@S, 9);
end;

procedure LogStr(P: Pointer);
begin
  LogRaw('"', 1);
  if P <> nil then
    LogRaw(P, PInteger(PByte(P) - 4)^);
  LogRaw('" ', 2);
end;

procedure LogHex(P: Pointer; N: Integer);
var
  K: Integer;
  S: array[0..1] of AnsiChar;
begin
  for K := 0 to N - 1 do
  begin
    S[0] := Hex[PByte(P)[K] shr 4];
    S[1] := Hex[PByte(P)[K] and 15];
    LogRaw(@S, 2);
  end;
  LogRaw(' ', 1);
end;

procedure LogFields(Obj: Pointer; const Spec: AnsiString);
var
  P, V, C: Integer;
  K: AnsiChar;
  L: LongWord;
begin
  P := 1;
  while P <= Length(Spec) do
  begin
    K := Spec[P];
    Inc(P);
    if K = ' ' then
      Continue;
    V := 0;
    while (P <= Length(Spec)) and (Spec[P] <> ' ') do
    begin
      C := Ord(Spec[P]);
      if C >= Ord('A') then
        C := C - Ord('A') + 10
      else
        C := C - Ord('0');
      V := V * 16 + C;
      Inc(P);
    end;
    case K of
      'i': LogI(Integer(GetL(Obj, V)));
      'w': LogI(PSmallInt(PByte(Obj) + V)^);
      'b': LogI(GetByte(Obj, V));
      'f':
        begin
          L := GetL(Obj, V);
          if L and $7FFFFFFF > $7F800000 then
            LogS('NaN ')
          else
            LogX(L);
        end;
      's': LogStr(GetP(Obj, V));
    else
      WriteLn('OC3DiffObj: bad field kind in ', Spec);
      Halt(2);
    end;
  end;
  LogRaw(#10, 1);
end;

function LogText: AnsiString;
begin
  SetString(Result, PAnsiChar(Buf), BufLen);
end;

procedure Detour(Group: LongWord; Target, Hook: Pointer);
var
  K: Integer;
begin
  SetLength(Patches, Length(Patches) + 1);
  with Patches[High(Patches)] do
  begin
    P := Target;
    Active := False;
    for K := 0 to 4 do
      Old[K] := P[K];
    New[0] := $E9;
    PLongInt(@New[1])^ := LongInt(PByte(Hook) - PByte(Target)) - 5;
  end;
  Patches[High(Patches)].Group := Group;
  Selected := 0;
end;

procedure DetourSelect(Groups: LongWord);
var
  Prot: LongWord;
  N, K: Integer;
  Want: Boolean;
begin
  if Groups = Selected then
    Exit;
  Selected := Groups;
  for N := 0 to High(Patches) do
    with Patches[N] do
    begin
      Want := Group and Groups <> 0;
      if Want = Active then
        Continue;
      Active := Want;
      VirtualProtect(P, 5, PAGE_EXECUTE_READWRITE, @Prot);
      for K := 0 to 4 do
        if Want then
          P[K] := New[K]
        else
          P[K] := Old[K];
      VirtualProtect(P, 5, Prot, @Prot);
      FlushInstructionCache(GetCurrentProcess, P, 5);
    end;
end;

function Readable(P: Pointer): Boolean;
var
  M: TMemoryBasicInformation;
begin
  Result := (PtrUInt(P) > $10000) and (VirtualQuery(P, @M, SizeOf(M)) <> 0) and (M.State = MEM_COMMIT) and
    (M.Protect and (PAGE_NOACCESS or PAGE_GUARD) = 0);
end;

function CallTarget(Code: Pointer; N: Integer): Pointer;
var
  P: PByte;
begin
  P := Code;
  repeat
    { the byte E8 can also be an offset: the target has to be a routine (push ebp; mov ebp, esp;
      the push is another byte under the coverage tool) }
    if (P^ = $E8) and (Abs(PLongInt(P + 1)^) < $4000000) and Readable(P + 5 + PLongInt(P + 1)^) and
      ((PLongWord(P + 5 + PLongInt(P + 1)^)^ or $FF) and $FFFFFF = $E589FF) then
    begin
      if N = 0 then
        Exit(P + 5 + PLongInt(P + 1)^);
      Dec(N);
      Inc(P, 5);
    end
    else
      Inc(P);
  until P > PByte(Code) + 400;
  WriteLn('OC3DiffObj: no call found');
  Halt(2);
end;

initialization
  DiagQuiet := True;      { a failure while the units start is printed, not shown in a window }

end.
