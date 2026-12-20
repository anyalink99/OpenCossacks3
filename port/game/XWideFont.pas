unit XWideFont;
{$I oc3.inc}

{ Port of the native unit XWideFont (0x005A4E6C..0x005A5878): the collection of outline (space text) fonts of the
  GUI, read from the wide font description file of the resources (OSWSerializer parser format). Each item keeps the
  font description and builds a TOSWSpaceText2D on demand. Translated from the game disassembly; native field
  offsets are kept as comments. String values are kept as the AnsiStrings read by the parser (no conversion). }

interface

uses
  Classes, SysUtils, Windows, Graphics, OSWSpaceText, OSWSerializer, OSWApplicationFileIO, debug;

type
  TXWideFontCollection = class;

  { native VMT 0x5A4A54, InstanceSize $5C }
  TXWideFontItem = class(TCollectionItem)
  public
    FFontCharset: TFontCharset;                  { 0C }
    FFontName: TFontName;                        { 10 }
    FFontStyle: TFontStyles;                     { 14 }
    FExtrusion: Single;                          { 18 }
    FAllowedDeviation: Single;                   { 1C }
    FCharacterRange: TSpaceTextCharRange;        { 20 }
    FCharacterRangeFirst: Integer;               { 24 }
    FCharacterRangeLast: Integer;                { 28 }
    FAdjust: TOSWTextAdjust;                     { 2C }
    FAspectRatio: Single;                        { 30 }
    FOblique: Single;                            { 34 }
    FFontHeight: Single;                         { 38 }
    FHSpace: Single;                             { 3C }
    FVSpace: Single;                             { 40 }
    FXOffset: Single;                            { 44 }
    FYOffset: Single;                            { 48 }
    FID: AnsiString;                             { 4C }
    FFontFile: AnsiString;                       { 50 }
    FFont: TOSWSpaceText2D;                      { 54 }
    FChanged: Boolean;                           { 58 }
    procedure SetAdjust(Value: TOSWTextAdjust);                            { 0x005A4E6C }
    function GetFont: TOSWSpaceText2D;                                     { 0x005A4E78 }
    procedure Assign(Source: TPersistent); override;                       { 0x005A4F9C }
    constructor Create(Collection: TCollection); override;                 { 0x005A5048 }
    destructor Destroy; override;                                          { 0x005A5124 }
    procedure Sub_005A5154(Node: TOSWParserStruct);                        { 0x005A5154 load from parser node }
    function GetFontCollection: TXWideFontCollection;                      { 0x005A5784 }
    procedure SetFontFile(const Value: AnsiString);                        { 0x005A5788 }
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

  { native VMT 0x5A4DFC, InstanceSize $20 }
  TXWideFontCollection = class(TCollection)
  public
    FMinCharCode: Integer;                       { 18 range used when an item's first char is < 0 }
    FMaxCharCode: Integer;                       { 1C range used when an item's last char is < 0 }
    function Sub_005A558C(Index: Integer): TXWideFontItem;                 { 0x005A558C }
    constructor Create;                                                    { 0x005A55A0 }
    destructor Destroy; override;                                          { 0x005A55DC }
    procedure Assign(Source: TPersistent); override;                       { 0x005A5604 }
    function Sub_005A560C: TXWideFontItem;                                 { 0x005A560C add, ID = index }
    function Sub_005A566C(const Name: AnsiString): TXWideFontItem;         { 0x005A566C find by ID }
    procedure Sub_005A56C0(const FileName: AnsiString);                    { 0x005A56C0 load file }
    procedure Sub_005A5720(Stream: TStream);                               { 0x005A5720 load stream }
  end;

implementation

{ ---------------------------------------------------------------- TXWideFontItem }

procedure TXWideFontItem.SetAdjust(Value: TOSWTextAdjust);
begin
  FAdjust.Assign(Value);
end;

function TXWideFontItem.GetFont: TOSWSpaceText2D;
begin
  if FFont = nil then
  begin
    FFont := TOSWSpaceText2D.Create(nil);
    FChanged := True;
  end;
  if FChanged then
  begin
    FChanged := False;
    FFont.Sub_00540288(FExtrusion);
    FFont.FFont.Charset := FFontCharset;
    FFont.FFont.Style := FFontStyle;
    FFont.FFont.Name := FFontName;
    FFont.Sub_005402B4(FAllowedDeviation);
    FFont.Sub_005402FC(FCharacterRange);
    if FCharacterRangeFirst < 0 then
      FFont.Sub_00540314(GetFontCollection.FMinCharCode)
    else
      FFont.Sub_00540314(FCharacterRangeFirst);
    if FCharacterRangeLast < 0 then
      FFont.Sub_0054032C(GetFontCollection.FMaxCharCode)
    else
      FFont.Sub_0054032C(FCharacterRangeLast);
    FFont.Sub_0054040C(FAspectRatio);
    FFont.Sub_00540464(FFontHeight);
    FFont.FVSpace := FVSpace;
    FFont.FHSpace := FHSpace;
    FFont.Sub_00540438(FOblique);
    FFont.Sub_005403F0(FAdjust);
    FFont.FField0156 := FXOffset;
    FFont.FField0157 := FYOffset;
  end;
  Result := FFont;
end;

procedure TXWideFontItem.Assign(Source: TPersistent);
var
  S: TXWideFontItem;
begin
  if Source is TXWideFontItem then
  begin
    S := TXWideFontItem(Source);
    FFontCharset := S.FFontCharset;
    FFontName := S.FFontName;
    FFontStyle := S.FFontStyle;
    FExtrusion := S.FExtrusion;
    FAllowedDeviation := S.FAllowedDeviation;
    FCharacterRange := S.FCharacterRange;
    FCharacterRangeFirst := S.FCharacterRangeFirst;
    FCharacterRangeLast := S.FCharacterRangeLast;
    FAdjust.Assign(S.FAdjust);
    FAspectRatio := S.FAspectRatio;
    FOblique := S.FOblique;
    FFontHeight := S.FFontHeight;
    FVSpace := S.FVSpace;
    FHSpace := S.FHSpace;
    FXOffset := S.FXOffset;
    FYOffset := S.FYOffset;
    FID := S.FID;
    FFontFile := S.FFontFile;
  end;
  { PORT: the native body then calls TPersistent.Assign unconditionally (0x425698), which raises
    EConvertError for a TXWideFontItem source; kept as in the game }
  inherited Assign(Source);
end;

constructor TXWideFontItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FFontCharset := 1;
  FFontName := 'Arial';
  FFontStyle := [];
  FExtrusion := 0;
  FAllowedDeviation := 5.0;
  FCharacterRange := stcrAll;
  FCharacterRangeFirst := 0;
  FCharacterRangeLast := 255;
  FAdjust := TOSWTextAdjust.Create;
  FAdjust.FOnChange := nil;
  FAspectRatio := 0;
  FOblique := 0;
  FFontHeight := 1.0;
  FVSpace := 1.0;
  FHSpace := 0;
  FXOffset := 0;
  FYOffset := 0;
  FID := '';
  FFontFile := '';
  FChanged := True;
end;

destructor TXWideFontItem.Destroy;
begin
  FAdjust.Free;
  inherited Destroy;
end;

procedure TXWideFontItem.Sub_005A5154(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  FFontCharset := Byte(Node.Sub_00896A8C('FontCharset', 1));
  FFontName := Node.Sub_00896BAC('FontName', 'Arial');
  SetFontFile(Node.Sub_00896BAC('FontFile', ''));
  FFontHeight := Node.Sub_00896B1C('FontHeight', 1.0);
  FVSpace := Node.Sub_00896B1C('VSpace', 0);
  FHSpace := Node.Sub_00896B1C('HSpace', 0);
  FXOffset := Node.Sub_00896B1C('XOffset', 0);
  FYOffset := Node.Sub_00896B1C('YOffset', 0);
  FFontStyle := [];
  if Node.Sub_008967B4('FontStyle.Bold', False) then FFontStyle := FFontStyle + [fsBold];
  if Node.Sub_008967B4('FontStyle.Italic', False) then FFontStyle := FFontStyle + [fsItalic];
  if Node.Sub_008967B4('FontStyle.Underline', False) then FFontStyle := FFontStyle + [fsUnderline];
  if Node.Sub_008967B4('FontStyle.StrikeOut', False) then FFontStyle := FFontStyle + [fsStrikeOut];
  FExtrusion := Node.Sub_00896B1C('Extrusion', 0);
  FAllowedDeviation := Node.Sub_00896B1C('AllowedDeviation', 5.0);
  FCharacterRange := TSpaceTextCharRange(Byte(Node.Sub_00896A8C('CharacterRange', 3)));
  FCharacterRangeFirst := Node.Sub_00896A8C('CharacterRangeFirst', 0);
  FCharacterRangeLast := Node.Sub_00896A8C('CharacterRangeLast', 255);
  FAdjust.SetHorz(TOSWTextHorzAdjust(Byte(Node.Sub_00896A8C('AdjustH', 0))));
  FAdjust.SetVert(TOSWTextVertAdjust(Byte(Node.Sub_00896A8C('AdjustV', 0))));
  FAspectRatio := Node.Sub_00896B1C('AspectRatio', 0);
  FOblique := Node.Sub_00896B1C('Oblique', 0);
  FID := Node.Sub_00896BAC('ID', '');
end;

function TXWideFontItem.GetFontCollection: TXWideFontCollection;
begin
  Result := TXWideFontCollection(Collection);
end;

procedure TXWideFontItem.SetFontFile(const Value: AnsiString);
begin
  if not SameText(FFontFile, Value) then
  begin
    FFontFile := Value;
    if FFontFile <> '' then
    begin
      if Windows.AddFontResourceA(PAnsiChar(FFontFile)) = 0 then
        debug.Sub_008CECB0('Can''t load font file: ' + FFontFile);
      Windows.SendMessageA(HWND($FFFF), WM_FONTCHANGE, 0, 0);
    end;
  end;
end;

{ ---------------------------------------------------------------- TXWideFontCollection }

function TXWideFontCollection.Sub_005A558C(Index: Integer): TXWideFontItem;
begin
  Result := TXWideFontItem(Items[Index]);
end;

constructor TXWideFontCollection.Create;
begin
  inherited Create(TXWideFontItem);
end;

destructor TXWideFontCollection.Destroy;
begin
  inherited Destroy;
end;

procedure TXWideFontCollection.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;

function TXWideFontCollection.Sub_005A560C: TXWideFontItem;
begin
  Result := TXWideFontItem(Add);
  Result.FID := IntToStr(Count - 1);
end;

function TXWideFontCollection.Sub_005A566C(const Name: AnsiString): TXWideFontItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(Sub_005A558C(I).FID, Name) then
    begin
      Result := Sub_005A558C(I);
      Break;
    end;
end;

procedure TXWideFontCollection.Sub_005A56C0(const FileName: AnsiString);
var
  S: TStream;
begin
  if not Sub_004C3618(FileName) then Exit;
  S := Sub_004C32FC(FileName, $20, False);
  try
    Sub_005A5720(S);
  finally
    S.Free;
  end;
end;

procedure TXWideFontCollection.Sub_005A5720(Stream: TStream);
var
  P: TOSWParserEx;
  I: Integer;
begin
  Clear;
  if Stream = nil then Exit;
  P := TOSWParserEx.Create;
  P.Sub_0089917C(Stream);
  for I := 0 to P.Sub_0089909C - 1 do
    Sub_005A560C.Sub_005A5154(P.Sub_008990A4(I));
  P.Free;
end;

end.
