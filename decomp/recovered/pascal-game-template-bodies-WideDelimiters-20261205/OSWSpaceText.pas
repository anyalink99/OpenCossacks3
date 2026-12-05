unit OSWSpaceText;

{ Source revision (WideDelimiters) of four accepted rows of the real unit OSWSpaceText of the OSW fork of GLScene's
  GLSpaceText (TypeInfo 0x53EA48 of TOSWSpaceText names the unit; IDR OSWSpaceText):
  * the wide-text line breaker 0x53F3DC (game-template-bodies-129-20261123, `GB0053F3DC.TX.sub_0053F3DC`), a static
    method of TOSWSpaceText: it inserts the break character where the accumulated glyph widths (plus the character
    spacing at 0xF0) reach the maximum width, preferring the last position after a delimiter;
  * GLScene's TFontManager.NotifyClients 0x5411A4 (game-template-bodies-89-20261123, IDR OSWSpaceText.sub_005411A4):
    the font manager message to every client of a font entry, through their DefaultHandler (the fork's choice where
    GLScene calls Dispatch); it reads vFontManagerMsgID;
  * the unit finalization 0x5413BC (game-template-bodies-143-20261123) and initialization 0x5413FC
    (game-template-bodies-87-20261123), IDR OSWSpaceText.Finalization / OSWSpaceText.Initialization.

  The delimiter set 0x8F613C is an initialized WideString variable (`WordDelimiters`, identifier not evidenced; value,
  type and placement proved by the compile, owner decision Q-DATA9-1). DCC32 emits its literal in the code section at
  the declaration point - natively 0x53F394, between the ANSI line breaker 0x53F200 (round 78, not revised here) and
  the wide one - and its InitWideStrings table before the unit finalization (natively 0x5413B0); the initialization
  passes the table to System.@InitWideStrings, the finalization releases the variable after GLScene's
  ReleaseFontManager. GLScene's initialization registers the font manager message and the space text class; the
  fork's message name is 'Font Manager Message'.

  Types (in their native order): the enumerations and records of the OSWSpaceText revision (TFontManager.Destroy),
  then TOSWSpaceText (VMT 0x53E96C, InstanceSize 0x100, parent TOSWSceneObject) with the field layout of the
  accepted declaration of round 329 (GB0053F6E0_W8A, TOSWSpaceText.BuildList: GLScene TGLSpaceText names, OSW
  additions; the modulate colour is a 16-byte TVector, GLScene's TColorVector). Its class reference in
  RegisterClass binds under its real name (vmt-real-name-v1: name, InstanceSize and parent name compared). TFontManager
  (VMT 0x53EBF8, InstanceSize 0x14, parent TList) as in the OSWSpaceText revision.

  Boundaries (placeholders bound to the native bodies, owner decision V1; targets.json): the wide-character width
  0x53F620 (TOSWSpaceText), the wide substring position 0x53E000 (IDR places it in the preceding segment;
  no unit evidence: declared here as a placeholder) and ReleaseFontManager 0x53EC38 (IDR
  OSWSpaceText.sub_0053EC38). }

interface

uses
  Windows, Messages, Classes, Graphics, OSWVectorTypes, OSWContext, OSWPersistentClasses, OSWScene;

type
  TSpaceTextCharRange = (stcrAlphaNum, stcrNumbers, stcrAll, stcrUnicode);
  TOSWTextHorzAdjust = (haLeft, haCenter, haRight);
  TOSWTextVertAdjust = (vaTop, vaCenter, vaBottom);

  TOSWTextAdjust = class(TPersistent)
  private
    FHorz: TOSWTextHorzAdjust;               { 04 }
    FVert: TOSWTextVertAdjust;               { 05 }
    FOnChange: TNotifyEvent;                 { 08 }
  end;

  PFontEntry = ^TFontEntry;
  TFontEntry = record
    Name: string;                            { 00 }
    FVirtualHandle: TOSWVirtualHandle;       { 04 }
    Charset: Byte;                           { 08 }
    Extrusion: Single;                       { 0C }
    Size: Single;                            { 10 }
    RefCount: Integer;                       { 14 }
    allowedDeviation: Single;                { 18 }
    firstChar, lastChar: Integer;            { 1C, 20 }
    glyphMetrics: array of TGlyphMetricsFloat; { 24 }
    FListHandles: TPersistentObjectList;     { 28 }
    FClients: TList;                         { 2C }
  end;

  TOSWSpaceText = class(TOSWSceneObject)
  private
    FFont: TFont;                            { A8 }
    FText: string;                           { AC }
    FWideText: WideString;                   { B0 }
    FExtrusion: Single;                      { B4 }
    FAllowedDeviation: Single;               { B8 }
    FCharacterRange: TSpaceTextCharRange;    { BC }
    FFirstChar: Integer;                     { C0 }
    FLastChar: Integer;                      { C4 }
    FAdjust: TOSWTextAdjust;                 { C8 }
    FAspectRatio: Single;                    { CC }
    FRollAngle: Single;                      { D0 }
    FTextHeight: Single;                     { D4 }
    FModulateColor: TVector;                 { D8 }
    FScreenAligned: Boolean;                 { E8 }
    FFontChanged: Boolean;                   { E9 }
    FGlyphFont: PFontEntry;                  { EC }
    FCharSpacing: Single;                    { F0 }
    FLineSpacing: Single;                    { F4 }
    FOffsetY: Single;                        { F8 }
    FOffsetX: Single;                        { FC }
  protected
    function dep_0053F620(C: WideChar): Single;   { width of a wide character }
  public
    procedure sub_0053F3DC(const S: WideString; Brk: WideChar; MaxW: Single; var Res: WideString);
  end;

  { GLScene's font cache (VMT 0x53EBF8, InstanceSize 0x14, parent TList): FCurrentBase at 0x10. }
  TFontManager = class(TList)
  private
    FCurrentBase: Integer;                   { 10 }
  public
    procedure NotifyClients(Clients: TList);
  end;

implementation

type
  TWideCharArray = array[0..100000000] of WideChar;
  PWideCharArray = ^TWideCharArray;

const
  cFontManagerMsg = 'Font Manager Message';

var
  vFontManagerMsgID: Cardinal;

function TOSWSpaceText.dep_0053F620(C: WideChar): Single; begin Result := 0; end;
function dep_0053E000(const SubStr, S: WideString): Integer; begin Result := 0; end;
procedure dep_0053EC38; begin end;

{ Sends the font manager message to every client of a font entry (their DefaultHandler). }
procedure TFontManager.NotifyClients(Clients: TList);
var
  I: Integer;
  Msg: TMessage;
begin
  Msg.Msg := vFontManagerMsgID;
  for I := 0 to Clients.Count - 1 do
    TObject(Clients[I]).DefaultHandler(Msg);
end;

var
  { identifier not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1).
    The characters after which a line may be broken. }
  WordDelimiters: WideString = ' .,'#9':;<>?/\|+-*~`''"{}[]()!@#$%^&';

procedure TOSWSpaceText.sub_0053F3DC(const S: WideString; Brk: WideChar; MaxW: Single; var Res: WideString);
var Start, P, Q: PWideChar; W, CW: Single; SaveI: Integer; Sep: Boolean;
  I, J: Integer; Last: PWideCharArray;
begin
  SetLength(Res, Length(S) * 2);
  Start := PWideChar(Res);
  P := Start;
  Last := nil;
  Q := nil;
  I := 1;
  SaveI := 1;
  W := 0;
  while I <= Length(S) do
  begin
    if S[I] = Brk then
    begin
      P^ := Brk;
      Inc(P);
      Last := nil;
      Q := nil;
      W := 0;
      Inc(I);
      Continue;
    end;
    Sep := dep_0053E000(S[I], WordDelimiters) > 0;
    if Sep then Last := nil;
    CW := dep_0053F620(S[I]);
    if CW <= 0 then
    begin
      Inc(I);
      Continue;
    end;
    W := W + CW + FCharSpacing;
    if W >= MaxW then
    begin
      if PWideChar(Last) = Q then
      begin
        P^ := Brk;
        Inc(P);
        Last := nil;
      end
      else if Last <> nil then
      begin
        for J := (Integer(P) - Integer(Last)) div 2 downto 1 do
          Last^[J] := Last^[J - 1];
        Last^[0] := Brk;
        P := PWideChar(Last);
        I := SaveI;
        Inc(P);
      end
      else
      begin
        P^ := Brk;
        Inc(P);
      end;
      Q := PWideChar(Last);
      W := 0;
    end;
    if not Sep and (Last = nil) then
    begin
      Last := PWideCharArray(P);
      SaveI := I;
      if Q = nil then Q := PWideChar(Last);
    end;
    P^ := S[I];
    Inc(P);
    Inc(I);
  end;
  SetLength(Res, (Integer(P) - Integer(Start)) div 2);
end;

initialization
  vFontManagerMsgID := RegisterWindowMessage(cFontManagerMsg);
  RegisterClass(TOSWSpaceText);

finalization
  dep_0053EC38;

end.
