unit OC3DiffImage;
{ Maps the original game exe into this process for the differential harness (OC3Diff.lpr), without running any of
  its code: headers and sections are copied to the preferred image base (or relocated with the .reloc table when
  that range is taken), every import slot points at a stub that raises EOrigImport, and the entry point, TLS
  callbacks and unit initialization of the original are never run. Only routines that touch no globals other than
  constants (or globals this harness sets itself, see OrigPoke) can be called. The exe stays local: nothing of it
  is part of the repository. }

{$mode delphi}

interface

uses
  Windows, SysUtils;

type
  EOrigImport = class(Exception);

const
  cOrigBase = $400000;

var
  OrigLoaded: Boolean = False;
  OrigError: string = '';
  OrigDelta: PtrInt = 0;     { actual base - preferred base (0 unless relocated) }
  OrigSize: LongWord = 0;    { SizeOfImage }
  OrigImportRet: LongWord = 0;  { return address (original's) of the first import call of the last run }
  OrigRaised: ShortString = '';  { class of the last exception the original raised (Delphi raise) }

{ maps the exe; False with OrigError set when it is missing or cannot be mapped }
function OrigMap(const FileName: string): Boolean;
{ the address in this process of an address of the original image }
function OA(Addr: LongWord): Pointer;
procedure OrigPokeByte(Addr: LongWord; B: Byte);
procedure OrigPokeLong(Addr: LongWord; L: LongWord);

implementation

const
  { and the memory of a TMemoryStream, the addresses of a text }
  cPureImports: array[0..13] of AnsiString = ('GlobalAlloc', 'GlobalReAlloc', 'GlobalFree', 'GlobalLock', 'GlobalUnlock',
    'GlobalHandle', 'inet_addr', 'inet_ntoa', 'CompareStringA', 'CharUpperBuffA', 'CharLowerBuffA', 'CharUpperA',
    'CharLowerA', 'lstrlenA');

procedure ImportStubArgs(Code: LongWord; Args: PPointer; Ret: LongWord);
var
  Obj, VMT: Pointer;
begin
  { System.@RaiseExcept 0x404D62 calls RaiseException($0EEDFADE, 1, 7, Args): Args[1] is the exception object of
    the original, its class name (ShortString) is at VMT-44 }
  if (Code = $0EEDFADE) and (Args <> nil) then
  begin
    Obj := PPointer(PAnsiChar(Args) + 4)^;
    if Obj <> nil then
    begin
      VMT := PPointer(Obj)^;
      OrigRaised := PShortString(PPointer(PAnsiChar(VMT) - 44)^)^;
    end;
  end;
  if OrigImportRet = 0 then
    OrigImportRet := Ret - LongWord(OrigDelta);
  raise EOrigImport.Create('the original called one of its imports (not available in the harness)');
end;

procedure ImportStub; assembler; nostackframe;
asm
  mov eax, [esp + 4]
  mov edx, [esp + 16]
  mov ecx, [esp]
  jmp ImportStubArgs
end;

function OA(Addr: LongWord): Pointer;
begin
  Result := Pointer(PtrInt(Addr) + OrigDelta);
end;

procedure OrigPokeByte(Addr: LongWord; B: Byte);
begin
  PByte(OA(Addr))^ := B;
end;

procedure OrigPokeLong(Addr: LongWord; L: LongWord);
begin
  PLongWord(OA(Addr))^ := L;
end;

function RdW(const D: array of Byte; O: Integer): Word;
begin
  Result := D[O] or (D[O + 1] shl 8);
end;

function RdL(const D: array of Byte; O: Integer): LongWord;
begin
  Result := D[O] or (D[O + 1] shl 8) or (D[O + 2] shl 16) or (LongWord(D[O + 3]) shl 24);
end;

function OrigMap(const FileName: string): Boolean;
var
  F: File;
  D: array of Byte;
  Size, PE, NSec, OptSz, SecOff, I, K: Integer;
  ImageBase, SizeOfImage, SizeOfHeaders, VA, VS, RS, RP, RelRVA, RelSize, ImpRVA: LongWord;
  Base: PByte;
  P: PByte;
  BlockRVA, BlockSize, N: LongWord;
  E: Word;
  Desc, Thunk: PLongWord;
  Chars, OldProt: LongWord;
  NameThunk: PLongWord;
  Fn: Pointer;
  ImpName: AnsiString;
begin
  Result := False;
  if not FileExists(FileName) then
  begin
    OrigError := 'original exe not found: ' + FileName;
    Exit;
  end;
  AssignFile(F, FileName);
  FileMode := 0;
  Reset(F, 1);
  Size := FileSize(F);
  SetLength(D, Size);
  BlockRead(F, D[0], Size);
  CloseFile(F);
  if (Size < $400) or (RdW(D, 0) <> $5A4D) then
  begin
    OrigError := 'not a PE file';
    Exit;
  end;
  PE := RdL(D, $3C);
  NSec := RdW(D, PE + 6);
  OptSz := RdW(D, PE + 20);
  ImageBase := RdL(D, PE + 24 + 28);
  SizeOfImage := RdL(D, PE + 24 + 56);
  SizeOfHeaders := RdL(D, PE + 24 + 60);
  ImpRVA := RdL(D, PE + 24 + 96 + 1 * 8);
  RelRVA := RdL(D, PE + 24 + 96 + 5 * 8);
  RelSize := RdL(D, PE + 24 + 96 + 5 * 8 + 4);
  if ImageBase <> cOrigBase then
  begin
    OrigError := 'unexpected image base';
    Exit;
  end;
  Base := VirtualAlloc(Pointer(ImageBase), SizeOfImage, MEM_RESERVE or MEM_COMMIT, PAGE_EXECUTE_READWRITE);
  if Base = nil then
  begin
    if RelSize = 0 then
    begin
      OrigError := 'preferred base taken and no relocations';
      Exit;
    end;
    Base := VirtualAlloc(nil, SizeOfImage, MEM_RESERVE or MEM_COMMIT, PAGE_EXECUTE_READWRITE);
    if Base = nil then
    begin
      OrigError := 'VirtualAlloc failed';
      Exit;
    end;
  end;
  OrigDelta := PtrInt(Base) - PtrInt(ImageBase);
  OrigSize := SizeOfImage;
  Move(D[0], Base^, SizeOfHeaders);
  SecOff := PE + 24 + OptSz;
  for I := 0 to NSec - 1 do
  begin
    VS := RdL(D, SecOff + I * 40 + 8);
    VA := RdL(D, SecOff + I * 40 + 12);
    RS := RdL(D, SecOff + I * 40 + 16);
    RP := RdL(D, SecOff + I * 40 + 20);
    if RS > VS then
      RS := VS;
    if (RS > 0) and (RP + RS <= LongWord(Size)) then
      Move(D[RP], (Base + VA)^, RS);
  end;
  { relocations (only when the preferred base was taken) }
  if OrigDelta <> 0 then
  begin
    P := Base + RelRVA;
    while P < Base + RelRVA + RelSize do
    begin
      BlockRVA := PLongWord(P)^;
      BlockSize := PLongWord(P + 4)^;
      if BlockSize < 8 then
        Break;
      N := (BlockSize - 8) div 2;
      for K := 0 to Integer(N) - 1 do
      begin
        E := PWord(P + 8 + K * 2)^;
        if E shr 12 = 3 then
          Inc(PLongWord(Base + BlockRVA + (E and $FFF))^, OrigDelta);
      end;
      Inc(P, BlockSize);
    end;
  end;
  { imports: every slot of every descriptor -> ImportStub, except a few pure functions of the system (no state,
    no side effects: string comparison and case mapping the RTL string routines of the original call) }
  if ImpRVA <> 0 then
  begin
    Desc := PLongWord(Base + ImpRVA);
    while (Desc[3] <> 0) or (Desc[4] <> 0) do
    begin
      Thunk := PLongWord(Base + Desc[4]);
      if Desc[0] <> 0 then
        NameThunk := PLongWord(Base + Desc[0])
      else
        NameThunk := Thunk;
      while Thunk^ <> 0 do
      begin
        Fn := nil;
        if NameThunk^ and $80000000 = 0 then
        begin
          ImpName := PAnsiChar(Base + NameThunk^ + 2);
          for K := 0 to High(cPureImports) do
            if ImpName = cPureImports[K] then
              Fn := GetProcAddress(LoadLibraryA(PAnsiChar(Base + Desc[3])), PAnsiChar(ImpName));
        end;
        if Fn = nil then
          Fn := @ImportStub;
        Thunk^ := LongWord(PtrUInt(Fn));
        Inc(Thunk);
        Inc(NameThunk);
      end;
      Inc(Desc, 5);
    end;
  end;
  { the protection of the sections as the system loader gives it: code and read-only data cannot be written (a
    write of the original through a pointer into its code, e.g. the #0 of an empty string at 0x4058C5, is an
    access violation as in the game, not a silent change of the image) }
  for I := 0 to NSec - 1 do
  begin
    VS := RdL(D, SecOff + I * 40 + 8);
    VA := RdL(D, SecOff + I * 40 + 12);
    Chars := RdL(D, SecOff + I * 40 + 36);
    if (VS > 0) and (Chars and $80000000 = 0) then
    begin
      if Chars and $20000000 <> 0 then
        VirtualProtect(Base + VA, VS, PAGE_EXECUTE_READ, @OldProt)
      else
        VirtualProtect(Base + VA, VS, PAGE_READONLY, @OldProt);
    end;
  end;
  OrigLoaded := True;
  Result := True;
end;

end.
