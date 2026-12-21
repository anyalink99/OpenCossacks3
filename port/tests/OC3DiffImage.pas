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

{ maps the exe; False with OrigError set when it is missing or cannot be mapped }
function OrigMap(const FileName: string): Boolean;
{ the address in this process of an address of the original image }
function OA(Addr: LongWord): Pointer;
procedure OrigPokeByte(Addr: LongWord; B: Byte);
procedure OrigPokeLong(Addr: LongWord; L: LongWord);

implementation

procedure ImportStub;
begin
  raise EOrigImport.Create('the original called one of its imports (not available in the harness)');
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
  { imports: every slot of every descriptor -> ImportStub }
  if ImpRVA <> 0 then
  begin
    Desc := PLongWord(Base + ImpRVA);
    while (Desc[3] <> 0) or (Desc[4] <> 0) do
    begin
      Thunk := PLongWord(Base + Desc[4]);
      while Thunk^ <> 0 do
      begin
        Thunk^ := LongWord(PtrUInt(@ImportStub));
        Inc(Thunk);
      end;
      Inc(Desc, 5);
    end;
  end;
  OrigLoaded := True;
  Result := True;
end;

end.
