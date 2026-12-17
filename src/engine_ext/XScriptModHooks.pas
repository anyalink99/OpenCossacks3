unit XScriptModHooks;

{===============================================================================
  Cossacks 3 Engine Extension: Additive Script Hook Loader (oc3_mods/*.oc3hook)
  File: src/engine_ext/XScriptModHooks.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi, -O3)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32) -> lightweight no-op stub

  Overview:
    Pure in-memory (zero disk cache) additive script patcher invoked right
    before DWS state compilation in XStateMachine.pas. Scans:
      - <ExeDir>\win64\oc3_mods\
      - <ExeDir>\oc3_mods\
      - <Cwd>\win64\oc3_mods\
      - <Cwd>\oc3_mods\
    Loads enabled mod directories (via optional mod.ini) sorted by
    (priority ascending, folder name ascending) and parses declarative
    *.oc3hook blocks supporting modes:
      - before_line
      - after_line
      - replace_line
      - replace_substring
      - append_before_last_end
      - prepend
      - append

    Unmatched anchors are skipped cleanly without corrupting the target script.
    Calling ScriptModHooksInvalidate clears the in-memory hook table so live
    mod reloads pick up any added, removed, or toggled script hook mods.
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$INLINE ON}
  {$IFDEF CPUX86_64}
    {$DEFINE SCRIPT_MOD_HOOKS_WIN64}
  {$ENDIF}
{$ENDIF}
{$H+}
{$R-}
{$Q-}

interface

uses
  SysUtils;

function ApplyScriptModHooks(const SourceFile, StateName: AnsiString;
  var Code: AnsiString): Boolean;
procedure ScriptModHooksInvalidate;
function ScriptModHooksCount: Integer;
function ScriptModHooksModCount: Integer;
function RunScriptModHooksSelfTest: Boolean;

implementation

{$IFDEF SCRIPT_MOD_HOOKS_WIN64}

uses
  Windows, Classes
  {$IFNDEF UTILITY}, debug, XPortSettings{$ENDIF};

type
  TScriptHookMode = (
    shmBeforeLine,
    shmAfterLine,
    shmReplaceLine,
    shmReplaceSubstring,
    shmAppendBeforeLastEnd,
    shmPrepend,
    shmAppend
  );

  TScriptHookBlock = record
    ModId: AnsiString;
    HookFile: AnsiString;
    BlockIndex: Integer;
    TargetState: AnsiString;     { lowercase exact match; '' or '*' = any }
    TargetFile: AnsiString;      { lowercase slash-normalized suffix; '' = any }
    MatchContains: AnsiString;
    MatchContains2: AnsiString;
    ReplaceFrom: AnsiString;
    Mode: TScriptHookMode;
    ReplaceAll: Boolean;
    CodePayload: AnsiString;
  end;

  TScriptModFolder = record
    FolderName: AnsiString;
    FolderKey: AnsiString;
    FullPath: AnsiString;
    ModId: AnsiString;
    ModName: AnsiString;
    SettingKey: AnsiString;
    Priority: Integer;
  end;

var
  gHooksLock: TRTLCriticalSection;
  gHooksLockInit: Boolean = False;
  gHooksLoaded: Boolean = False;
  gHooks: array of TScriptHookBlock;
  gModCount: Integer = 0;

function NormalizeSlashLower(const S: AnsiString): AnsiString;
var
  I: Integer;
begin
  Result := LowerCase(Trim(S));
  for I := 1 to Length(Result) do
    if Result[I] = '\' then
      Result[I] := '/';
end;

function ParseBoolFlag(const Raw: AnsiString; DefaultVal: Boolean): Boolean;
var
  S: AnsiString;
begin
  S := LowerCase(Trim(Raw));
  if (S = '1') or (S = 'true') or (S = 'yes') or (S = 'on') then
    Result := True
  else if (S = '0') or (S = 'false') or (S = 'no') or (S = 'off') then
    Result := False
  else
    Result := DefaultVal;
end;

function ParseHookMode(const Raw: AnsiString; out Mode: TScriptHookMode): Boolean;
var
  S: AnsiString;
begin
  S := LowerCase(Trim(Raw));
  Result := True;
  if (S = '') or (S = 'before_line') or (S = 'before') then
    Mode := shmBeforeLine
  else if (S = 'after_line') or (S = 'after') then
    Mode := shmAfterLine
  else if (S = 'replace_line') or (S = 'replace') then
    Mode := shmReplaceLine
  else if (S = 'replace_substring') or (S = 'replace_substr') then
    Mode := shmReplaceSubstring
  else if (S = 'append_before_last_end') or (S = 'before_last_end') then
    Mode := shmAppendBeforeLastEnd
  else if S = 'prepend' then
    Mode := shmPrepend
  else if S = 'append' then
    Mode := shmAppend
  else
  begin
    Mode := shmBeforeLine;
    Result := False;
  end;
end;

function StripUtf8Bom(const S: AnsiString): AnsiString;
begin
  if (Length(S) >= 3) and
     (Byte(S[1]) = $EF) and (Byte(S[2]) = $BB) and (Byte(S[3]) = $BF) then
    Result := Copy(S, 4, Length(S) - 3)
  else
    Result := S;
end;

function JoinLinesCRLF(Lines: TStringList): AnsiString;
var
  I, TotalLen, PosOut, LenLine: Integer;
  S: AnsiString;
begin
  if (Lines = nil) or (Lines.Count = 0) then
  begin
    Result := '';
    Exit;
  end;

  TotalLen := 0;
  for I := 0 to Lines.Count - 1 do
    Inc(TotalLen, Length(Lines[I]));
  if Lines.Count > 1 then
    Inc(TotalLen, (Lines.Count - 1) * 2);

  SetLength(Result, TotalLen);
  PosOut := 1;
  for I := 0 to Lines.Count - 1 do
  begin
    if I > 0 then
    begin
      Result[PosOut] := #13;
      Result[PosOut + 1] := #10;
      Inc(PosOut, 2);
    end;
    S := Lines[I];
    LenLine := Length(S);
    if LenLine > 0 then
    begin
      Move(S[1], Result[PosOut], LenLine);
      Inc(PosOut, LenLine);
    end;
  end;
end;

procedure SplitIntoLines(const Text: AnsiString; Dest: TStringList);
var
  I, StartPos, LenText: Integer;
begin
  Dest.Clear;
  LenText := Length(Text);
  if LenText = 0 then
    Exit;

  StartPos := 1;
  I := 1;
  while I <= LenText do
  begin
    if (Text[I] = #13) or (Text[I] = #10) then
    begin
      Dest.Add(Copy(Text, StartPos, I - StartPos));
      if (Text[I] = #13) and (I < LenText) and (Text[I + 1] = #10) then
        Inc(I);
      Inc(I);
      StartPos := I;
    end
    else
      Inc(I);
  end;
  if StartPos <= LenText + 1 then
  begin
    if StartPos <= LenText then
      Dest.Add(Copy(Text, StartPos, LenText - StartPos + 1))
    else if (LenText > 0) and ((Text[LenText] = #13) or (Text[LenText] = #10)) then
      Dest.Add('');
  end;
end;

function ReplaceSubstringCI(const Line, FindStr, ReplStr: AnsiString;
  ReplaceAll: Boolean; out Changed: Boolean): AnsiString;
var
  LowerLine, LowerFind: AnsiString;
  PosFound, FindLen, StartIdx: Integer;
  OutStr: AnsiString;
begin
  Changed := False;
  FindLen := Length(FindStr);
  if FindLen = 0 then
  begin
    Result := Line;
    Exit;
  end;

  LowerLine := LowerCase(Line);
  LowerFind := LowerCase(FindStr);
  OutStr := '';
  StartIdx := 1;

  while StartIdx <= Length(Line) do
  begin
    PosFound := Pos(LowerFind, Copy(LowerLine, StartIdx, Length(LowerLine) - StartIdx + 1));
    if PosFound <= 0 then
    begin
      OutStr := OutStr + Copy(Line, StartIdx, Length(Line) - StartIdx + 1);
      Break;
    end;
    OutStr := OutStr + Copy(Line, StartIdx, PosFound - 1) + ReplStr;
    Changed := True;
    StartIdx := StartIdx + PosFound - 1 + FindLen;
    if not ReplaceAll then
    begin
      OutStr := OutStr + Copy(Line, StartIdx, Length(Line) - StartIdx + 1);
      Break;
    end;
  end;

  Result := OutStr;
end;

procedure ParseModIni(const IniPath: AnsiString; var ModInfo: TScriptModFolder;
  out IsEnabled: Boolean);
var
  Lines: TStringList;
  I, EqPos: Integer;
  Line, Key, Val: AnsiString;
begin
  IsEnabled := True;
  if not FileExists(IniPath) then
    Exit;

  Lines := TStringList.Create;
  try
    try
      Lines.LoadFromFile(IniPath);
    except
      Exit;
    end;
    for I := 0 to Lines.Count - 1 do
    begin
      Line := Lines[I];
      if I = 0 then
        Line := StripUtf8Bom(Line);
      Line := Trim(Line);
      if (Line = '') or (Line[1] = ';') or (Line[1] = '#') or (Line[1] = '[') then
        Continue;
      EqPos := Pos('=', Line);
      if EqPos <= 1 then
        Continue;
      Key := LowerCase(Trim(Copy(Line, 1, EqPos - 1)));
      Val := Trim(Copy(Line, EqPos + 1, Length(Line) - EqPos));
      if Key = 'id' then
      begin
        if Val <> '' then
          ModInfo.ModId := Val;
      end
      else if Key = 'name' then
      begin
        if Val <> '' then
          ModInfo.ModName := Val;
      end
      else if Key = 'priority' then
        ModInfo.Priority := StrToIntDef(Val, ModInfo.Priority)
      else if Key = 'setting_key' then
        ModInfo.SettingKey := Val
      else if Key = 'enabled' then
        IsEnabled := ParseBoolFlag(Val, True);
    end;
  finally
    Lines.Free;
  end;
end;

procedure ResetHookBlock(var B: TScriptHookBlock; const ModId, HookFile: AnsiString;
  BlockIdx: Integer);
begin
  B.ModId := ModId;
  B.HookFile := HookFile;
  B.BlockIndex := BlockIdx;
  B.TargetState := '';
  B.TargetFile := '';
  B.MatchContains := '';
  B.MatchContains2 := '';
  B.ReplaceFrom := '';
  B.Mode := shmBeforeLine;
  B.ReplaceAll := False;
  B.CodePayload := '';
end;

procedure AppendHookBlock(const B: TScriptHookBlock);
var
  N: Integer;
begin
  if (B.TargetState = '') and (B.TargetFile = '') then
    Exit;
  N := Length(gHooks);
  SetLength(gHooks, N + 1);
  gHooks[N] := B;
end;

procedure ParseHookFile(const ModId, FilePath: AnsiString);
var
  Lines, PayloadLines: TStringList;
  I, EqPos, BlockIdx: Integer;
  RawLine, Trimmed, LowerTrimmed, Key, Val: AnsiString;
  State: Integer; { 0 = idle, 1 = header, 2 = code }
  Cur: TScriptHookBlock;
  ModeOk: Boolean;
begin
  if not FileExists(FilePath) then
    Exit;

  Lines := TStringList.Create;
  PayloadLines := TStringList.Create;
  try
    try
      Lines.LoadFromFile(FilePath);
    except
      Exit;
    end;

    State := 0;
    BlockIdx := 0;
    ResetHookBlock(Cur, ModId, ExtractFileName(FilePath), 0);

    for I := 0 to Lines.Count - 1 do
    begin
      RawLine := Lines[I];
      if I = 0 then
        RawLine := StripUtf8Bom(RawLine);
      Trimmed := Trim(RawLine);
      LowerTrimmed := LowerCase(Trimmed);

      if State = 2 then
      begin
        if LowerTrimmed = '---end---' then
        begin
          Cur.CodePayload := JoinLinesCRLF(PayloadLines);
          AppendHookBlock(Cur);
          PayloadLines.Clear;
          State := 0;
        end
        else
          PayloadLines.Add(RawLine);
        Continue;
      end;

      if (Trimmed = '') or (Trimmed[1] = '#') or (Trimmed[1] = ';') then
        Continue;

      if LowerTrimmed = '[hook]' then
      begin
        Inc(BlockIdx);
        ResetHookBlock(Cur, ModId, ExtractFileName(FilePath), BlockIdx);
        PayloadLines.Clear;
        State := 1;
        Continue;
      end;

      if State = 1 then
      begin
        if LowerTrimmed = '---code---' then
        begin
          PayloadLines.Clear;
          State := 2;
          Continue;
        end;

        EqPos := Pos('=', Trimmed);
        if EqPos > 1 then
        begin
          Key := LowerCase(Trim(Copy(Trimmed, 1, EqPos - 1)));
          Val := Trim(Copy(Trimmed, EqPos + 1, Length(Trimmed) - EqPos));
          if Key = 'target_state' then
            Cur.TargetState := LowerCase(Val)
          else if Key = 'target_file' then
            Cur.TargetFile := NormalizeSlashLower(Val)
          else if Key = 'match_contains' then
            Cur.MatchContains := Val
          else if Key = 'match_contains_2' then
            Cur.MatchContains2 := Val
          else if Key = 'replace_from' then
            Cur.ReplaceFrom := Val
          else if Key = 'mode' then
          begin
            ModeOk := ParseHookMode(Val, Cur.Mode);
            if not ModeOk then
              {$IFNDEF UTILITY}
              eLog('XScriptModHooks: unknown mode "%s" in %s block #%d',
                [Val, ExtractFileName(FilePath), BlockIdx]);
              {$ELSE}
              ;
              {$ENDIF}
          end
          else if Key = 'replace_all' then
            Cur.ReplaceAll := ParseBoolFlag(Val, False);
        end;
      end;
    end;

    { Support missing trailing ---end--- at EOF cleanly }
    if State = 2 then
    begin
      Cur.CodePayload := JoinLinesCRLF(PayloadLines);
      AppendHookBlock(Cur);
    end;
  finally
    PayloadLines.Free;
    Lines.Free;
  end;
end;

procedure SortModFolders(var Mods: array of TScriptModFolder; Count: Integer);
var
  I, J: Integer;
  Tmp: TScriptModFolder;
begin
  for I := 0 to Count - 2 do
    for J := I + 1 to Count - 1 do
    begin
      if (Mods[J].Priority < Mods[I].Priority) or
         ((Mods[J].Priority = Mods[I].Priority) and
          (CompareText(Mods[J].FolderName, Mods[I].FolderName) < 0)) then
      begin
        Tmp := Mods[I];
        Mods[I] := Mods[J];
        Mods[J] := Tmp;
      end;
    end;
end;

procedure LoadAllHooksLocked;
var
  Roots: array[0..5] of AnsiString;
  SeenRoots, SeenMods, HookFiles: TStringList;
  Mods: array of TScriptModFolder;
  ModCount, R, I, F: Integer;
  ExeDir, CwdDir, RootPath, NormRoot, SubDir, SubKey: AnsiString;
  WExeBuf: array[0..MAX_PATH] of WideChar;
  WExeLen: DWORD;
  SR: TSearchRec;
  ModInfo: TScriptModFolder;
  IsEnabled: Boolean;
begin
  SetLength(gHooks, 0);
  gModCount := 0;

  FillChar(WExeBuf, SizeOf(WExeBuf), 0);
  WExeLen := GetModuleFileNameW(0, @WExeBuf[0], MAX_PATH);
  if (WExeLen > 0) and (WExeLen < MAX_PATH) then
    ExeDir := IncludeTrailingPathDelimiter(ExtractFilePath(AnsiString(UnicodeString(PWideChar(@WExeBuf[0])))))
  else
    ExeDir := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)));
  CwdDir := IncludeTrailingPathDelimiter(GetCurrentDir);

  Roots[0] := ExeDir + 'win64\oc3_mods\';
  Roots[1] := ExeDir + 'oc3_mods\';
  Roots[2] := CwdDir + 'win64\oc3_mods\';
  Roots[3] := CwdDir + 'oc3_mods\';
  Roots[4] := 'win64\oc3_mods\';
  Roots[5] := 'oc3_mods\';

  SeenRoots := TStringList.Create;
  SeenMods := TStringList.Create;
  HookFiles := TStringList.Create;
  try
    SeenRoots.CaseSensitive := False;
    SeenMods.CaseSensitive := False;
    HookFiles.CaseSensitive := False;
    ModCount := 0;

    for R := 0 to High(Roots) do
    begin
      RootPath := Roots[R];
      if not DirectoryExists(RootPath) then
        Continue;
      NormRoot := LowerCase(IncludeTrailingPathDelimiter(ExpandFileName(RootPath)));
      if SeenRoots.IndexOf(NormRoot) >= 0 then
        Continue;
      SeenRoots.Add(NormRoot);

      if SysUtils.FindFirst(RootPath + '*', faDirectory, SR) = 0 then
      try
        repeat
          if ((SR.Attr and faDirectory) <> 0) and
             (SR.Name <> '.') and (SR.Name <> '..') then
          begin
            SubKey := LowerCase(SR.Name);
            if SeenMods.IndexOf(SubKey) >= 0 then
              Continue;

            SubDir := IncludeTrailingPathDelimiter(RootPath + SR.Name);
            ModInfo.FolderName := SR.Name;
            ModInfo.FolderKey := SubKey;
            ModInfo.FullPath := SubDir;
            ModInfo.ModId := SR.Name;
            ModInfo.ModName := SR.Name;
            ModInfo.SettingKey := '';
            ModInfo.Priority := 1000;

            ParseModIni(SubDir + 'mod.ini', ModInfo, IsEnabled);
            if not IsEnabled then
              Continue;
            {$IFNDEF UTILITY}
            if (ModInfo.SettingKey <> '') and
               (not XPortSettings.PortSettingGetBoolByKey(ModInfo.SettingKey, True)) then
            begin
              SeenMods.Add(SubKey);
              eLog('XScriptModHooks: skipping mod "%s" (setting_key "%s" is disabled)',
                [ModInfo.ModId, ModInfo.SettingKey]);
              Continue;
            end;
            {$ENDIF}

            SeenMods.Add(SubKey);
            SetLength(Mods, ModCount + 1);
            Mods[ModCount] := ModInfo;
            Inc(ModCount);
          end;
        until SysUtils.FindNext(SR) <> 0;
      finally
        SysUtils.FindClose(SR);
      end;
    end;

    if ModCount > 1 then
      SortModFolders(Mods, ModCount);

    gModCount := ModCount;

    for I := 0 to ModCount - 1 do
    begin
      HookFiles.Clear;
      if SysUtils.FindFirst(Mods[I].FullPath + '*.oc3hook', faAnyFile, SR) = 0 then
      try
        repeat
          if (SR.Attr and faDirectory) = 0 then
            HookFiles.Add(SR.Name);
        until SysUtils.FindNext(SR) <> 0;
      finally
        SysUtils.FindClose(SR);
      end;

      HookFiles.Sort;
      for F := 0 to HookFiles.Count - 1 do
        ParseHookFile(Mods[I].ModId, Mods[I].FullPath + HookFiles[F]);
    end;
  finally
    HookFiles.Free;
    SeenMods.Free;
    SeenRoots.Free;
  end;

  gHooksLoaded := True;
  {$IFNDEF UTILITY}
  if Length(gHooks) > 0 then
    eLog('XScriptModHooks: loaded %d hook block(s) from %d oc3_mods package(s)',
      [Length(gHooks), gModCount])
  else
    eLog('XScriptModHooks: 0 hook blocks loaded (ExeDir="%s", CwdDir="%s")',
      [ExeDir, CwdDir]);
  {$ENDIF}
end;

function HookTargetsState(const H: TScriptHookBlock;
  const LowerState, NormSourceFile: AnsiString): Boolean;
var
  LenFile, LenTarget: Integer;
begin
  Result := False;
  if (H.TargetState <> '') and (H.TargetState <> '*') then
  begin
    if H.TargetState <> LowerState then
      Exit;
  end;

  if H.TargetFile <> '' then
  begin
    if NormSourceFile = '' then
    begin
      { If caller did not provide SourceFile, allow target_state match alone }
      if (H.TargetState = '') or (H.TargetState = '*') then
        Exit;
    end
    else
    begin
      LenFile := Length(NormSourceFile);
      LenTarget := Length(H.TargetFile);
      if LenFile < LenTarget then
        Exit;
      if Copy(NormSourceFile, LenFile - LenTarget + 1, LenTarget) <> H.TargetFile then
      begin
        if Pos(H.TargetFile, NormSourceFile) <= 0 then
          Exit;
      end;
    end;
  end;

  Result := True;
end;

function LineMatchesHook(const Line, LowerMatch1, LowerMatch2: AnsiString;
  AllowCommentLine: Boolean): Boolean;
var
  Trimmed, LowerLine: AnsiString;
begin
  Result := False;
  if LowerMatch1 = '' then
    Exit;
  Trimmed := TrimLeft(Line);
  if (not AllowCommentLine) and (Length(Trimmed) >= 2) and
     (Trimmed[1] = '/') and (Trimmed[2] = '/') then
    Exit;
  LowerLine := LowerCase(Line);
  if Pos(LowerMatch1, LowerLine) <= 0 then
    Exit;
  if (LowerMatch2 <> '') and (Pos(LowerMatch2, LowerLine) <= 0) then
    Exit;
  Result := True;
end;

function ApplySingleHookToLines(const H: TScriptHookBlock;
  Lines: TStringList): Boolean;
var
  PayloadLines: TStringList;
  LowerMatch1, LowerMatch2, FindStr, NewLine, TrimmedLower: AnsiString;
  AllowCommentLine, SubChanged: Boolean;
  Idx, K, InsertAt: Integer;
begin
  Result := False;
  PayloadLines := TStringList.Create;
  try
    SplitIntoLines(H.CodePayload, PayloadLines);

    case H.Mode of
      shmPrepend:
        begin
          for K := PayloadLines.Count - 1 downto 0 do
            Lines.Insert(0, PayloadLines[K]);
          Result := PayloadLines.Count > 0;
        end;

      shmAppend:
        begin
          for K := 0 to PayloadLines.Count - 1 do
            Lines.Add(PayloadLines[K]);
          Result := PayloadLines.Count > 0;
        end;

      shmAppendBeforeLastEnd:
        begin
          LowerMatch1 := LowerCase(H.MatchContains);
          LowerMatch2 := LowerCase(H.MatchContains2);
          AllowCommentLine := (Length(TrimLeft(H.MatchContains)) >= 2) and
            (Copy(TrimLeft(H.MatchContains), 1, 2) = '//');
          InsertAt := -1;
          for Idx := Lines.Count - 1 downto 0 do
          begin
            if LowerMatch1 <> '' then
            begin
              if LineMatchesHook(Lines[Idx], LowerMatch1, LowerMatch2, AllowCommentLine) then
              begin
                InsertAt := Idx;
                Break;
              end;
            end
            else
            begin
              TrimmedLower := LowerCase(Trim(Lines[Idx]));
              if TrimmedLower = 'end;' then
              begin
                InsertAt := Idx;
                Break;
              end;
            end;
          end;
          if InsertAt >= 0 then
          begin
            for K := PayloadLines.Count - 1 downto 0 do
              Lines.Insert(InsertAt, PayloadLines[K]);
            Result := PayloadLines.Count > 0;
          end;
        end;

      shmBeforeLine, shmAfterLine, shmReplaceLine, shmReplaceSubstring:
        begin
          LowerMatch1 := LowerCase(H.MatchContains);
          LowerMatch2 := LowerCase(H.MatchContains2);
          if LowerMatch1 = '' then
            Exit;
          AllowCommentLine := (Length(TrimLeft(H.MatchContains)) >= 2) and
            (Copy(TrimLeft(H.MatchContains), 1, 2) = '//');

          Idx := 0;
          while Idx < Lines.Count do
          begin
            if LineMatchesHook(Lines[Idx], LowerMatch1, LowerMatch2, AllowCommentLine) then
            begin
              case H.Mode of
                shmBeforeLine:
                  begin
                    for K := PayloadLines.Count - 1 downto 0 do
                      Lines.Insert(Idx, PayloadLines[K]);
                    Inc(Idx, PayloadLines.Count + 1);
                    Result := True;
                  end;
                shmAfterLine:
                  begin
                    for K := PayloadLines.Count - 1 downto 0 do
                      Lines.Insert(Idx + 1, PayloadLines[K]);
                    Inc(Idx, PayloadLines.Count + 1);
                    Result := True;
                  end;
                shmReplaceLine:
                  begin
                    Lines.Delete(Idx);
                    for K := PayloadLines.Count - 1 downto 0 do
                      Lines.Insert(Idx, PayloadLines[K]);
                    Inc(Idx, PayloadLines.Count);
                    Result := True;
                  end;
                shmReplaceSubstring:
                  begin
                    if H.ReplaceFrom <> '' then
                      FindStr := H.ReplaceFrom
                    else
                      FindStr := H.MatchContains;
                    NewLine := ReplaceSubstringCI(Lines[Idx], FindStr, H.CodePayload,
                      H.ReplaceAll, SubChanged);
                    if SubChanged then
                    begin
                      Lines[Idx] := NewLine;
                      Result := True;
                    end;
                    Inc(Idx);
                  end;
              end;
              if not H.ReplaceAll then
                Break;
            end
            else
              Inc(Idx);
          end;
        end;
    end;
  finally
    PayloadLines.Free;
  end;
end;

function ApplyScriptModHooks(const SourceFile, StateName: AnsiString;
  var Code: AnsiString): Boolean;
var
  LowerState, NormFile: AnsiString;
  I, MatchedCount, AppliedCount: Integer;
  MatchingHooks: array of TScriptHookBlock;
  Lines: TStringList;
  BlockApplied: Boolean;
begin
  Result := False;
  if Code = '' then
    Exit;

  LowerState := LowerCase(Trim(StateName));
  NormFile := NormalizeSlashLower(SourceFile);

  if gHooksLockInit then
    EnterCriticalSection(gHooksLock);
  try
    if not gHooksLoaded then
      LoadAllHooksLocked;

    MatchedCount := 0;
    for I := 0 to High(gHooks) do
      if HookTargetsState(gHooks[I], LowerState, NormFile) then
      begin
        SetLength(MatchingHooks, MatchedCount + 1);
        MatchingHooks[MatchedCount] := gHooks[I];
        Inc(MatchedCount);
      end;
  finally
    if gHooksLockInit then
      LeaveCriticalSection(gHooksLock);
  end;

  if MatchedCount = 0 then
    Exit;

  Lines := TStringList.Create;
  try
    SplitIntoLines(Code, Lines);
    AppliedCount := 0;

    for I := 0 to MatchedCount - 1 do
    begin
      BlockApplied := ApplySingleHookToLines(MatchingHooks[I], Lines);
      if BlockApplied then
        Inc(AppliedCount)
      else
      begin
        {$IFNDEF UTILITY}
        eLog('XScriptModHooks: anchor miss in %s/%s #%d for state [%s] (match="%s")',
          [MatchingHooks[I].ModId, MatchingHooks[I].HookFile,
           MatchingHooks[I].BlockIndex, StateName, MatchingHooks[I].MatchContains]);
        {$ENDIF}
      end;
    end;

    if AppliedCount > 0 then
    begin
      Code := JoinLinesCRLF(Lines);
      Result := True;
      {$IFNDEF UTILITY}
      eLog('XScriptModHooks: applied %d/%d hook block(s) to state [%s]',
        [AppliedCount, MatchedCount, StateName]);
      {$ENDIF}
    end;
  finally
    Lines.Free;
  end;
end;

procedure ScriptModHooksInvalidate;
begin
  if gHooksLockInit then
    EnterCriticalSection(gHooksLock);
  try
    SetLength(gHooks, 0);
    gModCount := 0;
    gHooksLoaded := False;
  finally
    if gHooksLockInit then
      LeaveCriticalSection(gHooksLock);
  end;
end;

function ScriptModHooksCount: Integer;
begin
  if gHooksLockInit then
    EnterCriticalSection(gHooksLock);
  try
    if not gHooksLoaded then
      LoadAllHooksLocked;
    Result := Length(gHooks);
  finally
    if gHooksLockInit then
      LeaveCriticalSection(gHooksLock);
  end;
end;

function ScriptModHooksModCount: Integer;
begin
  if gHooksLockInit then
    EnterCriticalSection(gHooksLock);
  try
    if not gHooksLoaded then
      LoadAllHooksLocked;
    Result := gModCount;
  finally
    if gHooksLockInit then
      LeaveCriticalSection(gHooksLock);
  end;
end;

function RunScriptModHooksSelfTest: Boolean;
var
  Lines: TStringList;
  H: TScriptHookBlock;
  Joined: AnsiString;
begin
  Result := False;
  Lines := TStringList.Create;
  try
    Lines.Add('ShowButton(''bprofile'', 0, elmCol1, ''btn.medium'', cTextProfile, 60, cTagProfile, True);');
    Lines.Add('//ShowButton(''bsetdefault'', elmHnd, elmCol1, ''btn.medium'', cTextSetDefault, cmargin2*3, cTagDefault, True);');
    Lines.Add('ShowButton(''bsetdefault'', elmHnd, elmCol1, ''btn.medium'', cTextSetDefault, cmargin2*3, cTagDefault, True);');
    Lines.Add('case gInterface.settings of');
    Lines.Add('   gc_settings_keybinding : begin end;');
    Lines.Add('end;');

    { Test 1: replace_substring }
    ResetHookBlock(H, 'test', 't.oc3hook', 1);
    H.Mode := shmReplaceSubstring;
    H.MatchContains := 'ShowButton(''bprofile''';
    H.ReplaceFrom := ', 60, ';
    H.CodePayload := ', 18, ';
    if not ApplySingleHookToLines(H, Lines) then Exit;
    if Pos(', 18, ', Lines[0]) <= 0 then Exit;

    { Test 2: before_line skips commented line and hits real bsetdefault }
    ResetHookBlock(H, 'test', 't.oc3hook', 2);
    H.Mode := shmBeforeLine;
    H.MatchContains := 'ShowButton(''bsetdefault''';
    H.CodePayload := '// inserted_engine_tab';
    if not ApplySingleHookToLines(H, Lines) then Exit;
    if Lines[2] <> '// inserted_engine_tab' then Exit;

    { Test 3: append_before_last_end }
    ResetHookBlock(H, 'test', 't.oc3hook', 3);
    H.Mode := shmAppendBeforeLastEnd;
    H.CodePayload := '   910 : begin end;';
    if not ApplySingleHookToLines(H, Lines) then Exit;
    Joined := JoinLinesCRLF(Lines);
    if Pos('910 : begin end;' + #13#10 + 'end;', Joined) <= 0 then Exit;

    { Test 4: unmatched anchor returns False without corruption }
    ResetHookBlock(H, 'test', 't.oc3hook', 4);
    H.Mode := shmAfterLine;
    H.MatchContains := 'NO_SUCH_ANCHOR_XYZ';
    H.CodePayload := 'SHOULD_NOT_INSERT';
    if ApplySingleHookToLines(H, Lines) then Exit;
    if Pos('SHOULD_NOT_INSERT', JoinLinesCRLF(Lines)) > 0 then Exit;

    Result := True;
  finally
    Lines.Free;
  end;
end;

initialization
  InitializeCriticalSection(gHooksLock);
  gHooksLockInit := True;

finalization
  if gHooksLockInit then
  begin
    DeleteCriticalSection(gHooksLock);
    gHooksLockInit := False;
  end;

{$ELSE}

function ApplyScriptModHooks(const SourceFile, StateName: AnsiString;
  var Code: AnsiString): Boolean;
begin
  Result := False;
end;

procedure ScriptModHooksInvalidate;
begin
end;

function ScriptModHooksCount: Integer;
begin
  Result := 0;
end;

function ScriptModHooksModCount: Integer;
begin
  Result := 0;
end;

function RunScriptModHooksSelfTest: Boolean;
begin
  Result := True;
end;

{$ENDIF}

end.
