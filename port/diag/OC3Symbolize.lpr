program OC3Symbolize;
{ Developer tool: adds source files, lines and routine names to an error report of a release build.

  Players get OpenCossacks3.exe without its debug information (OpenCossacks3.dbg, written by the release build with -Xg);
  their reports give every frame as module+offset ("OpenCossacks3.exe+$4034EA") and name the .dbg of their build by
  its CRC-32 ("Build id: OpenCossacks3.dbg crc32 29065A48"). build.py keeps each release .dbg in the symbols folder
  as OpenCossacks3-<crc>.dbg. Any exe name works (a copy of the game under another name).

  Usage: OC3Symbolize <report.txt> <symbols folder | .dbg file> [--force]
  The report may also be text copied from the error window ("Symbols: OpenCossacks3.dbg crc32 ..."). The resolved
  report is written to standard output. --force uses a .dbg whose CRC does not match the report. }

{$mode delphi}

uses
  SysUtils, Classes, crc, OC3DiagSymbols;

function FileCRC32(const FileName: string): DWORD;
var
  F: TFileStream;
  Buf: array of Byte;
  N: Integer;
  C: Cardinal;
begin
  C := crc32(0, nil, 0);
  SetLength(Buf, 1 shl 20);
  F := TFileStream.Create(FileName, fmOpenRead or fmShareDenyNone);
  try
    repeat
      N := F.Read(Buf[0], Length(Buf));
      if N > 0 then
        C := crc32(C, @Buf[0], N);
    until N <= 0;
  finally
    F.Free;
  end;
  Result := C;
end;

{ 'OpenCossacks3.dbg crc32 29065A48' from a 'Build id:' or 'Symbols:' line }
function ReportBuildId(Report: TStrings; out Name: string; out CRC: DWORD): Boolean;
var
  I, P, Pass: Integer;
  S: string;
begin
  Result := False;
  { the report has "Build id: <name> crc32 <hex>"; text copied from the window has "Symbols: <name> crc32 <hex>" }
  for Pass := 0 to 1 do
    for I := 0 to Report.Count - 1 do
    begin
      S := Trim(Report[I]);
      P := Pos(' crc32 ', S);
      if (P > 0) and (((Pass = 0) and (Pos('Build id:', S) = 1)) or ((Pass = 1) and (Pos('Symbols:', S) = 1))) then
      begin
        Name := Trim(Copy(S, Pos(':', S) + 1, P - Pos(':', S) - 1));
        if Pos(' ', Name) > 0 then
          Continue;
        CRC := StrToDWordDef('$' + Copy(Trim(Copy(S, P + 7, MaxInt)), 1, 8), 0);
        Exit(True);
      end;
    end;
end;

function HexAfter(const S: string; P: Integer; out V: PtrUInt): Boolean;
var
  E: Integer;
begin
  E := P;
  while (E <= Length(S)) and (S[E] in ['0'..'9', 'A'..'F', 'a'..'f']) do
    Inc(E);
  Result := E > P;
  if Result then
    V := StrToQWord('$' + Copy(S, P, E - P));
end;

var
  Report: TStringList;
  ReportFile, Symbols, DbgFile, Name, S, Tail: string;
  Force: Boolean;
  CRC, Actual: DWORD;
  HaveId: Boolean;
  I, P: Integer;
  Rva: PtrUInt;
  Info: TSymbolInfo;
  IsReturn: Boolean;
begin
  if ParamCount < 2 then
  begin
    WriteLn('usage: OC3Symbolize <report.txt> <symbols folder | .dbg file> [--force]');
    Halt(2);
  end;
  ReportFile := ParamStr(1);
  Symbols := ParamStr(2);
  Force := (ParamCount >= 3) and (ParamStr(3) = '--force');
  Report := TStringList.Create;
  Report.LoadFromFile(ReportFile);
  HaveId := ReportBuildId(Report, Name, CRC);
  if DirectoryExists(Symbols) then
  begin
    if not HaveId then
    begin
      WriteLn(StdErr, 'the report names no build id ("Build id: ... crc32 ..."); give the .dbg file instead');
      Halt(1);
    end;
    DbgFile := IncludeTrailingPathDelimiter(Symbols) + ChangeFileExt(Name, '') + '-' + IntToHex(CRC, 8) + '.dbg';
    if not FileExists(DbgFile) then
      DbgFile := IncludeTrailingPathDelimiter(Symbols) + Name;
  end
  else
    DbgFile := Symbols;
  if not FileExists(DbgFile) then
  begin
    WriteLn(StdErr, 'no symbols for this build: ', DbgFile);
    Halt(1);
  end;
  if HaveId then
  begin
    Actual := FileCRC32(DbgFile);
    if Actual <> CRC then
    begin
      WriteLn(StdErr, Format('%s has crc32 %.8X, the report wants %.8X: another build', [DbgFile, Actual, CRC]));
      if not Force then
        Halt(1);
    end;
  end;
  if not SymbolsLoadFile(DbgFile) then
  begin
    WriteLn(StdErr, 'no debug information in ', DbgFile);
    Halt(1);
  end;
  WriteLn('[resolved with ', ExtractFileName(DbgFile), ': ', SymbolsSummary, ']');
  for I := 0 to Report.Count - 1 do
  begin
    S := Report[I];
    P := Pos('.exe+$', LowerCase(S));                     { <any name>.exe+$offset }
    if (P > 0) and HexAfter(S, P + Length('.exe+$'), Rva) then
    begin
      { frames after the first are return addresses: the call is the instruction before }
      IsReturn := (Pos('#', TrimLeft(S)) = 1) and (Pos('#0 ', TrimLeft(S)) <> 1);
      if SymbolsLookup(Pointer(SymbolsImageBase + Rva - Ord(IsReturn)), Info) then
      begin
        Tail := '';
        if Info.Source <> '' then
          Tail := Info.Source + ':' + IntToStr(Info.Line);
        if Info.Routine <> '' then
          Tail := Tail + '  ' + Info.Routine;
        if Pos(Trim(Tail), S) = 0 then
          S := S + '  -> ' + Trim(Tail);
      end;
    end;
    WriteLn(S);
  end;
  Report.Free;
end.
