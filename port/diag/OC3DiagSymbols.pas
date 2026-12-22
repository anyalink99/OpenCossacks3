unit OC3DiagSymbols;
{ Address -> source file, line and routine name for the error reports.

  The FPC RTL unit lnfodwrf reads the DWARF sections from the start for every address it is asked about; the
  game's .debug_info is about 80 MB, so a stack trace of the game took seconds per frame. This unit reads the
  small .debug_line section (the line table) and the COFF symbol table once, keeps them sorted, and answers each
  address by a binary search.

  - Lines: DWARF 2-4 line programs of .debug_line (what FPC writes with -gw2 -gl).
  - Routine names: the COFF symbol table of the image (FPC's internal linker writes one unless -Xs); it also
    names the routines of the RTL and the LCL, which have no line information.
  - A release build keeps its debug information in a separate file (-Xg, "<exe>.dbg"); when the image has no
    .debug_line section, that file is read instead.

  Thread safety: SymbolsLoad and SymbolsLookup take a lock of their own. }

{$I oc3.inc}

interface

uses
  Windows, Classes, SysUtils;

type
  TSymbolInfo = record
    Source: string;          { file name without the directory; '' when unknown }
    Line: Integer;
    Routine: string;         { readable routine name; '' when unknown }
  end;

{ reads the line table and the symbols of the executable (or of its .dbg file); the first call does the work
  (a fraction of a second), later calls return at once }
function SymbolsLoad: Boolean;
{ file, line and routine of an address of the executable; other modules (DLLs) give False }
function SymbolsLookup(P: Pointer; out Info: TSymbolInfo): Boolean;
{ what was read, for the report: '<file>, N line rows, M symbols, K routine ranges' }
function SymbolsSummary: string;
{ release builds: name and CRC-32 of the .dbg file that belongs to this exe ('OpenCossacks3.dbg crc32 29065A48'),
  '' for a build with the debug information inside the exe }
function SymbolsBuildId: string;
{ offline (tools): reads a .dbg (or an exe with debug information) instead of the running exe; addresses are
  then those of the file's own image base (SymbolsImageBase) }
function SymbolsLoadFile(const FileName: string): Boolean;
function SymbolsImageBase: PtrUInt;
{ the FPC mangled name in a readable form: UNIT.CLASS.METHOD }
function SymbolsDemangle(const Name: string): string;

implementation

type
  TLineRow = packed record
    Addr: DWORD;
    FileIdx: Integer;        { -1: end of a sequence (no line from here up to the next row) }
    Line: Integer;
  end;

  TSymRow = packed record
    Addr: DWORD;
    NameIdx: Integer;
  end;

  TRange = packed record
    Start, Stop: DWORD;
  end;

var
  Lock: TRTLCriticalSection;
  Loaded, LoadTried: Boolean;
  Rows: array of TLineRow;
  RowCount: Integer;
  Files: TStringList;                  { in order of first use: rows keep indexes into it }
  FileLookup: TStringList;             { sorted, Objects = index into Files }
  Syms: array of TSymRow;
  SymCount: Integer;
  SymNames: TStringList;
  Frames: array of TRange;             { routines with debug information (.debug_frame), sorted }
  FrameCount: Integer;
  ImageLow, ImageHigh: PtrUInt;
  SourceFile: string;
  LinkName: string;                    { .gnu_debuglink of the exe (release builds) }
  LinkCRC: DWORD;

{ ---- reading a PE/COFF file }

type
  TSection = record
    Name: string;
    VirtualAddress, RawSize, RawPtr: DWORD;
  end;

  { the headers, the symbol table and its string table of a PE file; sections are read when needed, so that
    the whole file (over 100 MB with debug information) is never held in memory }
  TImage = record
    FileName: string;
    ImageBase: DWORD;
    Sections: array of TSection;
    Symbols: TBytes;                   { symbol table followed by the string table }
    SymCount: DWORD;
  end;

function ReadRange(const FileName: string; Off: Int64; Size: DWORD; out B: TBytes): Boolean;
var
  F: TFileStream;
begin
  Result := False;
  SetLength(B, 0);
  try
    F := TFileStream.Create(FileName, fmOpenRead or fmShareDenyNone);
    try
      if Off + Size > F.Size then Exit;
      SetLength(B, Size);
      F.Position := Off;
      if Size > 0 then
        F.ReadBuffer(B[0], Size);
      Result := True;
    finally
      F.Free;
    end;
  except
    SetLength(B, 0);
    Result := False;
  end;
end;

function U16(const B: TBytes; Off: SizeInt): Word; inline;
begin
  Result := PWord(@B[Off])^;
end;

function U32(const B: TBytes; Off: SizeInt): DWORD; inline;
begin
  Result := PDWord(@B[Off])^;
end;

function CStr(const B: TBytes; Off: SizeInt; MaxLen: SizeInt): string;
var
  E: SizeInt;
begin
  Result := '';
  if (Off < 0) or (Off >= Length(B)) then Exit;
  E := Off;
  while (E < Length(B)) and (E - Off < MaxLen) and (B[E] <> 0) do
    Inc(E);
  SetString(Result, PAnsiChar(@B[Off]), E - Off);
end;

function OpenImage(const FileName: string; out Img: TImage): Boolean;
var
  H, T: TBytes;
  Pe, So, SymPtr, StrSize: DWORD;
  N, OptSize, I: Integer;
  Nm: string;
begin
  Result := False;
  Img.FileName := FileName;
  Img.SymCount := 0;
  SetLength(Img.Sections, 0);
  SetLength(Img.Symbols, 0);
  if not FileExists(FileName) then Exit;
  if not ReadRange(FileName, 0, 4096, H) then Exit;
  if U16(H, 0) <> $5A4D then Exit;
  Pe := U32(H, $3C);
  if (Pe + 248 > 4096) or (U32(H, Pe) <> $00004550) then Exit;
  N := U16(H, Pe + 6);
  SymPtr := U32(H, Pe + 12);
  Img.SymCount := U32(H, Pe + 16);
  OptSize := U16(H, Pe + 20);
  Img.ImageBase := U32(H, Pe + 24 + 28);
  So := Pe + 24 + DWORD(OptSize);
  if So + DWORD(N) * 40 > 4096 then Exit;
  { the symbol table and the string table after it (its first DWORD is its size) }
  if (SymPtr <> 0) and ReadRange(FileName, Int64(SymPtr) + Int64(Img.SymCount) * 18, 4, T) then
  begin
    StrSize := U32(T, 0);
    if not ReadRange(FileName, SymPtr, Img.SymCount * 18 + StrSize, Img.Symbols) then
      Img.SymCount := 0;
  end
  else
    Img.SymCount := 0;
  SetLength(Img.Sections, N);
  for I := 0 to N - 1 do
  begin
    Nm := CStr(H, So + DWORD(I) * 40, 8);
    { long names: "/<offset in the string table>" }
    if (Nm <> '') and (Nm[1] = '/') then
      Nm := CStr(Img.Symbols, Img.SymCount * 18 + DWORD(StrToIntDef(Copy(Nm, 2, 8), 0)), 256);
    Img.Sections[I].Name := Nm;
    Img.Sections[I].VirtualAddress := U32(H, So + DWORD(I) * 40 + 12);
    Img.Sections[I].RawSize := U32(H, So + DWORD(I) * 40 + 16);
    Img.Sections[I].RawPtr := U32(H, So + DWORD(I) * 40 + 20);
  end;
  Result := True;
end;

function ReadSection(const Img: TImage; const Name: string; out B: TBytes): Boolean;
var
  I: Integer;
begin
  Result := False;
  SetLength(B, 0);
  for I := 0 to High(Img.Sections) do
    if Img.Sections[I].Name = Name then
      Exit((Img.Sections[I].RawSize > 0) and ReadRange(Img.FileName, Img.Sections[I].RawPtr, Img.Sections[I].RawSize, B));
end;

{ ---- DWARF line programs }

function ULeb(const B: TBytes; var P: SizeInt): QWord;
var
  Shift: Integer;
  C: Byte;
begin
  Result := 0;
  Shift := 0;
  repeat
    C := B[P];
    Inc(P);
    if Shift < 64 then
      Result := Result or (QWord(C and $7F) shl Shift);
    Inc(Shift, 7);
  until (C and $80) = 0;
end;

function SLeb(const B: TBytes; var P: SizeInt): Int64;
var
  Shift: Integer;
  C: Byte;
begin
  Result := 0;
  Shift := 0;
  repeat
    C := B[P];
    Inc(P);
    if Shift < 64 then
      Result := Result or (Int64(C and $7F) shl Shift);
    Inc(Shift, 7);
  until (C and $80) = 0;
  if (Shift < 64) and ((C and $40) <> 0) then
    Result := Result or (-(Int64(1) shl Shift));
end;

procedure AddRow(Addr: DWORD; FileIdx, Line: Integer);
begin
  if RowCount = Length(Rows) then
    SetLength(Rows, 1024 + RowCount * 2);
  Rows[RowCount].Addr := Addr;
  Rows[RowCount].FileIdx := FileIdx;
  Rows[RowCount].Line := Line;
  Inc(RowCount);
end;

function FileIndex(const Name: string): Integer;
var
  I: Integer;
begin
  { file names repeat across units (the include files) }
  if FileLookup.Find(Name, I) then
    Exit(PtrInt(FileLookup.Objects[I]));
  Result := Files.Add(Name);
  FileLookup.AddObject(Name, TObject(PtrInt(Result)));
end;

procedure ReadLinePrograms(const B: TBytes; Start, Size: DWORD; Delta: PtrInt);
var
  P, UnitEnd, ProgStart: SizeInt;
  UnitLen: DWORD;
  Version: Word;
  HeaderLen: DWORD;
  MinInst, LineRange, OpBase, Op: Byte;
  LineBase: ShortInt;
  StdLen: array[1..255] of Byte;
  UnitFiles: array of Integer;
  I: Integer;
  Name: string;
  Addr: DWORD;
  FileNo, Line: Integer;
  Len: QWord;
  Adj: Integer;
  Next: SizeInt;

  procedure Emit;
  begin
    if (FileNo >= 1) and (FileNo <= Length(UnitFiles)) then
      AddRow(DWORD(PtrInt(Addr) + Delta), UnitFiles[FileNo - 1], Line);
  end;

  procedure ResetState;
  begin
    Addr := 0;
    FileNo := 1;
    Line := 1;
  end;

begin
  P := Start;
  while P + 16 < SizeInt(Start + Size) do
  begin
    UnitLen := U32(B, P);
    if (UnitLen = 0) or (UnitLen >= $FFFFFFF0) then Exit;     { 64-bit DWARF is not written by FPC }
    UnitEnd := P + 4 + SizeInt(UnitLen);
    if UnitEnd > SizeInt(Start + Size) then Exit;
    Version := U16(B, P + 4);
    HeaderLen := U32(B, P + 6);
    ProgStart := P + 10 + SizeInt(HeaderLen);
    P := P + 10;
    MinInst := B[P]; Inc(P);
    if Version >= 4 then Inc(P);                                { maximum_operations_per_instruction }
    Inc(P);                                                     { default_is_stmt }
    LineBase := ShortInt(B[P]); Inc(P);
    LineRange := B[P]; Inc(P);
    OpBase := B[P]; Inc(P);
    if (Version < 2) or (Version > 4) or (LineRange = 0) or (OpBase = 0) then
    begin
      P := UnitEnd;
      Continue;
    end;
    for I := 1 to OpBase - 1 do
    begin
      StdLen[I] := B[P];
      Inc(P);
    end;
    { include directories (not needed: the reports name the file only) }
    while (P < ProgStart) and (B[P] <> 0) do
    begin
      while B[P] <> 0 do Inc(P);
      Inc(P);
    end;
    Inc(P);
    SetLength(UnitFiles, 0);
    while (P < ProgStart) and (B[P] <> 0) do
    begin
      Name := CStr(B, P, 1024);
      Inc(P, Length(Name) + 1);
      ULeb(B, P); ULeb(B, P); ULeb(B, P);
      SetLength(UnitFiles, Length(UnitFiles) + 1);
      UnitFiles[High(UnitFiles)] := FileIndex(ExtractFileName(StringReplace(Name, '/', '\', [rfReplaceAll])));
    end;
    P := ProgStart;
    ResetState;
    while P < UnitEnd do
    begin
      Op := B[P];
      Inc(P);
      if Op >= OpBase then
      begin
        Adj := Op - OpBase;
        Inc(Addr, DWORD(Adj div LineRange) * MinInst);
        Inc(Line, LineBase + Adj mod LineRange);
        Emit;
      end
      else
        case Op of
          0:
            begin
              Len := ULeb(B, P);
              Next := P + SizeInt(Len);
              if Len > 0 then
                case B[P] of
                  1:
                    begin
                      { end_sequence: no line from this address on }
                      AddRow(DWORD(PtrInt(Addr) + Delta), -1, 0);
                      ResetState;
                    end;
                  2: if Len >= 5 then Addr := U32(B, P + 1);
                  3:
                    begin
                      Inc(P);
                      Name := CStr(B, P, 1024);
                      SetLength(UnitFiles, Length(UnitFiles) + 1);
                      UnitFiles[High(UnitFiles)] := FileIndex(ExtractFileName(Name));
                    end;
                end;
              P := Next;
            end;
          1: Emit;
          2: Inc(Addr, DWORD(ULeb(B, P)) * MinInst);
          3: Inc(Line, Integer(SLeb(B, P)));
          4: FileNo := Integer(ULeb(B, P));
          5: ULeb(B, P);
          6, 7, 10, 11: ;
          8: Inc(Addr, DWORD((255 - OpBase) div LineRange) * MinInst);
          9:
            begin
              Inc(Addr, U16(B, P));
              Inc(P, 2);
            end;
        else
          for I := 1 to StdLen[Op] do
            ULeb(B, P);
        end;
    end;
    P := UnitEnd;
  end;
end;

{ ---- routine ranges: the FDEs of .debug_frame (32-bit DWARF 2 as FPC writes it) }

procedure ReadFrames(const B: TBytes; Start, Size: DWORD; Delta: PtrInt);
var
  P, E: SizeInt;
  Len, Id: DWORD;
begin
  P := Start;
  while P + 16 <= SizeInt(Start + Size) do
  begin
    Len := U32(B, P);
    if (Len = 0) or (Len >= $FFFFFFF0) then Exit;
    E := P + 4 + SizeInt(Len);
    if E > SizeInt(Start + Size) then Exit;
    Id := U32(B, P + 4);
    if (Id <> $FFFFFFFF) and (Len >= 12) then
    begin
      if FrameCount = Length(Frames) then
        SetLength(Frames, 1024 + FrameCount * 2);
      Frames[FrameCount].Start := DWORD(PtrInt(U32(B, P + 8)) + Delta);
      Frames[FrameCount].Stop := Frames[FrameCount].Start + U32(B, P + 12);
      Inc(FrameCount);
    end;
    P := E;
  end;
end;

{ ---- COFF symbols }

procedure ReadSymbols(const Img: TImage; Delta: PtrInt);
var
  I, Aux, Sec: Integer;
  E, StrTab: DWORD;
  B: TBytes;
  Name: string;
  Value: DWORD;
  StorageClass: Byte;
begin
  if Img.SymCount = 0 then Exit;
  B := Img.Symbols;
  StrTab := Img.SymCount * 18;
  I := 0;
  while DWORD(I) < Img.SymCount do
  begin
    E := DWORD(I) * 18;
    Value := U32(B, E + 8);
    Sec := SmallInt(U16(B, E + 12));
    StorageClass := B[E + 16];
    Aux := B[E + 17];
    { code symbols: external (2) and static (3) symbols of an executable section }
    if (StorageClass in [2, 3]) and (Sec >= 1) and (Sec <= Length(Img.Sections)) and
      (Img.Sections[Sec - 1].Name = '.text') then
    begin
      if U32(B, E) = 0 then
        Name := CStr(B, StrTab + U32(B, E + 4), 1024)
      else
        Name := CStr(B, E, 8);
      { DEBUGSTART_/DEBUGEND_/DEBUGINFO_ mark the bounds of a unit, not a routine }
      if (Name <> '') and (Name[1] <> '.') and (Pos('DEBUGSTART_', Name) <> 1) and (Pos('DEBUGEND_', Name) <> 1) and
        (Pos('DEBUGINFO_', Name) <> 1) then
      begin
        if SymCount = Length(Syms) then
          SetLength(Syms, 1024 + SymCount * 2);
        Syms[SymCount].Addr := DWORD(PtrInt(Img.ImageBase + Img.Sections[Sec - 1].VirtualAddress + Value) + Delta);
        Syms[SymCount].NameIdx := SymNames.Add(Name);
        Inc(SymCount);
      end;
    end;
    Inc(I, 1 + Aux);
  end;
end;

{ ---- sorting (rows of one sequence come in order; a merge sort keeps equal addresses in input order) }

procedure SortLines;
var
  Tmp: array of TLineRow;
  W, I, L, M, R, A, B2: Integer;
begin
  SetLength(Rows, RowCount);
  SetLength(Tmp, RowCount);
  W := 1;
  while W < RowCount do
  begin
    L := 0;
    while L < RowCount do
    begin
      M := L + W;
      if M > RowCount then M := RowCount;
      R := L + 2 * W;
      if R > RowCount then R := RowCount;
      A := L;
      B2 := M;
      I := L;
      while I < R do
      begin
        if (A < M) and ((B2 >= R) or (Rows[A].Addr <= Rows[B2].Addr)) then
        begin
          Tmp[I] := Rows[A];
          Inc(A);
        end
        else
        begin
          Tmp[I] := Rows[B2];
          Inc(B2);
        end;
        Inc(I);
      end;
      L := R;
    end;
    Rows := Copy(Tmp, 0, RowCount);
    W := W * 2;
  end;
end;

procedure SortFrames;
  procedure QSort(L, R: Integer);
  var
    I, J: Integer;
    P: DWORD;
    T: TRange;
  begin
    repeat
      I := L;
      J := R;
      P := Frames[(L + R) shr 1].Start;
      repeat
        while Frames[I].Start < P do Inc(I);
        while Frames[J].Start > P do Dec(J);
        if I <= J then
        begin
          T := Frames[I]; Frames[I] := Frames[J]; Frames[J] := T;
          Inc(I); Dec(J);
        end;
      until I > J;
      if L < J then QSort(L, J);
      L := I;
    until I >= R;
  end;
begin
  SetLength(Frames, FrameCount);
  if FrameCount > 1 then
    QSort(0, FrameCount - 1);
end;

procedure SortSyms;
  procedure QSort(L, R: Integer);
  var
    I, J: Integer;
    P: DWORD;
    T: TSymRow;
  begin
    repeat
      I := L;
      J := R;
      P := Syms[(L + R) shr 1].Addr;
      repeat
        while Syms[I].Addr < P do Inc(I);
        while Syms[J].Addr > P do Dec(J);
        if I <= J then
        begin
          T := Syms[I]; Syms[I] := Syms[J]; Syms[J] := T;
          Inc(I); Dec(J);
        end;
      until I > J;
      if L < J then QSort(L, J);
      L := I;
    until I >= R;
  end;
begin
  SetLength(Syms, SymCount);
  if SymCount > 1 then
    QSort(0, SymCount - 1);
end;

{ ---- public }

function ModulePath: string;
var
  Buf: array[0..MAX_PATH] of Char;
begin
  SetString(Result, Buf, GetModuleFileName(0, Buf, MAX_PATH));
end;

{ .gnu_debuglink of a release exe: the name of its .dbg file and the CRC-32 of that file }
procedure ReadDebugLink(const Img: TImage);
var
  B: TBytes;
  N: Integer;
begin
  if not ReadSection(Img, '.gnu_debuglink', B) then Exit;
  N := 0;
  while (N < Length(B)) and (B[N] <> 0) do Inc(N);
  SetString(LinkName, PAnsiChar(@B[0]), N);
  N := (N + 4) and not 3;
  if N + 4 <= Length(B) then
    LinkCRC := U32(B, N);
end;

{ ImagePath: the exe (or a .dbg, which has the same headers); Base: where the image lies in memory (its own
  ImageBase when it is read offline) }
function LoadFrom(const ImagePath: string; Base: PtrUInt; Offline: Boolean): Boolean;
var
  Img, Dbg: TImage;
  B: TBytes;
  Delta: PtrInt;
  DbgPath: string;
  HaveLines: Boolean;
  I: Integer;
begin
  Result := False;
  { a new load replaces what an earlier one read }
  RowCount := 0;
  SetLength(Rows, 0);
  SymCount := 0;
  SetLength(Syms, 0);
  FrameCount := 0;
  SetLength(Frames, 0);
  Files.Clear;
  FileLookup.Clear;
  SymNames.Clear;
  LinkName := '';
  LinkCRC := 0;
  try
    if not OpenImage(ImagePath, Img) then Exit(False);
    if Offline then
      Base := Img.ImageBase;
    Delta := PtrInt(Base) - PtrInt(Img.ImageBase);
    ImageLow := Base;
    ImageHigh := Base;
    for I := 0 to High(Img.Sections) do
      with Img.Sections[I] do
        if Base + VirtualAddress + RawSize > ImageHigh then
          ImageHigh := Base + VirtualAddress + RawSize;
    SourceFile := ExtractFileName(ImagePath);
    ReadDebugLink(Img);
    HaveLines := ReadSection(Img, '.debug_line', B);
    if HaveLines then
      ReadLinePrograms(B, 0, Length(B), Delta);
    if ReadSection(Img, '.debug_frame', B) then
      ReadFrames(B, 0, Length(B), Delta);
    ReadSymbols(Img, Delta);
    if (not HaveLines or (SymCount = 0)) and not Offline then
    begin
      { release build: the debug information is in the file named by .gnu_debuglink (-Xg). Players do not get
        that file; on a developer's computer it lies next to the exe. }
      if LinkName <> '' then
        DbgPath := ExtractFilePath(ImagePath) + LinkName
      else
        DbgPath := ChangeFileExt(ImagePath, '.dbg');
      if OpenImage(DbgPath, Dbg) then
      begin
        SourceFile := ExtractFileName(DbgPath);
        if not HaveLines and ReadSection(Dbg, '.debug_line', B) then
          ReadLinePrograms(B, 0, Length(B), Delta);
        if (FrameCount = 0) and ReadSection(Dbg, '.debug_frame', B) then
          ReadFrames(B, 0, Length(B), Delta);
        if SymCount = 0 then
          ReadSymbols(Dbg, Delta);
      end;
    end;
    SetLength(B, 0);
    SortLines;
    SortSyms;
    SortFrames;
  except
    { a damaged file: the reports go on with addresses only }
    RowCount := 0;
    SymCount := 0;
    FrameCount := 0;
  end;
  Result := (RowCount > 0) or (SymCount > 0);
end;

function SymbolsLoad: Boolean;
begin
  EnterCriticalSection(Lock);
  try
    if not LoadTried then
    begin
      LoadTried := True;
      Loaded := LoadFrom(ModulePath, PtrUInt(GetModuleHandle(nil)), False);
    end;
    Result := Loaded;
  finally
    LeaveCriticalSection(Lock);
  end;
end;

function SymbolsLoadFile(const FileName: string): Boolean;
begin
  EnterCriticalSection(Lock);
  try
    LoadTried := True;
    Loaded := LoadFrom(FileName, 0, True);
    Result := Loaded;
  finally
    LeaveCriticalSection(Lock);
  end;
end;

function SymbolsImageBase: PtrUInt;
begin
  Result := ImageLow;
end;

function SymbolsBuildId: string;
begin
  SymbolsLoad;
  if LinkName = '' then
    Result := ''
  else
    Result := LinkName + ' crc32 ' + IntToHex(LinkCRC, 8);
end;

function SymbolsDemangle(const Name: string): string;
var
  P: Integer;
  Left, Right: string;
begin
  { UNIT_$$_ROUTINE$ARGS, UNIT$_$CLASS_$__$$_METHOD$ARGS; nested routines add further "_$$_" parts }
  P := Pos('_$$_', Name);
  if P = 0 then Exit(Name);
  Left := Copy(Name, 1, P - 1);
  Right := Copy(Name, P + 4, MaxInt);
  while Pos('_$$_', Right) > 0 do
  begin
    P := Pos('_$$_', Right);
    Left := Left + '.' + Copy(Right, 1, Pos('$', Right + '$') - 1);
    Right := Copy(Right, P + 4, MaxInt);
  end;
  if Copy(Left, Length(Left) - 2, 3) = '_$_' then
    Delete(Left, Length(Left) - 2, 3);
  Left := StringReplace(Left, '$_$', '.', [rfReplaceAll]);
  P := Pos('$', Right);
  if P > 0 then
    Right := Copy(Right, 1, P - 1);
  Result := Left + '.' + Right;
end;

function SymbolsLookup(P: Pointer; out Info: TSymbolInfo): Boolean;
var
  A, RoutineStart: DWORD;
  L, R, M: Integer;
begin
  Info.Source := '';
  Info.Line := 0;
  Info.Routine := '';
  Result := False;
  if not SymbolsLoad then Exit;
  if (PtrUInt(P) < ImageLow) or (PtrUInt(P) >= ImageHigh) then Exit;
  A := DWORD(PtrUInt(P));
  EnterCriticalSection(Lock);
  try
    { the last line row at or below A }
    L := 0;
    R := RowCount - 1;
    M := -1;
    while L <= R do
      if Rows[(L + R) shr 1].Addr <= A then
      begin
        M := (L + R) shr 1;
        L := M + 1;
      end
      else
        R := (L + R) shr 1 - 1;
    if (M >= 0) and (Rows[M].FileIdx >= 0) then
    begin
      Info.Source := Files[Rows[M].FileIdx];
      Info.Line := Rows[M].Line;
    end;
    L := 0;
    R := SymCount - 1;
    M := -1;
    while L <= R do
      if Syms[(L + R) shr 1].Addr <= A then
      begin
        M := (L + R) shr 1;
        L := M + 1;
      end
      else
        R := (L + R) shr 1 - 1;
    { the routine that holds A, when it has debug information }
    RoutineStart := 0;
    L := 0;
    R := FrameCount - 1;
    while L <= R do
      if Frames[(L + R) shr 1].Start <= A then
      begin
        if A < Frames[(L + R) shr 1].Stop then
          RoutineStart := Frames[(L + R) shr 1].Start;
        L := (L + R) shr 1 + 1;
      end
      else
        R := (L + R) shr 1 - 1;
    { a routine of an implementation section has no symbol: the nearest one below would name another routine }
    if (M >= 0) and (RoutineStart <> 0) and (Syms[M].Addr >= RoutineStart) then
      Info.Routine := SymbolsDemangle(SymNames[Syms[M].NameIdx])
    else if (M >= 0) and (RoutineStart = 0) then
      { code without debug information (RTL, LCL): the nearest symbol below, which a static routine of that
        code would wrongly take }
      Info.Routine := SymbolsDemangle(SymNames[Syms[M].NameIdx]) + ' (nearest symbol)'
    else if RoutineStart <> 0 then
      Info.Routine := '(local routine)';
  finally
    LeaveCriticalSection(Lock);
  end;
  Result := (Info.Source <> '') or (Info.Routine <> '');
end;

function SymbolsSummary: string;
begin
  if not SymbolsLoad then
  begin
    if LinkName <> '' then
      Exit('not on this computer (players do not get them); the developers resolve the offsets below with ' +
        SymbolsBuildId);
    Exit('no debug information');
  end;
  Result := Format('%s, %d line rows, %d symbols, %d routine ranges', [SourceFile, RowCount, SymCount, FrameCount]);
end;

initialization
  InitCriticalSection(Lock);
  Files := TStringList.Create;
  FileLookup := TStringList.Create;
  FileLookup.Sorted := True;
  FileLookup.CaseSensitive := False;
  SymNames := TStringList.Create;

finalization
  Files.Free;
  FileLookup.Free;
  SymNames.Free;
  DoneCriticalSection(Lock);

end.
