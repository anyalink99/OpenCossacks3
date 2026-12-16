unit XLCLFormCompat;

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
{$ENDIF}

{ -----------------------------------------------------------------------------
  Lazarus 3.8 LCL (x86_64-win64) <-> Delphi 7 VCL DFM Compatibility Layer

  Bridges legacy Delphi 7 .dfm form streaming into Lazarus 3.8 LCL without
  modifying the original .dfm files:
    - Registers standard VCL/LCL + TApplicationEvents component classes.
    - Registers Delphi 7 VCL-only properties missing from Lazarus 3.8 LCL's
      built-in PropertiesToSkip table (notably TPopupMenu.AutoHotkeys and
      TCustomListBox.BevelKind, plus broader VCL compat properties).
    - Installs a TLRSObjectReader subclass (TCompatLRSObjectReader) via
      LResources.LRSObjectReaderClass so every InitResourceComponent /
      TForm.Create automatically gets TFormReaderCompat hooked with full
      re-entrancy safety.
    - Maps unregistered TntUnicode (TTnt*) classes to their native LCL
      equivalents when TntUnicode is not linked/registered.
    - Decodes RFC 2152 / TntUnicode UTF-7 properties (*_UTF7 such as
      Caption_UTF7, Text_UTF7, Hint_UTF7, Filter_UTF7, Title_UTF7, and
      TStrings Items.Strings_UTF7 / WideStrings_UTF7) into UTF-8/WideString
      at stream-read time.
    - Provides standalone TFormReaderCompat.Attach / Detach, DFM text/file
      loading helpers, and RunLCLFormCompatSelfTest.
  ----------------------------------------------------------------------------- }

interface

uses
  SysUtils, Classes, TypInfo
  {$IFDEF LCL}
  , Forms, Controls, StdCtrls, ExtCtrls, ComCtrls, Buttons, Grids,
    Menus, Dialogs, ActnList, ImgList, LResources, AppEvnts
  {$ENDIF}
  ;

type
  TFormCompatStats = record
    SkippedProperties: Integer;
    Utf7PropertiesDecoded: Integer;
    ClassesMapped: Integer;
    RecoveredErrors: Integer;
  end;

  { Reusable reader hook for Delphi 7 DFM -> Lazarus 3.8 LCL streaming }
  TFormReaderCompat = class(TObject)
  private
    FReader: TReader;
    FPrevOnPropertyNotFound: TPropertyNotFoundEvent;
    FPrevOnError: TReaderError;
    FPrevOnFindComponentClass: TFindComponentClassEvent;
    FIgnoreUnknownErrors: Boolean;
    FRecordDiagnostics: Boolean;
    FDiagnostics: TStringList;
    FStats: TFormCompatStats;
    FForwardTarget: TFormReaderCompat;
    procedure AddDiagnostic(const Msg: string);
    function TryHandleUtf7Property(Reader: TReader; Instance: TPersistent;
      var PropName: string; out Handled, Skip: Boolean): Boolean;
  protected
    procedure HandlePropertyNotFound(Reader: TReader; Instance: TPersistent;
      var PropName: string; IsPath: Boolean; var Handled, Skip: Boolean);
    procedure HandleError(Reader: TReader; const Message: string;
      var Handled: Boolean);
    procedure HandleFindComponentClass(Reader: TReader;
      const AClassName: string; var ComponentClass: TComponentClass);
  public
    constructor Create;
    destructor Destroy; override;

    procedure Attach(AReader: TReader);
    procedure Detach;
    procedure ResetStats;

    procedure RecordClassMapped(const OrigClassName, MappedClassName: string);

    property IgnoreUnknownErrors: Boolean read FIgnoreUnknownErrors write FIgnoreUnknownErrors;
    property RecordDiagnostics: Boolean read FRecordDiagnostics write FRecordDiagnostics;
    property Diagnostics: TStringList read FDiagnostics;
    property Stats: TFormCompatStats read FStats;
    property ForwardTarget: TFormReaderCompat read FForwardTarget write FForwardTarget;
  end;

{$IFDEF LCL}
  { TLRSObjectReader subclass hooked into LResources.LRSObjectReaderClass so
    every TForm.Create / InitResourceComponent automatically gains DFM compat. }
  TCompatLRSObjectReader = class(TLRSObjectReader)
  private
    FOwnedHook: TFormReaderCompat;
    FActiveHook: TFormReaderCompat;
    FAttached: Boolean;
    FSuppressNextSkipValue: Boolean;
    procedure EnsureHookAttached;
  public
    destructor Destroy; override;
    procedure BeginRootComponent; override;
    procedure BeginComponent(var Flags: TFilerFlags; var AChildPos: Integer;
      var CompClassName, CompName: String); override;
    procedure SkipValue; override;
    property SuppressNextSkipValue: Boolean read FSuppressNextSkipValue write FSuppressNextSkipValue;
  end;
{$ENDIF}

{ RFC 2152 / TntUnicode UTF-7 conversion helpers }
function DecodeUTF7ToUnicode(const S: AnsiString): UnicodeString;
function DecodeUTF7ToUTF8(const S: AnsiString): UTF8String;
function EncodeUnicodeToUTF7(const W: UnicodeString): AnsiString;

{ Compatibility lookup helpers }
function IsKnownLegacyDelphiProperty(Instance: TPersistent; const PropName: string): Boolean;
function ResolveCompatComponentClass(const AClassName: string): TComponentClass;

{ Global installation / lifecycle API }
procedure RegisterCompatFormClasses;
procedure InstallLCLFormCompat(AIgnoreUnknownErrors: Boolean = False;
  ARecordDiagnostics: Boolean = False);
procedure UninstallLCLFormCompat;
function IsLCLFormCompatInstalled: Boolean;
function DefaultFormReaderCompat: TFormReaderCompat;

{$IFDEF LCL}
{ Convenience helpers to load text/file DFMs directly into a component }
function LoadDFMTextIntoComponent(const DFMText: string; Root: TComponent;
  Compat: TFormReaderCompat = nil; IgnoreMissingMethods: Boolean = False): Boolean;
function LoadDFMFileIntoComponent(const FileName: string; Root: TComponent;
  Compat: TFormReaderCompat = nil; IgnoreMissingMethods: Boolean = False): Boolean;
{$ENDIF}

{ Built-in self-test verifying UTF-7 decoding and Delphi 7 DFM compat }
function RunLCLFormCompatSelfTest(out Report: string): Boolean; overload;
function RunLCLFormCompatSelfTest: Boolean; overload;

implementation

var
  GInstalled: Boolean = False;
  GDefaultCompat: TFormReaderCompat = nil;
{$IFDEF LCL}
  GPrevLRSObjectReaderClass: TLRSObjectReaderClass = nil;
{$ENDIF}

{ =============================================================================
  RFC 2152 / TntUnicode UTF-7 Codec
  ============================================================================= }

const
  BASE64_CHARS: PAnsiChar =
    'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';

function Base64Val(C: AnsiChar): Integer; inline;
begin
  case C of
    'A'..'Z': Result := Ord(C) - Ord('A');
    'a'..'z': Result := Ord(C) - Ord('a') + 26;
    '0'..'9': Result := Ord(C) - Ord('0') + 52;
    '+':      Result := 62;
    '/':      Result := 63;
  else
    Result := -1;
  end;
end;

function IsUTF7DirectChar(Code: Word): Boolean; inline;
begin
  { RFC 2152 Set D (alphanumerics + ' ( ) , - . / : ?) + space/tab/CR/LF }
  case Code of
    Ord('A')..Ord('Z'),
    Ord('a')..Ord('z'),
    Ord('0')..Ord('9'),
    Ord(''''), Ord('('), Ord(')'), Ord(','), Ord('-'), Ord('.'),
    Ord('/'), Ord(':'), Ord('?'), Ord(' '), 9, 10, 13:
      Result := True;
  else
    Result := False;
  end;
end;

function DecodeUTF7ToUnicode(const S: AnsiString): UnicodeString;
var
  I, Len, OutLen, Val, ShiftCount, BitBuf, BitCount: Integer;
  InShift: Boolean;
  Ch: AnsiChar;
  CodeUnit: Word;

  procedure AppendCodeUnit(U: Word); inline;
  begin
    Inc(OutLen);
    if OutLen > Length(Result) then
      SetLength(Result, Length(Result) * 2 + 16);
    Result[OutLen] := WideChar(U);
  end;

begin
  Len := Length(S);
  if Len = 0 then
  begin
    Result := '';
    Exit;
  end;

  SetLength(Result, Len);
  OutLen := 0;
  InShift := False;
  ShiftCount := 0;
  BitBuf := 0;
  BitCount := 0;

  I := 1;
  while I <= Len do
  begin
    Ch := S[I];
    if not InShift then
    begin
      if Ch = '+' then
      begin
        InShift := True;
        ShiftCount := 0;
        BitBuf := 0;
        BitCount := 0;
      end
      else
        AppendCodeUnit(Ord(Ch));
    end
    else
    begin
      if Ch = '-' then
      begin
        if ShiftCount = 0 then
          AppendCodeUnit(Ord('+')); // '+-' encodes literal '+'
        InShift := False;
        BitBuf := 0;
        BitCount := 0;
      end
      else
      begin
        Val := Base64Val(Ch);
        if Val >= 0 then
        begin
          Inc(ShiftCount);
          BitBuf := (BitBuf shl 6) or Val;
          Inc(BitCount, 6);
          if BitCount >= 16 then
          begin
            Dec(BitCount, 16);
            CodeUnit := Word((BitBuf shr BitCount) and $FFFF);
            AppendCodeUnit(CodeUnit);
            BitBuf := BitBuf and ((1 shl BitCount) - 1);
          end;
        end
        else
        begin
          { Non-Base64 character implicitly terminates shift mode and is emitted }
          if ShiftCount = 0 then
            AppendCodeUnit(Ord('+'));
          InShift := False;
          BitBuf := 0;
          BitCount := 0;
          AppendCodeUnit(Ord(Ch));
        end;
      end;
    end;
    Inc(I);
  end;

  { Trailing '+' at end of string without '-' -> preserve literal '+' }
  if InShift and (ShiftCount = 0) then
    AppendCodeUnit(Ord('+'));

  SetLength(Result, OutLen);
end;

function DecodeUTF7ToUTF8(const S: AnsiString): UTF8String;
begin
  Result := UTF8Encode(DecodeUTF7ToUnicode(S));
end;

function EncodeUnicodeToUTF7(const W: UnicodeString): AnsiString;
var
  I, Len, BitBuf, BitCount: Integer;
  InShift: Boolean;
  Code: Word;

  procedure FlushShift;
  begin
    if not InShift then
      Exit;
    if BitCount > 0 then
    begin
      Result := Result + BASE64_CHARS[(BitBuf shl (6 - BitCount)) and $3F];
      BitBuf := 0;
      BitCount := 0;
    end;
    Result := Result + '-';
    InShift := False;
  end;

begin
  Result := '';
  Len := Length(W);
  if Len = 0 then
    Exit;

  InShift := False;
  BitBuf := 0;
  BitCount := 0;

  for I := 1 to Len do
  begin
    Code := Word(W[I]);
    if IsUTF7DirectChar(Code) then
    begin
      FlushShift;
      Result := Result + AnsiChar(Code);
    end
    else if Code = Ord('+') then
    begin
      FlushShift;
      Result := Result + '+-';
    end
    else
    begin
      if not InShift then
      begin
        Result := Result + '+';
        InShift := True;
        BitBuf := 0;
        BitCount := 0;
      end;
      BitBuf := (BitBuf shl 16) or Code;
      Inc(BitCount, 16);
      while BitCount >= 6 do
      begin
        Dec(BitCount, 6);
        Result := Result + BASE64_CHARS[(BitBuf shr BitCount) and $3F];
        BitBuf := BitBuf and ((1 shl BitCount) - 1);
      end;
    end;
  end;
  FlushShift;
end;

{ =============================================================================
  Legacy Delphi 7 VCL Property & Component Class Lookup Tables
  ============================================================================= }

function IsKnownLegacyDelphiProperty(Instance: TPersistent;
  const PropName: string): Boolean;
var
  Lower: string;
begin
  Result := False;
  if PropName = '' then
    Exit;
  Lower := LowerCase(PropName);

  { Form-level Delphi 7 / VCL properties }
  if (Lower = 'oldcreateorder') or
     (Lower = 'textheight') or
     (Lower = 'scaled') or
     (Lower = 'transparentcolorvalue') or
     (Lower = 'printscale') then
  begin
    Result := True;
    Exit;
  end;

  { Control / WinControl / bevel / layout VCL properties }
  if (Lower = 'ctl3d') or
     (Lower = 'parentctl3d') or
     (Lower = 'designsize') or
     (Lower = 'iscontrol') or
     (Lower = 'explicitleft') or
     (Lower = 'explicittop') or
     (Lower = 'explicitwidth') or
     (Lower = 'explicitheight') or
     (Lower = 'alignwithmargins') or
     (Lower = 'margins') or
     (Lower = 'bevelkind') or
     (Lower = 'bevelinner') or
     (Lower = 'bevelouter') or
     (Lower = 'beveledges') or
     (Lower = 'bevelwidth') or
     (Lower = 'parentbackground') or
     (Lower = 'parentdoublebuffered') or
     (Lower = 'parentcustomhint') or
     (Lower = 'imemode') or
     (Lower = 'imename') or
     (Lower = 'oemconvert') or
     (Lower = 'verticalalignment') or
     (Lower = 'showcaption') or
     (Lower = 'ellipsisposition') then
  begin
    Result := True;
    Exit;
  end;

  { Menu / TrackBar / Button / Dialog / Grid VCL properties }
  if (Lower = 'autohotkeys') or
     (Lower = 'automerge') or
     (Lower = 'thumblength') or
     (Lower = 'slidervisible') or
     (Lower = 'elevationrequired') or
     (Lower = 'imagealignment') or
     (Lower = 'imagemargins') or
     (Lower = 'disabledimageindex') or
     (Lower = 'hotimageindex') or
     (Lower = 'pressedimageindex') or
     (Lower = 'selectedimageindex') or
     (Lower = 'drawingstyle') then
  begin
    Result := True;
    Exit;
  end;

{$IFDEF LCL}
  { Also honor Lazarus 3.8 LCL's own PropertiesToSkip registry }
  if (PropertiesToSkip <> nil) and (Instance <> nil) and
     (PropertiesToSkip.IndexOf(Instance, PropName) >= 0) then
    Result := True;
{$ENDIF}
end;

function ResolveCompatComponentClass(const AClassName: string): TComponentClass;
{$IFDEF LCL}
var
  Lower: string;
{$ENDIF}
begin
  Result := nil;
{$IFDEF LCL}
  if AClassName = '' then
    Exit;
  Lower := LowerCase(AClassName);

  { TntUnicode -> native Lazarus LCL UTF-8 equivalents }
  if Lower = 'ttntpagecontrol' then Result := TPageControl
  else if Lower = 'ttnttabsheet' then Result := TTabSheet
  else if Lower = 'ttntlabel' then Result := TLabel
  else if Lower = 'ttntbutton' then Result := TButton
  else if Lower = 'ttntedit' then Result := TEdit
  else if Lower = 'ttntlistbox' then Result := TListBox
  else if Lower = 'ttntspeedbutton' then Result := TSpeedButton
  else if Lower = 'ttntcombobox' then Result := TComboBox
  else if Lower = 'ttntmemo' then Result := TMemo
  else if Lower = 'ttntcheckbox' then Result := TCheckBox
  else if Lower = 'ttntradiobutton' then Result := TRadioButton
  else if Lower = 'ttntpanel' then Result := TPanel
  else if Lower = 'ttntgroupbox' then Result := TGroupBox
  else if Lower = 'ttntbitbtn' then Result := TBitBtn
  else if Lower = 'ttntmainmenu' then Result := TMainMenu
  else if Lower = 'ttntpopupmenu' then Result := TPopupMenu
  else if Lower = 'ttntmenuitem' then Result := TMenuItem
  else if Lower = 'ttntopendialog' then Result := TOpenDialog
  else if Lower = 'ttntsavedialog' then Result := TSaveDialog
  else if Lower = 'ttntstatusbar' then Result := TStatusBar
  else if Lower = 'ttnttoolbar' then Result := TToolBar
  else if Lower = 'ttnttoolbutton' then Result := TToolButton
  else if Lower = 'ttnttreeview' then Result := TTreeView
  else if Lower = 'ttntlistview' then Result := TListView
  else if Lower = 'ttntscrollbox' then Result := TScrollBox
  else if Lower = 'ttntstatictext' then Result := TStaticText
  else if Lower = 'ttntaction' then Result := TAction
  else if Lower = 'ttntactionlist' then Result := TActionList
  else if Lower = 'ttntform' then Result := TForm
  else if Lower = 'tapplicationevents' then Result := TApplicationEvents;
{$ENDIF}
end;

{ =============================================================================
  TFormReaderCompat
  ============================================================================= }

constructor TFormReaderCompat.Create;
begin
  inherited Create;
  FDiagnostics := TStringList.Create;
  FIgnoreUnknownErrors := False;
  FRecordDiagnostics := False;
end;

destructor TFormReaderCompat.Destroy;
begin
  Detach;
  FreeAndNil(FDiagnostics);
  inherited Destroy;
end;

procedure TFormReaderCompat.AddDiagnostic(const Msg: string);
begin
  if FRecordDiagnostics and Assigned(FDiagnostics) then
    FDiagnostics.Add(Msg);
  if Assigned(FForwardTarget) then
    FForwardTarget.AddDiagnostic(Msg);
end;

procedure TFormReaderCompat.ResetStats;
begin
  FillChar(FStats, SizeOf(FStats), 0);
  if Assigned(FDiagnostics) then
    FDiagnostics.Clear;
end;

procedure TFormReaderCompat.RecordClassMapped(const OrigClassName,
  MappedClassName: string);
begin
  Inc(FStats.ClassesMapped);
  if Assigned(FForwardTarget) then
    Inc(FForwardTarget.FStats.ClassesMapped);
  AddDiagnostic(Format('ClassMapped: %s -> %s', [OrigClassName, MappedClassName]));
end;

procedure TFormReaderCompat.Attach(AReader: TReader);
begin
  if AReader = nil then
    Exit;
  if FReader = AReader then
    Exit;
  Detach;
  FReader := AReader;

  FPrevOnPropertyNotFound := FReader.OnPropertyNotFound;
  FPrevOnError := FReader.OnError;
  FPrevOnFindComponentClass := FReader.OnFindComponentClass;

  FReader.OnPropertyNotFound := HandlePropertyNotFound;
  FReader.OnError := HandleError;
  FReader.OnFindComponentClass := HandleFindComponentClass;
end;

procedure TFormReaderCompat.Detach;
begin
  if FReader = nil then
    Exit;
  if TMethod(FReader.OnPropertyNotFound).Data = Pointer(Self) then
    FReader.OnPropertyNotFound := FPrevOnPropertyNotFound;
  if TMethod(FReader.OnError).Data = Pointer(Self) then
    FReader.OnError := FPrevOnError;
  if TMethod(FReader.OnFindComponentClass).Data = Pointer(Self) then
    FReader.OnFindComponentClass := FPrevOnFindComponentClass;
  FReader := nil;
  FPrevOnPropertyNotFound := nil;
  FPrevOnError := nil;
  FPrevOnFindComponentClass := nil;
end;

function TFormReaderCompat.TryHandleUtf7Property(Reader: TReader;
  Instance: TPersistent; var PropName: string; out Handled,
  Skip: Boolean): Boolean;
const
  UTF7_SUFFIX = '_utf7';
var
  LowerName, BaseName, ClsName: string;
  RawVal: AnsiString;
  DecodedUni: UnicodeString;
  DecodedUTF8: UTF8String;
  PropInfo: PPropInfo;
  StringsObj: TStrings;
  NextVal: TValueType;
begin
  Result := False;
  Handled := False;
  Skip := False;

  LowerName := LowerCase(PropName);
  if (Length(LowerName) <= Length(UTF7_SUFFIX)) or
     (Copy(LowerName, Length(LowerName) - Length(UTF7_SUFFIX) + 1, Length(UTF7_SUFFIX)) <> UTF7_SUFFIX) then
    Exit;

  if Instance <> nil then
    ClsName := Instance.ClassName
  else
    ClsName := '<nil>';

  { Case 1: TStrings list properties (Items.Strings_UTF7, Lines.Strings_UTF7,
    Items.WideStrings_UTF7, etc.) }
  if (Instance is TStrings) and
     ((LowerName = 'strings_utf7') or (LowerName = 'widestrings_utf7')) then
  begin
    {$IFDEF LCL}
    if (Reader.Driver is TCompatLRSObjectReader) and
       (Reader.NextValue = vaList) then
    begin
      StringsObj := TStrings(Instance);
      StringsObj.BeginUpdate;
      try
        StringsObj.Clear;
        Reader.ReadListBegin;
        while not Reader.EndOfList do
        begin
          RawVal := AnsiString(Reader.ReadString);
          StringsObj.Add(string(DecodeUTF7ToUTF8(RawVal)));
        end;
        Reader.ReadListEnd;
      finally
        StringsObj.EndUpdate;
      end;
      { We already consumed the vaList from the driver; suppress the driver's
        follow-up SkipValue call inside TReader.HandleMissingProperty. }
      TCompatLRSObjectReader(Reader.Driver).SuppressNextSkipValue := True;
      Handled := True;
      Skip := True;
      Inc(FStats.Utf7PropertiesDecoded);
      if Assigned(FForwardTarget) then
        Inc(FForwardTarget.FStats.Utf7PropertiesDecoded);
      AddDiagnostic(Format('UTF7ListDecoded: %s.%s (%d items)',
        [ClsName, PropName, StringsObj.Count]));
      Result := True;
      Exit;
    end;
    {$ENDIF}
    { Fallback for non-TCompatLRSObjectReader drivers: skip cleanly without crash }
    Handled := True;
    Skip := True;
    Inc(FStats.SkippedProperties);
    if Assigned(FForwardTarget) then
      Inc(FForwardTarget.FStats.SkippedProperties);
    AddDiagnostic(Format('UTF7ListSkipped(PlainDriver): %s.%s', [ClsName, PropName]));
    Result := True;
    Exit;
  end;

  { Case 2: Scalar string properties (<PropName>_UTF7 -> <PropName>), e.g.
    Caption_UTF7, Text_UTF7, Hint_UTF7, Filter_UTF7, Title_UTF7, etc. }
  BaseName := Copy(PropName, 1, Length(PropName) - Length(UTF7_SUFFIX));
  if Instance <> nil then
    PropInfo := GetPropInfo(Instance.ClassInfo, BaseName)
  else
    PropInfo := nil;

  NextVal := Reader.NextValue;
  if (PropInfo <> nil) and
     (PropInfo^.PropType^.Kind in [tkAString, tkString, tkLString, tkWString, tkUString]) and
     (NextVal in [vaString, vaLString, vaUTF8String, vaWString, vaUString]) then
  begin
    RawVal := AnsiString(Reader.ReadString);
    DecodedUni := DecodeUTF7ToUnicode(RawVal);
    DecodedUTF8 := UTF8Encode(DecodedUni);

    case PropInfo^.PropType^.Kind of
      tkWString:
        SetWideStrProp(Instance, PropInfo, WideString(DecodedUni));
      tkUString:
        SetUnicodeStrProp(Instance, PropInfo, DecodedUni);
    else
      SetStrProp(Instance, PropInfo, string(DecodedUTF8));
    end;

    { Important FPC TReader contract: by mutating PropName -> BaseName with
      Handled=True and Skip=False, TReader resolves PropInfo (non-nil) and
      exits ReadProperty cleanly WITHOUT calling FDriver.SkipValue on the
      next token and WITHOUT calling ReadPropValue a second time! }
    PropName := BaseName;
    Handled := True;
    Skip := False;
    Inc(FStats.Utf7PropertiesDecoded);
    if Assigned(FForwardTarget) then
      Inc(FForwardTarget.FStats.Utf7PropertiesDecoded);
    AddDiagnostic(Format('UTF7Decoded: %s.%s_UTF7 -> %s', [ClsName, BaseName, BaseName]));
    Result := True;
    Exit;
  end;

  { Unknown *_UTF7 property with no matching published base property: skip safely }
  Handled := True;
  Skip := True;
  Inc(FStats.SkippedProperties);
  if Assigned(FForwardTarget) then
    Inc(FForwardTarget.FStats.SkippedProperties);
  AddDiagnostic(Format('UTF7Skipped: %s.%s', [ClsName, PropName]));
  Result := True;
end;

procedure TFormReaderCompat.HandlePropertyNotFound(Reader: TReader;
  Instance: TPersistent; var PropName: string; IsPath: Boolean;
  var Handled, Skip: Boolean);
var
  ClsName: string;
begin
  { 1. Handle TntUnicode *_UTF7 properties first (before any generic skipper) }
  if (not IsPath) and TryHandleUtf7Property(Reader, Instance, PropName, Handled, Skip) then
    Exit;

  { 2. Chain to any pre-existing handler (e.g., LCL's PropertiesToSkip) }
  if Assigned(FPrevOnPropertyNotFound) then
  begin
    FPrevOnPropertyNotFound(Reader, Instance, PropName, IsPath, Handled, Skip);
    if Handled or Skip then
    begin
      if Instance <> nil then ClsName := Instance.ClassName else ClsName := '<nil>';
      Inc(FStats.SkippedProperties);
      if Assigned(FForwardTarget) then
        Inc(FForwardTarget.FStats.SkippedProperties);
      AddDiagnostic(Format('Skipped(PrevHandler): %s.%s', [ClsName, PropName]));
      Exit;
    end;
  end;

  { 3. Check our Delphi 7 VCL compatibility table }
  if IsKnownLegacyDelphiProperty(Instance, PropName) then
  begin
    if Instance <> nil then ClsName := Instance.ClassName else ClsName := '<nil>';
    Handled := True;
    Skip := True;
    Inc(FStats.SkippedProperties);
    if Assigned(FForwardTarget) then
      Inc(FForwardTarget.FStats.SkippedProperties);
    AddDiagnostic(Format('Skipped(LegacyVCL): %s.%s', [ClsName, PropName]));
    Exit;
  end;
end;

procedure TFormReaderCompat.HandleError(Reader: TReader;
  const Message: string; var Handled: Boolean);
begin
  if Assigned(FPrevOnError) then
    FPrevOnError(Reader, Message, Handled);
  if Handled then
    Exit;

  if FIgnoreUnknownErrors then
  begin
    Handled := True;
    Inc(FStats.RecoveredErrors);
    if Assigned(FForwardTarget) then
      Inc(FForwardTarget.FStats.RecoveredErrors);
    AddDiagnostic('RecoveredError: ' + Message);
  end;
end;

procedure TFormReaderCompat.HandleFindComponentClass(Reader: TReader;
  const AClassName: string; var ComponentClass: TComponentClass);
var
  RegClass: TPersistentClass;
  Mapped: TComponentClass;
begin
  if Assigned(FPrevOnFindComponentClass) then
    FPrevOnFindComponentClass(Reader, AClassName, ComponentClass);
  if ComponentClass <> nil then
    Exit;

  { Never remap a class that is genuinely registered (e.g., TTntListBox). }
  if AClassName <> '' then
  begin
    RegClass := Classes.GetClass(AClassName);
    if (RegClass <> nil) and RegClass.InheritsFrom(TComponent) then
    begin
      ComponentClass := TComponentClass(RegClass);
      Exit;
    end;
  end;

  Mapped := ResolveCompatComponentClass(AClassName);
  if Mapped <> nil then
  begin
    ComponentClass := Mapped;
    RecordClassMapped(AClassName, Mapped.ClassName);
  end;
end;

{$IFDEF LCL}
{ =============================================================================
  TCompatLRSObjectReader
  ============================================================================= }

procedure TCompatLRSObjectReader.EnsureHookAttached;
var
  ExistingData: Pointer;
begin
  if FAttached or (Reader = nil) then
    Exit;
  ExistingData := TMethod(Reader.OnPropertyNotFound).Data;
  if (ExistingData <> nil) and (TObject(ExistingData) is TFormReaderCompat) then
  begin
    { Caller already attached an explicit TFormReaderCompat; avoid double-hooking }
    FActiveHook := TFormReaderCompat(ExistingData);
    FAttached := True;
    Exit;
  end;
  FOwnedHook := TFormReaderCompat.Create;
  if Assigned(GDefaultCompat) then
  begin
    FOwnedHook.IgnoreUnknownErrors := GDefaultCompat.IgnoreUnknownErrors;
    FOwnedHook.RecordDiagnostics := GDefaultCompat.RecordDiagnostics;
    FOwnedHook.ForwardTarget := GDefaultCompat;
  end;
  FOwnedHook.Attach(Reader);
  FActiveHook := FOwnedHook;
  FAttached := True;
end;

destructor TCompatLRSObjectReader.Destroy;
begin
  FActiveHook := nil;
  FreeAndNil(FOwnedHook);
  inherited Destroy;
end;

procedure TCompatLRSObjectReader.BeginRootComponent;
begin
  EnsureHookAttached;
  inherited BeginRootComponent;
end;

procedure TCompatLRSObjectReader.BeginComponent(var Flags: TFilerFlags;
  var AChildPos: Integer; var CompClassName, CompName: String);
var
  Mapped: TComponentClass;
  OrigName: string;
begin
  EnsureHookAttached;
  inherited BeginComponent(Flags, AChildPos, CompClassName, CompName);
  if (CompClassName <> '') and (Classes.GetClass(CompClassName) = nil) then
  begin
    Mapped := ResolveCompatComponentClass(CompClassName);
    if Mapped <> nil then
    begin
      OrigName := CompClassName;
      CompClassName := Mapped.ClassName;
      if Assigned(FActiveHook) then
        FActiveHook.RecordClassMapped(OrigName, CompClassName);
    end;
  end;
end;

procedure TCompatLRSObjectReader.SkipValue;
begin
  if FSuppressNextSkipValue then
  begin
    FSuppressNextSkipValue := False;
    Exit;
  end;
  inherited SkipValue;
end;
{$ENDIF}

{ =============================================================================
  Global Registration & Install / Uninstall
  ============================================================================= }

procedure RegisterCompatFormClasses;
begin
{$IFDEF LCL}
  Classes.RegisterClasses([
    TForm,
    TGroupBox, TEdit, TTrackBar, TCheckBox, TListBox, TComboBox,
    TPopupMenu, TMainMenu, TMenuItem,
    TSaveDialog, TOpenDialog, TFindDialog, TReplaceDialog,
    TStringGrid, TPanel, TButton, TBitBtn, TLabel, TSplitter,
    TToolBar, TToolButton, TSpeedButton, TMemo,
    TActionList, TAction, TImageList,
    TImage, TBevel, TPageControl, TTabSheet, TProgressBar,
    TStaticText, TScrollBox, TStatusBar, TTreeView, TListView,
    TRadioButton,
    TApplicationProperties,
    TApplicationEvents
  ]);
{$ENDIF}
end;

procedure RegisterLegacyPropertiesToSkip;
begin
{$IFDEF LCL}
  if PropertiesToSkip = nil then
    Exit;

  { Missing from Lazarus 3.8 LCL's built-in table (confirmed on Cossacks 3 DFMs) }
  RegisterPropertyToSkip(TMenu, 'AutoHotkeys', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TPopupMenu, 'AutoHotkeys', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TMainMenu, 'AutoHotkeys', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TMenuItem, 'AutoHotkeys', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TCustomListBox, 'BevelKind', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TCustomListBox, 'BevelInner', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TCustomListBox, 'BevelOuter', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TCustomListBox, 'BevelEdges', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TCustomListBox, 'BevelWidth', 'Delphi 7 VCL compatibility property', '');

  { Defensive registrations (idempotent in TPropertiesToSkip.Add) }
  RegisterPropertyToSkip(TForm, 'OldCreateOrder', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TForm, 'TextHeight', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TForm, 'Scaled', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TForm, 'TransparentColorValue', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TForm, 'PrintScale', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TControl, 'Ctl3D', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TControl, 'ParentCtl3D', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TControl, 'DesignSize', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TCustomTrackBar, 'ThumbLength', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TCustomTrackBar, 'SliderVisible', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TCustomEdit, 'BevelInner', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TCustomEdit, 'BevelOuter', 'Delphi 7 VCL compatibility property', '');
  RegisterPropertyToSkip(TCustomEdit, 'BevelKind', 'Delphi 7 VCL compatibility property', '');
{$ENDIF}
end;

procedure InstallLCLFormCompat(AIgnoreUnknownErrors: Boolean;
  ARecordDiagnostics: Boolean);
begin
  if GDefaultCompat = nil then
    GDefaultCompat := TFormReaderCompat.Create;
  GDefaultCompat.IgnoreUnknownErrors := AIgnoreUnknownErrors;
  GDefaultCompat.RecordDiagnostics := ARecordDiagnostics;

  RegisterCompatFormClasses;
  RegisterLegacyPropertiesToSkip;

{$IFDEF LCL}
  if not GInstalled then
  begin
    GPrevLRSObjectReaderClass := LRSObjectReaderClass;
    LRSObjectReaderClass := TCompatLRSObjectReader;
    GInstalled := True;
  end;
{$ELSE}
  GInstalled := True;
{$ENDIF}
end;

procedure UninstallLCLFormCompat;
begin
  if not GInstalled then
    Exit;
{$IFDEF LCL}
  if GPrevLRSObjectReaderClass <> nil then
    LRSObjectReaderClass := GPrevLRSObjectReaderClass
  else
    LRSObjectReaderClass := TLRSObjectReader;
  GPrevLRSObjectReaderClass := nil;
{$ENDIF}
  GInstalled := False;
end;

function IsLCLFormCompatInstalled: Boolean;
begin
  Result := GInstalled;
end;

function DefaultFormReaderCompat: TFormReaderCompat;
begin
  if GDefaultCompat = nil then
    GDefaultCompat := TFormReaderCompat.Create;
  Result := GDefaultCompat;
end;

{$IFDEF LCL}
type
  TMethodStubHelper = class(TObject)
    procedure DoFindMethod(Reader: TReader; const MethodName: string;
      var Address: Pointer; var Error: Boolean);
  end;

procedure TMethodStubHelper.DoFindMethod(Reader: TReader;
  const MethodName: string; var Address: Pointer; var Error: Boolean);
begin
  Address := nil;
  Error := False;
end;

function LoadDFMTextIntoComponent(const DFMText: string; Root: TComponent;
  Compat: TFormReaderCompat; IgnoreMissingMethods: Boolean): Boolean;
var
  TxtStream, BinStream: TMemoryStream;
  Reader: TReader;
  DestroyDriver: Boolean;
  LocalCompat: TFormReaderCompat;
  MethodStub: TMethodStubHelper;
  RawBytes: AnsiString;
begin
  Result := False;
  if Root = nil then
    Exit;

  TxtStream := TMemoryStream.Create;
  BinStream := TMemoryStream.Create;
  LocalCompat := nil;
  MethodStub := nil;
  try
    RawBytes := AnsiString(DFMText);
    if Length(RawBytes) > 0 then
      TxtStream.WriteBuffer(RawBytes[1], Length(RawBytes));
    TxtStream.Position := 0;

    LRSObjectTextToBinary(TxtStream, BinStream);
    BinStream.Position := 0;

    DestroyDriver := False;
    Reader := CreateLRSReader(BinStream, DestroyDriver);
    try
      if Compat <> nil then
        Compat.Attach(Reader)
      else if not GInstalled then
      begin
        LocalCompat := TFormReaderCompat.Create;
        LocalCompat.Attach(Reader);
      end;

      if IgnoreMissingMethods then
      begin
        MethodStub := TMethodStubHelper.Create;
        Reader.OnFindMethod := MethodStub.DoFindMethod;
      end;

      Reader.ReadRootComponent(Root);
      Result := True;
    finally
      if Compat <> nil then
        Compat.Detach;
      FreeAndNil(LocalCompat);
      FreeAndNil(MethodStub);
      Reader.Free;
    end;
  finally
    BinStream.Free;
    TxtStream.Free;
  end;
end;

function LoadDFMFileIntoComponent(const FileName: string; Root: TComponent;
  Compat: TFormReaderCompat; IgnoreMissingMethods: Boolean): Boolean;
var
  FS: TFileStream;
  Buf: AnsiString;
begin
  FS := TFileStream.Create(FileName, fmOpenRead or fmShareDenyWrite);
  try
    SetLength(Buf, FS.Size);
    if FS.Size > 0 then
      FS.ReadBuffer(Buf[1], FS.Size);
  finally
    FS.Free;
  end;
  Result := LoadDFMTextIntoComponent(string(Buf), Root, Compat, IgnoreMissingMethods);
end;
{$ENDIF}

{ =============================================================================
  Self-Test
  ============================================================================= }

function RunLCLFormCompatSelfTest(out Report: string): Boolean;
var
  Log: TStringList;
  Failed: Integer;

  procedure Check(Cond: Boolean; const Name, Detail: string);
  begin
    if Cond then
      Log.Add('[PASS] ' + Name)
    else
    begin
      Inc(Failed);
      Log.Add('[FAIL] ' + Name + ' :: ' + Detail);
    end;
  end;

  procedure TestUTF7;
  var
    Uni: UnicodeString;
    Enc: AnsiString;
    DecU: UnicodeString;
    Dec8: UTF8String;
  begin
    { 1. Plain ASCII passthrough }
    Check(DecodeUTF7ToUnicode('Hello World 123') = 'Hello World 123',
      'UTF7.ASCII', 'Plain ASCII mismatch');

    { 2. Literal plus '+-' }
    Check(DecodeUTF7ToUnicode('A+-B+-') = 'A+B+',
      'UTF7.LiteralPlus', 'Literal +- decode failed');

    { 3. Cyrillic UTF-7 ('Kozaky 3' = U+041A U+043E U+0437 U+0430 U+043A U+0438 ' 3') }
    Uni := WideChar($041A) + WideChar($043E) + WideChar($0437) +
           WideChar($0430) + WideChar($043A) + WideChar($0438) + ' 3';
    Enc := EncodeUnicodeToUTF7(Uni);
    DecU := DecodeUTF7ToUnicode(Enc);
    Check(DecU = Uni, 'UTF7.CyrillicRoundTrip',
      'Encoded=' + string(Enc));

    { 4. Known RFC 2152 vectors: '+AOk-' = U+00E9 ('é'), implicit terminator 'Caf+AOk!' }
    Check(DecodeUTF7ToUnicode('Caf+AOk!') = ('Caf' + WideChar($00E9) + '!'),
      'UTF7.ImplicitTerminator', 'Failed implicit non-base64 terminator');

    { 5. UTF-8 conversion matches UTF8Encode }
    Dec8 := DecodeUTF7ToUTF8(Enc);
    Check(Dec8 = UTF8Encode(Uni), 'UTF7.UTF8Output', 'UTF-8 output mismatch');

    { 6. UTF-16 surrogate pair round-trip (U+1D11E = D834 DD1E) }
    Uni := WideChar($D834) + WideChar($DD1E);
    Enc := EncodeUnicodeToUTF7(Uni);
    Check(DecodeUTF7ToUnicode(Enc) = Uni, 'UTF7.SurrogatePair',
      'Surrogate pair round-trip failed');

    { 7. Unterminated '+' resilience }
    Check(DecodeUTF7ToUnicode('Test+') = 'Test+',
      'UTF7.TrailingPlus', 'Trailing + not preserved');
  end;

{$IFDEF LCL}
  procedure TestDFMCompat;
  var
    WasInstalled: Boolean;
    Form: TForm;
    Compat: TFormReaderCompat;
    CaptionCyr, HintCyr, TextCyr, Item1Cyr, Item2Cyr: UnicodeString;
    CaptionUTF7, HintUTF7, TextUTF7, Item1UTF7, Item2UTF7: AnsiString;
    DFM: string;
    Lbl: TCustomLabel;
    Btn: TButton;
    Edt: TCustomEdit;
    Lb: TCustomListBox;
    Pnl: TPanel;
    Pm: TPopupMenu;
    Tb: TTrackBar;
    AppEv: TComponent;
    Ok: Boolean;
    HasRegisteredTntListBox: Boolean;
  begin
    WasInstalled := IsLCLFormCompatInstalled;
    InstallLCLFormCompat(False, True);
    try
      CaptionCyr := WideChar($041A) + WideChar($043E) + WideChar($0437) +
                    WideChar($0430) + WideChar($043A) + WideChar($0438); // Ukrainian 'Kozaky'
      HintCyr    := WideChar($041F) + WideChar($0456) + WideChar($0434) +
                    WideChar($043A) + WideChar($0430) + WideChar($0437) +
                    WideChar($043A) + WideChar($0430);                   // Ukrainian 'Pidkazka' (Hint)
      TextCyr    := WideChar($041F) + WideChar($0440) + WideChar($043E) +
                    WideChar($0444) + WideChar($0456) + WideChar($043B) +
                    WideChar($044C);                                     // Ukrainian 'Profil' (Profile)
      Item1Cyr   := WideChar($0423) + WideChar($043A) + WideChar($0440); // Ukrainian 'Ukr'
      Item2Cyr   := WideChar($041F) + WideChar($0440) + WideChar($0438) +
                    WideChar($0432) + WideChar($0456) + WideChar($0442); // Ukrainian 'Pryvit' (Hello)

      CaptionUTF7 := EncodeUnicodeToUTF7(CaptionCyr);
      HintUTF7    := EncodeUnicodeToUTF7(HintCyr);
      TextUTF7    := EncodeUnicodeToUTF7(TextCyr);
      Item1UTF7   := EncodeUnicodeToUTF7(Item1Cyr);
      Item2UTF7   := EncodeUnicodeToUTF7(Item2Cyr);

      DFM :=
        'object TestForm: TForm' + LineEnding +
        '  Left = 100' + LineEnding +
        '  Top = 100' + LineEnding +
        '  ClientHeight = 240' + LineEnding +
        '  ClientWidth = 320' + LineEnding +
        '  Ctl3D = True' + LineEnding +
        '  ParentCtl3D = False' + LineEnding +
        '  OldCreateOrder = False' + LineEnding +
        '  PixelsPerInch = 96' + LineEnding +
        '  TextHeight = 13' + LineEnding +
        '  object PnlMain: TPanel' + LineEnding +
        '    Left = 0' + LineEnding +
        '    Top = 0' + LineEnding +
        '    Width = 320' + LineEnding +
        '    Height = 240' + LineEnding +
        '    DesignSize = (' + LineEnding +
        '      320' + LineEnding +
        '      240)' + LineEnding +
        '    object LblTitle: TTntLabel' + LineEnding +
        '      Left = 8' + LineEnding +
        '      Top = 8' + LineEnding +
        '      Caption = ''Fallback''' + LineEnding +
        '      Caption_UTF7 = ''' + string(CaptionUTF7) + '''' + LineEnding +
        '    end' + LineEnding +
        '    object BtnGo: TTntButton' + LineEnding +
        '      Left = 8' + LineEnding +
        '      Top = 32' + LineEnding +
        '      Caption = ''Go''' + LineEnding +
        '      Hint_UTF7 = ''' + string(HintUTF7) + '''' + LineEnding +
        '    end' + LineEnding +
        '    object EdtProfile: TTntEdit' + LineEnding +
        '      Left = 8' + LineEnding +
        '      Top = 64' + LineEnding +
        '      BevelInner = bvNone' + LineEnding +
        '      BevelOuter = bvNone' + LineEnding +
        '      Text = ''Ascii''' + LineEnding +
        '      Text_UTF7 = ''' + string(TextUTF7) + '''' + LineEnding +
        '    end' + LineEnding +
        '    object LbItems: TTntListBox' + LineEnding +
        '      Left = 8' + LineEnding +
        '      Top = 96' + LineEnding +
        '      Width = 140' + LineEnding +
        '      Height = 80' + LineEnding +
        '      BevelKind = bkFlat' + LineEnding +
        '      Items.Strings_UTF7 = (' + LineEnding +
        '        ''' + string(Item1UTF7) + '''' + LineEnding +
        '        ''' + string(Item2UTF7) + ''')' + LineEnding +
        '    end' + LineEnding +
        '    object TbSlide: TTrackBar' + LineEnding +
        '      Left = 160' + LineEnding +
        '      Top = 96' + LineEnding +
        '      ThumbLength = 10' + LineEnding +
        '    end' + LineEnding +
        '  end' + LineEnding +
        '  object PmMenu: TPopupMenu' + LineEnding +
        '    AutoHotkeys = maManual' + LineEnding +
        '    Left = 16' + LineEnding +
        '    Top = 16' + LineEnding +
        '  end' + LineEnding +
        '  object AppEv: TApplicationEvents' + LineEnding +
        '    Left = 48' + LineEnding +
        '    Top = 16' + LineEnding +
        '  end' + LineEnding +
        'end' + LineEnding;

      Compat := TFormReaderCompat.Create;
      Compat.RecordDiagnostics := True;
      Form := TForm.CreateNew(nil);
      try
        Ok := False;
        try
          Ok := LoadDFMTextIntoComponent(DFM, Form, Compat, True);
        except
          on E: Exception do
          begin
            Check(False, 'DFM.LoadSynthetic', E.ClassName + ': ' + E.Message);
            Exit;
          end;
        end;
        Check(Ok, 'DFM.LoadSynthetic', 'LoadDFMTextIntoComponent returned False');

        Pnl := Form.FindComponent('PnlMain') as TPanel;
        Lbl := Form.FindComponent('LblTitle') as TCustomLabel;
        Btn := Form.FindComponent('BtnGo') as TButton;
        Edt := Form.FindComponent('EdtProfile') as TCustomEdit;
        Lb  := Form.FindComponent('LbItems') as TCustomListBox;
        Tb  := Form.FindComponent('TbSlide') as TTrackBar;
        Pm  := Form.FindComponent('PmMenu') as TPopupMenu;
        AppEv := Form.FindComponent('AppEv');
        HasRegisteredTntListBox := Classes.GetClass('TTntListBox') <> nil;

        Check((Pnl <> nil) and (Lbl <> nil) and (Btn <> nil) and
              (Edt <> nil) and (Lb <> nil) and (Tb <> nil) and
              (Pm <> nil) and (AppEv <> nil),
          'DFM.ComponentsResolved', 'One or more components missing after load');

        if Lbl <> nil then
          Check(UTF8String(Lbl.Caption) = UTF8Encode(CaptionCyr),
            'DFM.Caption_UTF7', 'Got=' + Lbl.Caption);
        if Btn <> nil then
          Check(UTF8String(Btn.Hint) = UTF8Encode(HintCyr),
            'DFM.Hint_UTF7', 'Got=' + Btn.Hint);
        if Edt <> nil then
          Check(UTF8String(Edt.Text) = UTF8Encode(TextCyr),
            'DFM.Text_UTF7', 'Got=' + Edt.Text);
        if Lb <> nil then
          Check((Lb.Items.Count = 2) and
                (UTF8String(Lb.Items[0]) = UTF8Encode(Item1Cyr)) and
                (UTF8String(Lb.Items[1]) = UTF8Encode(Item2Cyr)),
            'DFM.Items.Strings_UTF7', Format('Count=%d', [Lb.Items.Count]));
        Check(Compat.Stats.SkippedProperties >= 8,
          'DFM.SkippedCount', Format('Skipped=%d', [Compat.Stats.SkippedProperties]));
        if HasRegisteredTntListBox then
          Check(Compat.Stats.Utf7PropertiesDecoded >= 3,
            'DFM.Utf7DecodedCount', Format('Decoded=%d', [Compat.Stats.Utf7PropertiesDecoded]))
        else
          Check(Compat.Stats.Utf7PropertiesDecoded = 4,
            'DFM.Utf7DecodedCount', Format('Decoded=%d', [Compat.Stats.Utf7PropertiesDecoded]));
      finally
        Form.Free;
        Compat.Free;
      end;
    finally
      if not WasInstalled then
        UninstallLCLFormCompat;
    end;
  end;
{$ENDIF}

begin
  Log := TStringList.Create;
  Failed := 0;
  try
    TestUTF7;
{$IFDEF LCL}
    TestDFMCompat;
{$ENDIF}
    Log.Add(Format('Summary: %d failures', [Failed]));
    Report := Log.Text;
    Result := (Failed = 0);
  finally
    Log.Free;
  end;
end;

function RunLCLFormCompatSelfTest: Boolean;
var
  Dummy: string;
begin
  Result := RunLCLFormCompatSelfTest(Dummy);
end;

finalization
  UninstallLCLFormCompat;
  FreeAndNil(GDefaultCompat);

end.
