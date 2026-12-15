unit XWideFont;

interface

uses Classes, OSWSpaceText, Graphics, OSWSerializer, SysUtils;

type

  TXWideFontItem = class;

  TXWideFontCollection = class;

  TXWideFontItem = class(TCollectionItem) // @size $5C
  public
    FFontCharset: TFontCharset; // @offset $0C
    FFontName: TFontName; // @offset $10
    FFontStyle: TFontStyles; // @offset $14
    FExtrusion: Single; // @offset $18
    FAllowedDeviation: Single; // @offset $1C
    FCharacterRange: TSpaceTextCharRange; // @offset $20
    FCharacterRangeFirst: Integer; // @offset $24
    FCharacterRangeLast: Integer; // @offset $28
    FAdjust: TOSWTextAdjust; // @offset $2C
    FAspectRatio: Single; // @offset $30
    FOblique: Single; // @offset $34
    FFontHeight: Single; // @offset $38
    FHSpace: Single; // @offset $3C
    FVSpace: Single; // @offset $40
    FXOffset: Single; // @offset $44
    FYOffset: Single; // @offset $48
    FID: AnsiString; // @offset $4C
    FFontFile: AnsiString; // @offset $50
    FTextRenderer: TOSWSpaceText2D; // @offset $54
    FChanged: Boolean; // @offset $58
    function GetFont: TOSWSpaceText2D; // @addr $5A4E78
    destructor Destroy; override; // @addr $5A5124
    procedure Assign(Source: TPersistent); override; // @addr $5A4F9C
    constructor Create(Collection: TCollection); override; // @addr $5A5048
    procedure LoadFromStruct(Parser: TOSWParserStruct); // @addr $5A5154
    procedure SaveToStuct(Node: TOSWParserStruct); // @unbound
    function GetFontCollection: TXWideFontCollection; // @addr $5A5784
    procedure SetAdjust(Value: TOSWTextAdjust); // @addr $5A4E6C
    procedure SetFontFile(const Value: AnsiString); // @addr $5A5788
  published
    property FontCharset: TFontCharset read FFontCharset write FFontCharset;
    property FontName: TFontName read FFontName write FFontName;
    property FontFile: AnsiString read FFontFile write SetFontFile;
    property FontStyle: TFontStyles read FFontStyle write FFontStyle;
    property Extrusion: Single read FExtrusion write FExtrusion;
    property AllowedDeviation: Single read FAllowedDeviation write FAllowedDeviation;
    property CharacterRange: TSpaceTextCharRange read FCharacterRange write FCharacterRange;
    property CharacterRangeFirst: Integer read FCharacterRangeFirst write FCharacterRangeFirst;
    property CharacterRangeLast: Integer read FCharacterRangeLast write FCharacterRangeLast;
    property Adjust: TOSWTextAdjust read FAdjust write SetAdjust;
    property AspectRatio: Single read FAspectRatio write FAspectRatio;
    property Oblique: Single read FOblique write FOblique;
    property FontHeight: Single read FFontHeight write FFontHeight;
    property HSpace: Single read FHSpace write FHSpace;
    property VSpace: Single read FVSpace write FVSpace;
    property XOffset: Single read FXOffset write FXOffset;
    property YOffset: Single read FYOffset write FYOffset;
    property ID: AnsiString read FID write FID;
    property Font: TOSWSpaceText2D read GetFont;
    property FontCollection: TXWideFontCollection read GetFontCollection;
  end;

  TXWideFontCollection = class(TCollection) // @size $20
  public
    MinCharCode: Integer; // @offset $18
    MaxCharCode: Integer; // @offset $1C
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5A56C0
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    constructor Create; // @addr $5A55A0
    function GetItemByID(const Name: AnsiString): TXWideFontItem; // @addr $5A566C
    destructor Destroy; override; // @addr $5A55DC
    procedure Assign(Source: TPersistent); override; // @addr $5A5604
    function GetWideFontItem(Index: Integer): TXWideFontItem; // @addr $5A558C
    function AddWideFontItem: TXWideFontItem; // @addr $5A560C
    procedure LoadFromStream(Stream: TStream); // @addr $5A5720
  end;

implementation

uses {$IFNDEF LINUX}Windows, Messages, {$ENDIF}debug, OSWApplicationFileIO;

{$IFNDEF LINUX}
const
  FR_PRIVATE = $10;

function AddFontResourceExA(lpszFilename: PAnsiChar; fl: DWORD; pdv: Pointer): Integer; stdcall;
  external 'gdi32.dll' name 'AddFontResourceExA';
function AddFontMemResourceEx(pbFont: Pointer; cbFont: DWORD; pdv: Pointer;
  pcFonts: PDWORD): THandle; stdcall;
  external 'gdi32.dll' name 'AddFontMemResourceEx';
{$ENDIF}
{ @routine $5A4E6C TXWideFontItem_SetAdjust }
procedure TXWideFontItem.SetAdjust(Value: TOSWTextAdjust);
begin
  FAdjust.Assign(Value);
end;
{ @end $5A4E6C }

{ @routine $5A4E78 TXWideFontItem_GetFont }
function TXWideFontItem.GetFont: TOSWSpaceText2D;
begin
  if FTextRenderer = nil then
  begin
    FTextRenderer := TOSWSpaceText2D.Create(nil);
    FChanged := True;
  end;
  if FChanged then
  begin
    FChanged := False;
    FTextRenderer.SetExtrusion(FExtrusion);
    FTextRenderer.FFont.Charset := FFontCharset;
    FTextRenderer.FFont.Style := FFontStyle;
    FTextRenderer.FFont.Name := FFontName;
    FTextRenderer.SetAllowedDeviation(FAllowedDeviation);
    FTextRenderer.SetCharacterRange(FCharacterRange);
    if (FCharacterRangeFirst < 0) and (GetFontCollection <> nil) then
      FTextRenderer.SetCharacterRangeFirst(GetFontCollection.MinCharCode)
    else if FCharacterRangeFirst < 0 then
      FTextRenderer.SetCharacterRangeFirst(0)
    else
      FTextRenderer.SetCharacterRangeFirst(FCharacterRangeFirst);
    if (FCharacterRangeLast < 0) and (GetFontCollection <> nil) then
      FTextRenderer.SetCharacterRangeLast(GetFontCollection.MaxCharCode)
    else if FCharacterRangeLast < 0 then
      FTextRenderer.SetCharacterRangeLast(255)
    else
      FTextRenderer.SetCharacterRangeLast(FCharacterRangeLast);
    FTextRenderer.SetAspectRatio(FAspectRatio);
    FTextRenderer.SetFontHeight(FFontHeight);
    FTextRenderer.FVSpace := FVSpace;
    FTextRenderer.FHSpace := FHSpace;
    FTextRenderer.SetOblique(FOblique);
    FTextRenderer.SetAdjust(FAdjust);
    FTextRenderer.FCharOffsetX := FXOffset;
    FTextRenderer.FCharOffsetY := FYOffset;
  end;
  Result := FTextRenderer;
end;
{ @end $5A4E78 }

{ @routine $5A4F9C TXWideFontItem_Assign }
procedure TXWideFontItem.Assign(Source: TPersistent);
begin
  if Source is TXWideFontItem then
    with TXWideFontItem(Source) do
    begin
      Self.FFontCharset := FFontCharset;
      Self.FFontName := FFontName;
      Self.FFontStyle := FFontStyle;
      Self.FExtrusion := FExtrusion;
      Self.FAllowedDeviation := FAllowedDeviation;
      Self.FCharacterRange := FCharacterRange;
      Self.FCharacterRangeFirst := FCharacterRangeFirst;
      Self.FCharacterRangeLast := FCharacterRangeLast;
      Self.FAdjust.Assign(FAdjust);
      Self.FAspectRatio := FAspectRatio;
      Self.FOblique := FOblique;
      Self.FFontHeight := FFontHeight;
      Self.FVSpace := FVSpace;
      Self.FHSpace := FHSpace;
      Self.FXOffset := FXOffset;
      Self.FYOffset := FYOffset;
      Self.FID := FID;
      Self.FFontFile := FFontFile;
      Self.FChanged := True;
    end
  else
    inherited Assign(Source);
end;
{ @end $5A4F9C }

{ @routine $5A5048 TXWideFontItem_Create }
constructor TXWideFontItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FFontCharset := 1;
  FFontName := 'Arial';
  FFontStyle := [];
  FExtrusion := 0;
  FAllowedDeviation := 5;
  FCharacterRange := stcrAll;
  FCharacterRangeFirst := 0;
  FCharacterRangeLast := 255;
  FAdjust := TOSWTextAdjust.Create;
  FAdjust.FOnChange := nil;
  FAspectRatio := 0;
  FOblique := 0;
  FFontHeight := 1;
  FVSpace := 1;
  FHSpace := 0;
  FXOffset := 0;
  FYOffset := 0;
  FID := '';
  FFontFile := '';
  FChanged := True;
end;
{ @end $5A5048 }

{ @routine $5A5124 TXWideFontItem_Destroy }
destructor TXWideFontItem.Destroy;
begin
  FreeAndNil(FTextRenderer);
  FAdjust.Free;
  inherited Destroy;
end;
{ @end $5A5124 }

{ @routine $5A5154 TXWideFontItem_LoadFromStruct }
procedure TXWideFontItem.LoadFromStruct(Parser: TOSWParserStruct);
begin
  if Parser <> nil then
  begin
    FFontCharset := Parser.ReadAsInteger('FontCharset', 1);
    FFontName := Parser.ReadAsString('FontName', 'Arial');
    SetFontFile(Parser.ReadAsString('FontFile', ''));
    FFontHeight := Parser.ReadAsSingle('FontHeight', 1);
    FVSpace := Parser.ReadAsSingle('VSpace', 0);
    FHSpace := Parser.ReadAsSingle('HSpace', 0);
    FXOffset := Parser.ReadAsSingle('XOffset', 0);
    FYOffset := Parser.ReadAsSingle('YOffset', 0);
    FFontStyle := [];
    if Parser.ReadAsBoolean('FontStyle.Bold', False) then
      FFontStyle := FFontStyle + [fsBold];
    if Parser.ReadAsBoolean('FontStyle.Italic', False) then
      FFontStyle := FFontStyle + [fsItalic];
    if Parser.ReadAsBoolean('FontStyle.Underline', False) then
      FFontStyle := FFontStyle + [fsUnderline];
    if Parser.ReadAsBoolean('FontStyle.StrikeOut', False) then
      FFontStyle := FFontStyle + [fsStrikeOut];
    FExtrusion := Parser.ReadAsSingle('Extrusion', 0);
    FAllowedDeviation := Parser.ReadAsSingle('AllowedDeviation', 5);
    FCharacterRange := TSpaceTextCharRange(Parser.ReadAsInteger('CharacterRange', Ord(stcrUnicode)));
    FCharacterRangeFirst := Parser.ReadAsInteger('CharacterRangeFirst', 0);
    FCharacterRangeLast := Parser.ReadAsInteger('CharacterRangeLast', 255);
    FAdjust.SetHorz(TOSWTextHorzAdjust(Parser.ReadAsInteger('AdjustH', Ord(haLeft))));
    FAdjust.SetVert(TOSWTextVertAdjust(Parser.ReadAsInteger('AdjustV', Ord(vaTop))));
    FAspectRatio := Parser.ReadAsSingle('AspectRatio', 0);
    FOblique := Parser.ReadAsSingle('Oblique', 0);
    FID := Parser.ReadAsString('ID', '');
    FChanged := True;
  end;
end;
{ @end $5A5154 }

procedure TXWideFontItem.SaveToStuct(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    Node.WriteAsInteger('FontCharset', FFontCharset);
    Node.WriteAsString('FontName', FFontName);
    Node.WriteAsString('FontFile', FFontFile);
    Node.WriteAsSingle('FontHeight', FFontHeight);
    Node.WriteAsSingle('VSpace', FVSpace);
    Node.WriteAsSingle('HSpace', FHSpace);
    Node.WriteAsSingle('XOffset', FXOffset);
    Node.WriteAsSingle('YOffset', FYOffset);
    Node.WriteAsBoolean('FontStyle.Bold', fsBold in FFontStyle);
    Node.WriteAsBoolean('FontStyle.Italic', fsItalic in FFontStyle);
    Node.WriteAsBoolean('FontStyle.Underline', fsUnderline in FFontStyle);
    Node.WriteAsBoolean('FontStyle.StrikeOut', fsStrikeOut in FFontStyle);
    Node.WriteAsSingle('Extrusion', FExtrusion);
    Node.WriteAsSingle('AllowedDeviation', FAllowedDeviation);
    Node.WriteAsInteger('CharacterRange', Ord(FCharacterRange));
    Node.WriteAsInteger('CharacterRangeFirst', FCharacterRangeFirst);
    Node.WriteAsInteger('CharacterRangeLast', FCharacterRangeLast);
    Node.WriteAsInteger('AdjustH', Ord(FAdjust.Horz));
    Node.WriteAsInteger('AdjustV', Ord(FAdjust.Vert));
    Node.WriteAsSingle('AspectRatio', FAspectRatio);
    Node.WriteAsSingle('Oblique', FOblique);
    Node.WriteAsString('ID', FID);
  end;
end;

{ @routine $5A558C TXWideFontCollection_GetWideFontItem }
function TXWideFontCollection.GetWideFontItem(Index: Integer): TXWideFontItem;
begin
  Result := TXWideFontItem(Items[Index]);
end;
{ @end $5A558C }

{ @routine $5A55A0 TXWideFontCollection_Create }
constructor TXWideFontCollection.Create;
begin
  inherited Create(TXWideFontItem);
end;
{ @end $5A55A0 }

{ @routine $5A55DC TXWideFontCollection_Destroy }
destructor TXWideFontCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $5A55DC }

{ @routine $5A5604 TXWideFontCollection_Assign }
procedure TXWideFontCollection.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;
{ @end $5A5604 }

{ @routine $5A560C TXWideFontCollection_AddWideFontItem }
function TXWideFontCollection.AddWideFontItem: TXWideFontItem;
begin
  Result := TXWideFontItem(Add);
  Result.FID := IntToStr(Count - 1);
end;
{ @end $5A560C }

{ @routine $5A566C TXWideFontCollection_GetItemByID }
function TXWideFontCollection.GetItemByID(const Name: AnsiString): TXWideFontItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetWideFontItem(I).FID, Name) then
    begin
      Result := GetWideFontItem(I);
      Break;
    end;
end;
{ @end $5A566C }

{ @routine $5A56C0 TXWideFontCollection_LoadFromFile }
procedure TXWideFontCollection.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $5A56C0 }

{ @routine $5A5720 TXWideFontCollection_LoadFromStream }
procedure TXWideFontCollection.LoadFromStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
begin
  Clear;
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromStream(Stream);
    for I := 0 to Parser.GetCount - 1 do
      AddWideFontItem.LoadFromStruct(Parser.GetSection(I));
  finally
    Parser.Free;
  end;
end;
{ @end $5A5720 }

procedure TXWideFontCollection.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXWideFontCollection.SaveToStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  try
    for I := 0 to Count - 1 do
      GetWideFontItem(I).SaveToStuct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToStream(Stream);
  finally
    Parser.Free;
  end;
end;

{ @routine $5A5784 TXWideFontItem_GetFontCollection }
function TXWideFontItem.GetFontCollection: TXWideFontCollection;
begin
  Result := TXWideFontCollection(Collection);
end;
{ @end $5A5784 }

{ @routine $5A5788 TXWideFontItem_SetFontFile }
procedure TXWideFontItem.SetFontFile(const Value: AnsiString);
{$IFNDEF LINUX}
var
  Stream: TStream;
  FontData: array of Byte;
  FontCount: DWORD;
  Loaded: Boolean;
{$ENDIF}
begin
  if not SameText(FFontFile, Value) then
  begin
    FFontFile := Value;
    {$IFDEF LINUX}
    eLog('Can''t load font file : ' + FFontFile +
      'WideFontItem.SetFontFile not yet implemented for your platform!');
    {$ELSE}
    if FFontFile <> '' then
    begin
      { Prefer process-private font loading so we never hang on synchronous
        SendMessage(HWND_BROADCAST, WM_FONTCHANGE, ...) or leak global fonts. }
      Loaded := AddFontResourceExA(PAnsiChar(FFontFile), FR_PRIVATE, nil) > 0;
      if (not Loaded) and FileStreamExists(FFontFile) then
      begin
        Stream := CreateFileStream(FFontFile, fmOpenRead or fmShareDenyWrite, False);
        if Stream <> nil then
          try
            if Stream.Size > 0 then
            begin
              SetLength(FontData, Stream.Size);
              Stream.ReadBuffer(FontData[0], Length(FontData));
              FontCount := 0;
              Loaded := AddFontMemResourceEx(@FontData[0], DWORD(Length(FontData)), nil, @FontCount) <> 0;
            end;
          finally
            Stream.Free;
          end;
      end;
      if not Loaded then
      begin
        if AddFontResource(PChar(FFontFile)) = 0 then
          eLog('Can''t load font file: ' + FFontFile)
        else
          PostMessage(HWND_BROADCAST, WM_FONTCHANGE, 0, 0);
      end;
    end;
    {$ENDIF}
  end;
end;
{ @end $5A5788 }

// @unit-initialization $5A5878
// @unit-finalization $5A5848
initialization
end.
