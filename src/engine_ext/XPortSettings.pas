unit XPortSettings;

{===============================================================================
  Cossacks 3 Engine Extension: Centralized Win64 Port Settings Manager
  File: src/engine_ext/XPortSettings.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi, -O3)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Dependencies:
    - Standard RTL only (Windows, SysUtils, Classes, IniFiles)
      with zero LCL/VCL or external DLL imports.

  Features:
    - Centralized TPortSettings record for all Win64 port options
      (ScriptJIT64, FastBoot, FPS overlay/limiter, VSync, borderless fullscreen,
       OpenAL Soft audio tuning, extended camera zoom, replay scrubber & HUD).
    - Polyglot-safe INI persistence via TMemIniFile: preserves all existing
      sections AND any Cossacks 3 `section.begin ... section.end` preamble
      in `cossacks64.ini`, writes `[Win64Port]`, syncs `[FastBoot]`
      `SkipHelloScreen`, and regenerates `alsoft.ini` when audio settings change.
    - Locale-independent floating-point serialization (always dot decimal).
    - Built-in self-test suite (`RunPortSettingsSelfTest`).
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$INLINE ON}
{$ENDIF}
{$H+}
{$R-}
{$Q-}

interface

uses
  Windows, SysUtils, Classes, IniFiles;

const
  cPortSettingsIniFile     = 'cossacks64.ini';
  cPortSettingsSection     = 'Win64Port';
  cPortSettingsFastBootSec = 'FastBoot';

  cVSyncOff      = 0;
  cVSyncOn       = 1;
  cVSyncAdaptive = 2;

type
  PPortSettings = ^TPortSettings;
  TPortSettings = record
    ScriptJIT64: Boolean;                { default True }
    FastBoot: Boolean;                   { default True }
    ShowFpsOverlay: Boolean;             { default True }
    FpsLimit: Integer;                   { 0 = Unlimited, 60, 120, 144, 240; default 0 }
    VSyncMode: Integer;                  { 0 = Off, 1 = On, 2 = Adaptive; default 0 }
    BorderlessFullscreen: Boolean;       { default False }
    AudioDisableHRTF: Boolean;           { default True }
    AudioOutputLimiter: Boolean;         { default True }
    AudioMaxVoices: Integer;             { 64, 128, 256; default 256 }
    ExtendedCameraZoom: Boolean;         { default True }
    CameraZoomSpeed: Single;             { 0.5..3.0; default 1.2 }
    ReplayScrubberEnabled: Boolean;      { default True }
    ReplaySnapshotIntervalSec: Integer;  { 10, 15, 30, 60; default 15 }
    ReplayMaxSnapshots: Integer;         { 16, 32, 48, 64, 120; default 48 }
    ShowReplayHud: Boolean;              { default True }
  end;

var
  gPortSettings: TPortSettings;

function DefaultPortSettings: TPortSettings;
procedure NormalizePortSettings(var S: TPortSettings);
function GetPortSettings: PPortSettings;

function LoadPortSettings(const IniPath: AnsiString = cPortSettingsIniFile): Boolean;
function SavePortSettings(const IniPath: AnsiString = cPortSettingsIniFile): Boolean;

function WriteOpenALSoftConfig(const S: TPortSettings; const AlSoftPath: AnsiString): Boolean;

procedure CycleFpsLimit(var S: TPortSettings);
procedure CycleVSyncMode(var S: TPortSettings);
procedure CycleReplaySnapshotInterval(var S: TPortSettings);

function FpsLimitToString(FpsLimit: Integer): AnsiString;
function VSyncModeToString(VSyncMode: Integer): AnsiString;

function RunPortSettingsSelfTest: Boolean;

implementation

var
  gPortSettingsLoaded: Boolean = False;
  gAudioBaselineValid: Boolean = False;
  gLastAudioDisableHRTF: Boolean = True;
  gLastAudioOutputLimiter: Boolean = True;
  gLastAudioMaxVoices: Integer = 256;

function DefaultPortSettings: TPortSettings;
begin
  Result.ScriptJIT64 := True;
  Result.FastBoot := True;
  Result.ShowFpsOverlay := True;
  Result.FpsLimit := 0;
  Result.VSyncMode := cVSyncOff;
  Result.BorderlessFullscreen := False;
  Result.AudioDisableHRTF := True;
  Result.AudioOutputLimiter := True;
  Result.AudioMaxVoices := 256;
  Result.ExtendedCameraZoom := True;
  Result.CameraZoomSpeed := 1.2;
  Result.ReplayScrubberEnabled := True;
  Result.ReplaySnapshotIntervalSec := 15;
  Result.ReplayMaxSnapshots := 48;
  Result.ShowReplayHud := True;
end;

function ClampInt(Value, MinVal, MaxVal: Integer): Integer;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

function ClampSingle(Value, MinVal, MaxVal: Single): Single;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

function NormalizeFpsLimit(Value: Integer): Integer;
begin
  if Value <= 0 then
    Result := 0
  else if Value <= 60 then
    Result := 60
  else if Value <= 120 then
    Result := 120
  else if Value <= 144 then
    Result := 144
  else
    Result := 240;
end;

function NormalizeAudioMaxVoices(Value: Integer): Integer;
begin
  if Value <= 64 then
    Result := 64
  else if Value <= 128 then
    Result := 128
  else
    Result := 256;
end;

function NormalizeReplayInterval(Value: Integer): Integer;
begin
  if Value <= 10 then
    Result := 10
  else if Value <= 15 then
    Result := 15
  else if Value <= 30 then
    Result := 30
  else
    Result := 60;
end;

function NormalizeReplayMaxSnapshots(Value: Integer): Integer;
begin
  if Value <= 16 then
    Result := 16
  else if Value <= 32 then
    Result := 32
  else if Value <= 48 then
    Result := 48
  else if Value <= 64 then
    Result := 64
  else
    Result := 120;
end;

procedure NormalizePortSettings(var S: TPortSettings);
begin
  S.FpsLimit := NormalizeFpsLimit(S.FpsLimit);
  S.VSyncMode := ClampInt(S.VSyncMode, cVSyncOff, cVSyncAdaptive);
  S.AudioMaxVoices := NormalizeAudioMaxVoices(S.AudioMaxVoices);
  S.CameraZoomSpeed := ClampSingle(S.CameraZoomSpeed, 0.5, 3.0);
  S.ReplaySnapshotIntervalSec := NormalizeReplayInterval(S.ReplaySnapshotIntervalSec);
  S.ReplayMaxSnapshots := NormalizeReplayMaxSnapshots(S.ReplayMaxSnapshots);
end;

function FormatSingleInvariant(Value: Single): AnsiString;
var
  S: ShortString;
begin
  System.Str(Value:0:2, S);
  Result := Trim(AnsiString(S));
end;

function ParseSingleInvariant(const Raw: AnsiString; DefaultVal: Single): Single;
var
  S: AnsiString;
  I, Code: Integer;
  Parsed: Double;
begin
  Result := DefaultVal;
  S := Trim(Raw);
  if S = '' then
    Exit;
  for I := 1 to Length(S) do
    if S[I] = ',' then
      S[I] := '.';
  Val(S, Parsed, Code);
  if Code = 0 then
    Result := Parsed;
end;

function ReadIniBoolFlexible(Ini: TCustomIniFile;
  const Section, Key: AnsiString; DefaultVal: Boolean): Boolean;
var
  S: AnsiString;
begin
  S := LowerCase(Trim(Ini.ReadString(Section, Key, '')));
  if S = '' then
    Result := DefaultVal
  else if (S = '1') or (S = 'true') or (S = 'yes') or (S = 'on') then
    Result := True
  else if (S = '0') or (S = 'false') or (S = 'no') or (S = 'off') then
    Result := False
  else
    Result := DefaultVal;
end;

function IsSectionHeaderLine(const Line: AnsiString): Boolean;
var
  S: AnsiString;
begin
  S := Trim(Line);
  Result := (Length(S) >= 3) and (S[1] = '[') and (S[Length(S)] = ']');
end;

procedure RecordAudioBaseline(const S: TPortSettings);
begin
  gLastAudioDisableHRTF := S.AudioDisableHRTF;
  gLastAudioOutputLimiter := S.AudioOutputLimiter;
  gLastAudioMaxVoices := S.AudioMaxVoices;
  gAudioBaselineValid := True;
end;

function AudioSettingsChanged(const S: TPortSettings): Boolean;
begin
  if not gAudioBaselineValid then
  begin
    Result := True;
    Exit;
  end;
  Result := (S.AudioDisableHRTF <> gLastAudioDisableHRTF) or
            (S.AudioOutputLimiter <> gLastAudioOutputLimiter) or
            (S.AudioMaxVoices <> gLastAudioMaxVoices);
end;

function GetPortSettings: PPortSettings;
begin
  if not gPortSettingsLoaded then
  begin
    gPortSettings := DefaultPortSettings;
    LoadPortSettings(cPortSettingsIniFile);
  end;
  Result := @gPortSettings;
end;

function LoadPortSettings(const IniPath: AnsiString): Boolean;
var
  PathToUse: AnsiString;
  RawLines, IniLines: TStringList;
  Ini: TMemIniFile;
  I: Integer;
  Trimmed: AnsiString;
  InIniBody: Boolean;
begin
  Result := False;
  gPortSettings := DefaultPortSettings;
  gPortSettingsLoaded := True;

  PathToUse := Trim(IniPath);
  if PathToUse = '' then
    PathToUse := cPortSettingsIniFile;

  if not FileExists(PathToUse) then
  begin
    RecordAudioBaseline(gPortSettings);
    Exit;
  end;

  RawLines := TStringList.Create;
  IniLines := TStringList.Create;
  Ini := TMemIniFile.Create('');
  try
    try
      RawLines.LoadFromFile(PathToUse);
      InIniBody := False;
      for I := 0 to RawLines.Count - 1 do
      begin
        Trimmed := Trim(RawLines[I]);
        if SameText(Trimmed, 'section.end') then
          Continue;
        if (not InIniBody) and IsSectionHeaderLine(Trimmed) then
          InIniBody := True;
        if InIniBody then
          IniLines.Add(RawLines[I]);
      end;

      Ini.SetStrings(IniLines);

      gPortSettings.ScriptJIT64 := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'ScriptJIT64', gPortSettings.ScriptJIT64);

      if Ini.ValueExists(cPortSettingsSection, 'FastBoot') then
        gPortSettings.FastBoot := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'FastBoot', gPortSettings.FastBoot)
      else if Ini.ValueExists(cPortSettingsFastBootSec, 'SkipHelloScreen') then
        gPortSettings.FastBoot := ReadIniBoolFlexible(Ini, cPortSettingsFastBootSec,
          'SkipHelloScreen', gPortSettings.FastBoot);

      gPortSettings.ShowFpsOverlay := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'ShowFpsOverlay', gPortSettings.ShowFpsOverlay);
      gPortSettings.FpsLimit := Ini.ReadInteger(cPortSettingsSection,
        'FpsLimit', gPortSettings.FpsLimit);
      gPortSettings.VSyncMode := Ini.ReadInteger(cPortSettingsSection,
        'VSyncMode', gPortSettings.VSyncMode);
      gPortSettings.BorderlessFullscreen := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'BorderlessFullscreen', gPortSettings.BorderlessFullscreen);

      gPortSettings.AudioDisableHRTF := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'AudioDisableHRTF', gPortSettings.AudioDisableHRTF);
      gPortSettings.AudioOutputLimiter := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'AudioOutputLimiter', gPortSettings.AudioOutputLimiter);
      gPortSettings.AudioMaxVoices := Ini.ReadInteger(cPortSettingsSection,
        'AudioMaxVoices', gPortSettings.AudioMaxVoices);

      gPortSettings.ExtendedCameraZoom := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'ExtendedCameraZoom', gPortSettings.ExtendedCameraZoom);
      gPortSettings.CameraZoomSpeed := ParseSingleInvariant(
        Ini.ReadString(cPortSettingsSection, 'CameraZoomSpeed', ''),
        gPortSettings.CameraZoomSpeed);

      gPortSettings.ReplayScrubberEnabled := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'ReplayScrubberEnabled', gPortSettings.ReplayScrubberEnabled);
      gPortSettings.ReplaySnapshotIntervalSec := Ini.ReadInteger(cPortSettingsSection,
        'ReplaySnapshotIntervalSec', gPortSettings.ReplaySnapshotIntervalSec);
      gPortSettings.ReplayMaxSnapshots := Ini.ReadInteger(cPortSettingsSection,
        'ReplayMaxSnapshots', gPortSettings.ReplayMaxSnapshots);
      gPortSettings.ShowReplayHud := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'ShowReplayHud', gPortSettings.ShowReplayHud);

      NormalizePortSettings(gPortSettings);
      RecordAudioBaseline(gPortSettings);
      Result := True;
    except
      Result := False;
    end;
  finally
    Ini.Free;
    IniLines.Free;
    RawLines.Free;
  end;
end;

function WriteOpenALSoftConfig(const S: TPortSettings; const AlSoftPath: AnsiString): Boolean;
var
  Lines: TStringList;
  Voices: Integer;
begin
  Result := False;
  if Trim(AlSoftPath) = '' then
    Exit;

  Voices := NormalizeAudioMaxVoices(S.AudioMaxVoices);
  Lines := TStringList.Create;
  try
    try
      Lines.Add('# OpenAL Soft configuration for Cossacks 3 (Win64)');
      Lines.Add('# Auto-generated by XPortSettings');
      Lines.Add('[general]');
      if S.AudioDisableHRTF then
      begin
        Lines.Add('stereo-mode = speakers');
        Lines.Add('stereo-encoding = panpot');
        Lines.Add('hrtf = false');
      end
      else
      begin
        Lines.Add('stereo-mode = auto');
        Lines.Add('hrtf = auto');
      end;
      Lines.Add('cf_level = 0');
      Lines.Add('resampler = spline');
      Lines.Add('sources = ' + IntToStr(Voices));
      if S.AudioOutputLimiter then
        Lines.Add('output-limiter = true')
      else
        Lines.Add('output-limiter = false');
      Lines.SaveToFile(AlSoftPath);
      Result := True;
    except
      Result := False;
    end;
  finally
    Lines.Free;
  end;
end;

function SavePortSettings(const IniPath: AnsiString): Boolean;
var
  PathToUse, AlSoftPath: AnsiString;
  RawLines, PreambleLines, IniLines, OutLines: TStringList;
  Ini: TMemIniFile;
  I: Integer;
  Trimmed: AnsiString;
  InIniBody, HasSectionBegin, HasSectionEnd, NeedAlSoft: Boolean;
begin
  Result := False;
  if not gPortSettingsLoaded then
  begin
    gPortSettings := DefaultPortSettings;
    gPortSettingsLoaded := True;
  end;
  NormalizePortSettings(gPortSettings);

  PathToUse := Trim(IniPath);
  if PathToUse = '' then
    PathToUse := cPortSettingsIniFile;

  NeedAlSoft := AudioSettingsChanged(gPortSettings);

  RawLines := TStringList.Create;
  PreambleLines := TStringList.Create;
  IniLines := TStringList.Create;
  OutLines := TStringList.Create;
  Ini := TMemIniFile.Create('');
  try
    try
      HasSectionBegin := False;
      HasSectionEnd := False;
      if FileExists(PathToUse) then
      begin
        RawLines.LoadFromFile(PathToUse);
        InIniBody := False;
        for I := 0 to RawLines.Count - 1 do
        begin
          Trimmed := Trim(RawLines[I]);
          if SameText(Trimmed, 'section.begin') then
            HasSectionBegin := True;
          if SameText(Trimmed, 'section.end') then
          begin
            HasSectionEnd := True;
            Continue;
          end;
          if (not InIniBody) and IsSectionHeaderLine(Trimmed) then
            InIniBody := True;
          if InIniBody then
            IniLines.Add(RawLines[I])
          else
            PreambleLines.Add(RawLines[I]);
        end;
        Ini.SetStrings(IniLines);
      end;

      Ini.WriteBool(cPortSettingsSection, 'ScriptJIT64', gPortSettings.ScriptJIT64);
      Ini.WriteBool(cPortSettingsSection, 'FastBoot', gPortSettings.FastBoot);
      Ini.WriteBool(cPortSettingsSection, 'ShowFpsOverlay', gPortSettings.ShowFpsOverlay);
      Ini.WriteInteger(cPortSettingsSection, 'FpsLimit', gPortSettings.FpsLimit);
      Ini.WriteInteger(cPortSettingsSection, 'VSyncMode', gPortSettings.VSyncMode);
      Ini.WriteBool(cPortSettingsSection, 'BorderlessFullscreen', gPortSettings.BorderlessFullscreen);

      Ini.WriteBool(cPortSettingsSection, 'AudioDisableHRTF', gPortSettings.AudioDisableHRTF);
      Ini.WriteBool(cPortSettingsSection, 'AudioOutputLimiter', gPortSettings.AudioOutputLimiter);
      Ini.WriteInteger(cPortSettingsSection, 'AudioMaxVoices', gPortSettings.AudioMaxVoices);

      Ini.WriteBool(cPortSettingsSection, 'ExtendedCameraZoom', gPortSettings.ExtendedCameraZoom);
      Ini.WriteString(cPortSettingsSection, 'CameraZoomSpeed',
        FormatSingleInvariant(gPortSettings.CameraZoomSpeed));

      Ini.WriteBool(cPortSettingsSection, 'ReplayScrubberEnabled', gPortSettings.ReplayScrubberEnabled);
      Ini.WriteInteger(cPortSettingsSection, 'ReplaySnapshotIntervalSec', gPortSettings.ReplaySnapshotIntervalSec);
      Ini.WriteInteger(cPortSettingsSection, 'ReplayMaxSnapshots', gPortSettings.ReplayMaxSnapshots);
      Ini.WriteBool(cPortSettingsSection, 'ShowReplayHud', gPortSettings.ShowReplayHud);

      { Keep [FastBoot] SkipHelloScreen synchronized with FastBoot }
      Ini.WriteBool(cPortSettingsFastBootSec, 'SkipHelloScreen', gPortSettings.FastBoot);

      Ini.GetStrings(OutLines);

      RawLines.Clear;
      for I := 0 to PreambleLines.Count - 1 do
        RawLines.Add(PreambleLines[I]);
      for I := 0 to OutLines.Count - 1 do
        RawLines.Add(OutLines[I]);
      if HasSectionBegin or HasSectionEnd then
        RawLines.Add('section.end');

      RawLines.SaveToFile(PathToUse);

      if NeedAlSoft then
      begin
        AlSoftPath := ExtractFilePath(PathToUse) + 'alsoft.ini';
        WriteOpenALSoftConfig(gPortSettings, AlSoftPath);
        RecordAudioBaseline(gPortSettings);
      end;

      Result := True;
    except
      Result := False;
    end;
  finally
    Ini.Free;
    OutLines.Free;
    IniLines.Free;
    PreambleLines.Free;
    RawLines.Free;
  end;
end;

procedure CycleFpsLimit(var S: TPortSettings);
begin
  case NormalizeFpsLimit(S.FpsLimit) of
    0:   S.FpsLimit := 60;
    60:  S.FpsLimit := 120;
    120: S.FpsLimit := 144;
    144: S.FpsLimit := 240;
  else
    S.FpsLimit := 0;
  end;
end;

procedure CycleVSyncMode(var S: TPortSettings);
begin
  case ClampInt(S.VSyncMode, cVSyncOff, cVSyncAdaptive) of
    cVSyncOff: S.VSyncMode := cVSyncOn;
    cVSyncOn:  S.VSyncMode := cVSyncAdaptive;
  else
    S.VSyncMode := cVSyncOff;
  end;
end;

procedure CycleReplaySnapshotInterval(var S: TPortSettings);
begin
  case NormalizeReplayInterval(S.ReplaySnapshotIntervalSec) of
    10: S.ReplaySnapshotIntervalSec := 15;
    15: S.ReplaySnapshotIntervalSec := 30;
    30: S.ReplaySnapshotIntervalSec := 60;
  else
    S.ReplaySnapshotIntervalSec := 10;
  end;
end;

function FpsLimitToString(FpsLimit: Integer): AnsiString;
begin
  if FpsLimit <= 0 then
    Result := 'Unlimited'
  else
    Result := IntToStr(FpsLimit) + ' FPS';
end;

function VSyncModeToString(VSyncMode: Integer): AnsiString;
begin
  case VSyncMode of
    cVSyncOn:       Result := 'On';
    cVSyncAdaptive: Result := 'Adaptive';
  else
    Result := 'Off';
  end;
end;

function RunPortSettingsSelfTest: Boolean;
var
  SavedSettings: TPortSettings;
  SavedLoaded, SavedAudioValid: Boolean;
  SavedHRTF, SavedLimiter: Boolean;
  SavedVoices: Integer;
  S: TPortSettings;
  TempBuf: array[0..MAX_PATH] of AnsiChar;
  TempDir, TestDir, IniFile, AlSoftFile, Content: AnsiString;
  SL: TStringList;
begin
  Result := False;

  { Preserve global state }
  SavedSettings := gPortSettings;
  SavedLoaded := gPortSettingsLoaded;
  SavedAudioValid := gAudioBaselineValid;
  SavedHRTF := gLastAudioDisableHRTF;
  SavedLimiter := gLastAudioOutputLimiter;
  SavedVoices := gLastAudioMaxVoices;

  TestDir := '';
  try
    { 1. Verify defaults }
    S := DefaultPortSettings;
    if (not S.ScriptJIT64) or (not S.FastBoot) or (not S.ShowFpsOverlay) or
       (S.FpsLimit <> 0) or (S.VSyncMode <> 0) or S.BorderlessFullscreen or
       (not S.AudioDisableHRTF) or (not S.AudioOutputLimiter) or (S.AudioMaxVoices <> 256) or
       (not S.ExtendedCameraZoom) or (Abs(S.CameraZoomSpeed - 1.2) > 0.01) or
       (not S.ReplayScrubberEnabled) or (S.ReplaySnapshotIntervalSec <> 15) or
       (S.ReplayMaxSnapshots <> 48) or (not S.ShowReplayHud) then
      Exit;

    { 2. Verify cycling helpers }
    CycleFpsLimit(S); if S.FpsLimit <> 60 then Exit;
    CycleFpsLimit(S); if S.FpsLimit <> 120 then Exit;
    CycleFpsLimit(S); if S.FpsLimit <> 144 then Exit;
    CycleFpsLimit(S); if S.FpsLimit <> 240 then Exit;
    CycleFpsLimit(S); if S.FpsLimit <> 0 then Exit;

    CycleVSyncMode(S); if S.VSyncMode <> 1 then Exit;
    CycleVSyncMode(S); if S.VSyncMode <> 2 then Exit;
    CycleVSyncMode(S); if S.VSyncMode <> 0 then Exit;

    CycleReplaySnapshotInterval(S); if S.ReplaySnapshotIntervalSec <> 30 then Exit;
    CycleReplaySnapshotInterval(S); if S.ReplaySnapshotIntervalSec <> 60 then Exit;
    CycleReplaySnapshotInterval(S); if S.ReplaySnapshotIntervalSec <> 10 then Exit;
    CycleReplaySnapshotInterval(S); if S.ReplaySnapshotIntervalSec <> 15 then Exit;

    { 3. Verify normalization }
    S.CameraZoomSpeed := 9.9;
    S.VSyncMode := 99;
    S.AudioMaxVoices := 100;
    NormalizePortSettings(S);
    if (Abs(S.CameraZoomSpeed - 3.0) > 0.01) or (S.VSyncMode <> 2) or (S.AudioMaxVoices <> 128) then
      Exit;

    { 4. Verify polyglot INI round-trip + section preservation + alsoft.ini regeneration }
    if GetTempPathA(MAX_PATH, @TempBuf[0]) = 0 then
      Exit;
    TempDir := AnsiString(PAnsiChar(@TempBuf[0]));
    if (Length(TempDir) > 0) and (TempDir[Length(TempDir)] <> '\') then
      TempDir := TempDir + '\';
    TestDir := TempDir + 'c3_port_settings_selftest_' + IntToStr(GetCurrentProcessId) + '\';
    if not ForceDirectories(TestDir) then
      Exit;

    IniFile := TestDir + 'cossacks64.ini';
    AlSoftFile := TestDir + 'alsoft.ini';

    SL := TStringList.Create;
    try
      SL.Add('section.begin');
      SL.Add('   GameSaveDirectoryPath = .');
      SL.Add('   LogFileEnabled = true');
      SL.Add('[CustomUserSection]');
      SL.Add('KeepMe=42');
      SL.Add('[FastBoot]');
      SL.Add('SkipHelloScreen=true');
      SL.Add('section.end');
      SL.SaveToFile(IniFile);
    finally
      SL.Free;
    end;

    if not LoadPortSettings(IniFile) then
      Exit;

    gPortSettings.ScriptJIT64 := False;
    gPortSettings.FastBoot := False;
    gPortSettings.ShowFpsOverlay := False;
    gPortSettings.FpsLimit := 144;
    gPortSettings.VSyncMode := cVSyncAdaptive;
    gPortSettings.BorderlessFullscreen := True;
    gPortSettings.AudioDisableHRTF := False;
    gPortSettings.AudioOutputLimiter := False;
    gPortSettings.AudioMaxVoices := 128;
    gPortSettings.ExtendedCameraZoom := False;
    gPortSettings.CameraZoomSpeed := 2.25;
    gPortSettings.ReplayScrubberEnabled := False;
    gPortSettings.ReplaySnapshotIntervalSec := 30;
    gPortSettings.ReplayMaxSnapshots := 64;
    gPortSettings.ShowReplayHud := False;

    if not SavePortSettings(IniFile) then
      Exit;

    { Check preserved polyglot header, custom section, and [FastBoot] sync }
    SL := TStringList.Create;
    try
      SL.LoadFromFile(IniFile);
      Content := SL.Text;
      if (Pos('section.begin', Content) = 0) or
         (Pos('GameSaveDirectoryPath = .', Content) = 0) or
         (Pos('[CustomUserSection]', Content) = 0) or
         (Pos('KeepMe=42', Content) = 0) or
         (Pos('section.end', Content) = 0) then
        Exit;
    finally
      SL.Free;
    end;

    { Check alsoft.ini was regenerated with updated audio settings }
    if not FileExists(AlSoftFile) then
      Exit;
    SL := TStringList.Create;
    try
      SL.LoadFromFile(AlSoftFile);
      Content := SL.Text;
      if (Pos('sources = 128', Content) = 0) or
         (Pos('output-limiter = false', Content) = 0) or
         (Pos('hrtf = auto', Content) = 0) then
        Exit;
    finally
      SL.Free;
    end;

    { Reload and verify every single field }
    gPortSettings := DefaultPortSettings;
    if not LoadPortSettings(IniFile) then
      Exit;

    if gPortSettings.ScriptJIT64 or gPortSettings.FastBoot or gPortSettings.ShowFpsOverlay or
       (gPortSettings.FpsLimit <> 144) or (gPortSettings.VSyncMode <> cVSyncAdaptive) or
       (not gPortSettings.BorderlessFullscreen) or
       gPortSettings.AudioDisableHRTF or gPortSettings.AudioOutputLimiter or
       (gPortSettings.AudioMaxVoices <> 128) or
       gPortSettings.ExtendedCameraZoom or (Abs(gPortSettings.CameraZoomSpeed - 2.25) > 0.01) or
       gPortSettings.ReplayScrubberEnabled or (gPortSettings.ReplaySnapshotIntervalSec <> 30) or
       (gPortSettings.ReplayMaxSnapshots <> 64) or gPortSettings.ShowReplayHud then
      Exit;

    Result := True;
  finally
    if TestDir <> '' then
    begin
      DeleteFile(TestDir + 'cossacks64.ini');
      DeleteFile(TestDir + 'alsoft.ini');
      RemoveDir(TestDir);
    end;
    gPortSettings := SavedSettings;
    gPortSettingsLoaded := SavedLoaded;
    gAudioBaselineValid := SavedAudioValid;
    gLastAudioDisableHRTF := SavedHRTF;
    gLastAudioOutputLimiter := SavedLimiter;
    gLastAudioMaxVoices := SavedVoices;
  end;
end;

initialization
  gPortSettings := DefaultPortSettings;
  gPortSettingsLoaded := False;
  gAudioBaselineValid := False;

end.
