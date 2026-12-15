unit XCastleGenerator;

interface

uses XCastleCollection, XCastleScheme, Classes, SysUtils, OSWPersistentClasses, OSWSerializer, XPatternFreqs, Graphics, OSWGeometry, XSchemeObject, XTrackNode;

type
  TXVariationItem = class;
  TXVariationsCollection = class;
  TXCastleBlock = class;
  TXCastleBlockSet = class;
  TXCastleBlockSetList = class;
  TXCastleColorMapItem = class;
  TXCastleColorMapCollection = class;
  TXDonjonColor = class;
  TXDonjonColorList = class;
  TXDonjonColorMapItem = class;
  TXDonjonColorMapCollection = class;
  TXPatternListItem = class;
  TXPatternListCollection = class;
  TXCastleTypeItem = class;
  TXCastleTypeCollection = class;
  TXCastleGenerator = class;

  TXVariationItem = class(TCollectionItem) // @size $1C
  public
    FGreen: Integer; // @offset $0C
    FVariationName: AnsiString; // @offset $10
    FVariationItem: TXBlockVariationItem; // @offset $14
    FFrequency: Single; // @offset $18
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $729328
    destructor Destroy; override; // @addr $729300
    constructor Create(Collection: TCollection); override; // @addr $7292B4
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Green: Integer read FGreen write FGreen;
    property VariationName: AnsiString read FVariationName write FVariationName;
    property VariationItem: TXBlockVariationItem read FVariationItem write FVariationItem;
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXVariationsCollection = class(TCollection) // @size $18
  public
    constructor Create; // @addr $7293E8
    destructor Destroy; override; // @addr $729424
    function AddVariationItem: TXVariationItem; // @addr $729450
    function GetVariationItem(Index: Integer): TXVariationItem; // @addr $72945C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $729484
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetRandomVariation: TXVariationItem; // @unbound
  end;

  TXCastleBlock = class(TObject) // @size $48
  public
    FCastleName: AnsiString; // @offset $04
    FBlockName: AnsiString; // @offset $08
    FBlock: TXMainWallBlockItem; // @offset $0C
    FFrequency: Single; // @offset $10
    FMinHeight: Single; // @offset $14
    FMaxHeight: Single; // @offset $18
    FDeltaHeight: Single; // @offset $1C
    FPlateauRadius: Single; // @offset $20
    FPlateauRadiusFactor: Single; // @offset $24
    FSmoothRadius: Single; // @offset $28
    FSmoothRadiusFactor: Single; // @offset $2C
    FSmoothPasses: Integer; // @offset $30
    FFinalSmoothMinRadius: Single; // @offset $34
    FFinalSmoothMaxRadius: Single; // @offset $38
    FFinalSmoothPasses: Integer; // @offset $3C
    FPatternMaskRadius: Integer; // @offset $40
    FVariations: TXVariationsCollection; // @offset $44
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $72959C
    destructor Destroy; override; // @addr $72956C
    constructor Create; // @addr $7294D4
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property CastleName: AnsiString read FCastleName write FCastleName;
    property BlockName: AnsiString read FBlockName write FBlockName;
    property Block: TXMainWallBlockItem read FBlock write FBlock;
    property Frequency: Single read FFrequency write FFrequency;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property DeltaHeight: Single read FDeltaHeight write FDeltaHeight;
    property PlateauRadius: Single read FPlateauRadius write FPlateauRadius;
    property PlateauRadiusFactor: Single read FPlateauRadiusFactor write FPlateauRadiusFactor;
    property SmoothRadius: Single read FSmoothRadius write FSmoothRadius;
    property SmoothRadiusFactor: Single read FSmoothRadiusFactor write FSmoothRadiusFactor;
    property SmoothPasses: Integer read FSmoothPasses write FSmoothPasses;
    property FinalSmoothMinRadius: Single read FFinalSmoothMinRadius write FFinalSmoothMinRadius;
    property FinalSmoothMaxRadius: Single read FFinalSmoothMaxRadius write FFinalSmoothMaxRadius;
    property FinalSmoothPasses: Integer read FFinalSmoothPasses write FFinalSmoothPasses;
    property PatternMaskRadius: Integer read FPatternMaskRadius write FPatternMaskRadius;
    property Variations: TXVariationsCollection read FVariations;
  end;

  TXCastleBlockSet = class(TPersistentObjectList) // @size $28
  public
    FRed: Integer; // @offset $1C
    FGreen: Integer; // @offset $20
    FBlue: Integer; // @offset $24
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $729924
    function AddCastleBlock: TXCastleBlock; // @addr $729904
    destructor Destroy; override; // @addr $7298B4
    function GetCastleBlockItem(Index: Integer): TXCastleBlock; // @addr $7298E0
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetCastleBlockByName(const BlockName: AnsiString): TXCastleBlock; // @unbound
    function GetRandomCastleBlock: TXCastleBlock; // @unbound
  published
    property Red: Integer read FRed write FRed;
    property Green: Integer read FGreen write FGreen;
    property Blue: Integer read FBlue write FBlue;
  end;

  TXCastleBlockSetList = class(TPersistentObjectList) // @size $1C
  public
    function AddCastleBlockSet: TXCastleBlockSet; // @addr $729A54
    destructor Destroy; override; // @addr $729A04
    function GetCastleBlockSet(Index: Integer): TXCastleBlockSet; // @addr $729A30
    function GetCastleBlockByName(BlockName: AnsiString): TXCastleBlock; // @addr $729A74
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $729B2C
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
  end;

  TXCastleColorMapItem = class(TCollectionItem) // @size $14
  public
    FName: AnsiString; // @offset $0C
    FCastleBlockSetList: TXCastleBlockSetList; // @offset $10
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $729BF8
    destructor Destroy; override; // @addr $729BC8
    constructor Create(Collection: TCollection); override; // @addr $729B7C
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Name: AnsiString read FName write FName;
    property CastleBlockSetList: TXCastleBlockSetList read FCastleBlockSetList;
  end;

  TXCastleColorMapCollection = class(TCollection) // @size $18
  public
    constructor Create; // @addr $729C98
    destructor Destroy; override; // @addr $729CD4
    function AddCastleColorMapItem: TXCastleColorMapItem; // @addr $729CFC
    function GetCastleColorMapItem(Index: Integer): TXCastleColorMapItem; // @addr $729D08
    function GetCastleColorMapItemByName(const Value: AnsiString): TXCastleColorMapItem; // @addr $729D30
    procedure LoadFromStream(Stream: TStream); // @addr $729DE0
    procedure LoadFromFile(const FileName: AnsiString); // @addr $729D80
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  end;

  TXDonjonColor = class(TObject) // @size $18
  public
    FName: AnsiString; // @offset $04
    FRed: Integer; // @offset $08
    FGreen: Integer; // @offset $0C
    FBlue: Integer; // @offset $10
    FDonjonPatterns: TXPatternFreqs; // @offset $14
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $729F18
    destructor Destroy; override; // @addr $729EE8
    constructor Create; // @addr $729E94
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Name: AnsiString read FName write FName;
    property Red: Integer read FRed write FRed;
    property Green: Integer read FGreen write FGreen;
    property Blue: Integer read FBlue write FBlue;
    property DonjonPatterns: TXPatternFreqs read FDonjonPatterns write FDonjonPatterns;
  end;

  TXDonjonColorList = class(TPersistentObjectList) // @size $1C
  public
    function AddDonjonColor: TXDonjonColor; // @addr $72A044
    destructor Destroy; override; // @addr $72A018
    function GetDonjonColor(Index: Integer): TXDonjonColor; // @addr $72A064
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $72A088
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXDonjonColorMapItem = class(TCollectionItem) // @size $14
  public
    FName: AnsiString; // @offset $0C
    FDonjonColorList: TXDonjonColorList; // @offset $10
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $72A154
    destructor Destroy; override; // @addr $72A124
    constructor Create(Collection: TCollection); override; // @addr $72A0D8
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Name: AnsiString read FName write FName;
    property DonjonColorList: TXDonjonColorList read FDonjonColorList write FDonjonColorList;
  end;

  TXDonjonColorMapCollection = class(TCollection) // @size $18
  public
    constructor Create; // @addr $72A1F0
    destructor Destroy; override; // @addr $72A22C
    function AddDonjonColorMapItem: TXDonjonColorMapItem; // @addr $72A254
    function GetDonjonColorMapItem(Index: Integer): TXDonjonColorMapItem; // @addr $72A260
    function GetDonjonColorMapItemByName(const Value: AnsiString): TXDonjonColorMapItem; // @addr $72A288
    procedure LoadFromStream(Stream: TStream); // @addr $72A338
    procedure LoadFromFile(const FileName: AnsiString); // @addr $72A2D8
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  end;

  TXPatternListItem = class(TCollectionItem) // @size $14
  public
    FName: AnsiString; // @offset $0C
    PatternList: TXPatternFreqs; // @offset $10
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $72A468
    destructor Destroy; override; // @addr $72A438
    constructor Create(Collection: TCollection); override; // @addr $72A3EC
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Name: AnsiString read FName write FName;
    property PatternFreqs: TXPatternFreqs read PatternList write PatternList;
  end;

  TXPatternListCollection = class(TCollection) // @size $18
  public
    constructor Create; // @addr $72A500
    destructor Destroy; override; // @addr $72A53C
    function AddPatternListItem: TXPatternListItem; // @addr $72A564
    function GetPatternListItem(Index: Integer): TXPatternListItem; // @addr $72A570
    function GetPatternListItemByName(const Value: AnsiString): TXPatternListItem; // @addr $72A598
    procedure LoadFromStream(Stream: TStream); // @addr $72A648
    procedure LoadFromFile(const FileName: AnsiString); // @addr $72A5E8
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  end;

  TXCastleTypeItem = class(TCollectionItem) // @size $30
  public
    FName: AnsiString; // @offset $0C
    FCastleColorMapName: AnsiString; // @offset $10
    FDonjonColorMapName: AnsiString; // @offset $14
    FPatternListName: AnsiString; // @offset $18
    CastleSchemeList: AnsiString; // @offset $1C
    ResolvedCastleColorMap: TXCastleColorMapItem; // @offset $20
    ResolvedDonjonColorMap: TXDonjonColorMapItem; // @offset $24
    ResolvedPatternList: TXPatternListItem; // @offset $28
    ResolvedCastleSchemeList: TXCastleSchemesItem; // @offset $2C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $72A79C
    destructor Destroy; override; // @addr $72A774
    constructor Create(Collection: TCollection); override; // @addr $72A700
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  published
    property Name: AnsiString read FName write FName;
    property CastleColorMapName: AnsiString read FCastleColorMapName write FCastleColorMapName;
    property DonjonColorMapName: AnsiString read FDonjonColorMapName write FDonjonColorMapName;
    property PatternListName: AnsiString read FPatternListName write FPatternListName;
    property CastleSchemesName: AnsiString read CastleSchemeList write CastleSchemeList;
    property CastleColorMap: TXCastleColorMapItem read ResolvedCastleColorMap write ResolvedCastleColorMap;
    property DonjonColorMap: TXDonjonColorMapItem read ResolvedDonjonColorMap write ResolvedDonjonColorMap;
    property PatternList: TXPatternListItem read ResolvedPatternList write ResolvedPatternList;
    property CastleSchemes: TXCastleSchemesItem read ResolvedCastleSchemeList write ResolvedCastleSchemeList;
  end;

  TXCastleTypeCollection = class(TCollection) // @size $18
  public
    constructor Create; // @addr $72A8F0
    destructor Destroy; override; // @addr $72A92C
    function AddCastleTypeItem: TXCastleTypeItem; // @addr $72A954
    function GetCastleTypeItem(Index: Integer): TXCastleTypeItem; // @addr $72A960
    procedure LoadFromStream(Stream: TStream); // @addr $72AA74
    procedure LoadFromFile(const FileName: AnsiString); // @addr $72AA14
    function GetCastleTypeItemByName(Value: AnsiString): TXCastleTypeItem; // @addr $72A988
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  end;

  TXColor = record // @size $0C
    Red: Integer; // @offset $00
    Green: Integer; // @offset $04
    Blue: Integer; // @offset $08
  end;


  TXCastleGenerator = class(TObject) // @size $BC
  public
    Project: TObject; // @offset $04
    VariationsFileName: AnsiString; // @offset $08
    DonjonsFileName: AnsiString; // @offset $0C
    PatternsFileName: AnsiString; // @offset $10
    SchemesFileName: AnsiString; // @offset $14
    CastleTypesFileName: AnsiString; // @offset $18
    WallSouth: Integer; // @offset $1C
    WallNorth: Integer; // @offset $20
    WallWest: Integer; // @offset $24
    WallEast: Integer; // @offset $28
    WallPercent: Single; // @offset $2C
    SchemeScale: Single; // @offset $30
    WallMaskRadius: Integer; // @offset $34
    GatesMaskRadius: Integer; // @offset $38
    FillColor: TColor; // @offset $3C
    PatternColor: TColor; // @offset $40
    CastleColorMaps: TXCastleColorMapCollection; // @offset $44
    DonjonColorMaps: TXDonjonColorMapCollection; // @offset $48
    Patterns: TXPatternListCollection; // @offset $4C
    Schemes: TXCastleSchemesCollection; // @offset $50
    CastleTypes: TXCastleTypeCollection; // @offset $54
    Towers: TXSchemeTowerList; // @offset $58
    WallConnection: TXSchemeTower; // @offset $5C
    Bitmap: TBitmap; // @offset $60
    WallPixels: Integer; // @offset $64
    ConnectionPixels: Integer; // @offset $68
    SchemeWidth: Integer; // @offset $6C
    SchemeHeight: Integer; // @offset $70
    Donjons: TXSchemeDonjonList; // @offset $74
    RoadPointsColor: TXColor; // @offset $78
    RoadConnectionsColor: TXColor; // @offset $84
    RoadDecalSetName: AnsiString; // @offset $90
    RoadDecalSet: TObject; // @offset $94
    Roads: TXDecalTrackNodeList; // @offset $98
    BaseCastleName: AnsiString; // @offset $9C
    CastleCenter: TAffineVector; // @offset $A0
    SchemeMask: array of array of Boolean; // @offset $AC
    CastleTypeName: AnsiString; // @offset $B0
    SelectedCastleType: TXCastleTypeItem; // @offset $B4
    SelectedScheme: TXCastleScheme; // @offset $B8
    procedure Prepare; // @addr $72B70C
    procedure AfterLoad; // @addr $72ADC4
    function Random: Single; overload; // @addr $72D2B8
    function Random(Count: Integer): Integer; overload; // @addr $72D314 @identity RandomIndex
    constructor Create; // @addr $72AB24
    destructor Destroy; override; // @addr $72ACF8
    procedure Initialize; // @addr $72D1A8
    function GetPatternMapValue(X, Y: Integer): Boolean; // @addr $72AD84
    function GetRandomCastleBlock(Blocks: TXCastleBlockSet): TXCastleBlock; // @addr $72C0D8
    function GetRandomVariation(Variations: TXVariationsCollection): TXVariationItem; // @addr $72C18C
    procedure MarkTowers; // @addr $72D200
    procedure RecognizeCastle; // @addr $72B7D8
    procedure GenerateCastleScheme; // @addr $72C0C4
    function IsConnected(First, Second: TXSchemeTower): Boolean; overload; // @addr $72C250
    function IsConnected(First, Second: TXTrackNode;
      Color: TXColor): Boolean; overload; // @addr $72CB98 @identity IsRoadConnected
    procedure FindCastleBlockItems; // @addr $72C0C0
    function GetDirectionByBlueComponent(ColorCode: Integer): TAffineVector; // @addr $72D130 @ida "void __usercall $name(void *Self@<eax>, int ColorCode@<edx>, void *Result@<ecx>);"
    procedure UnPrepare; // @addr $72B780
    procedure LoadFromStream(Stream: TStream); // @addr $72B110
    procedure LoadFromFile(const FileName: AnsiString); // @addr $72B0B0
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  end;

implementation

uses {$IFDEF FPC}GraphType,{$ENDIF} XProject, XMapGenerator, XWallConstructor, XPattern, XDecalSet, OSWApplicationFileIO;

{$IFDEF FPC}
type
  TCastleHackBitmap = class(TBitmap);
  TCastleHackSharedImage = class(TSharedImage);

function CastlePrepareRawImageForWrite(Bmp: TBitmap): PRawImage; inline;
begin
  Result := TCastleHackBitmap(Bmp).GetRawImagePtr;
  if (Result = nil) or (Result^.Data = nil) then Exit;
  if Bmp.BitmapHandleAllocated or
     (TCastleHackBitmap(Bmp).FSharedImage.SaveStream <> nil) or
     (TCastleHackSharedImage(TCastleHackBitmap(Bmp).FSharedImage).RefCount > 1) then
  begin
    Bmp.BeginUpdate(False);
    Bmp.EndUpdate(False);
    Result := TCastleHackBitmap(Bmp).GetRawImagePtr;
  end;
end;

function CastleGetPixel(Bmp: TBitmap; X, Y: Integer): TColor;
var
  RawImg: PRawImage;
  Desc: PRawImageDescription;
  LineY: Integer;
  PixelPtr: PByte;
  RIdx, GIdx, BIdx, GrayVal: Byte;
begin
  if Bmp = nil then
  begin
    Result := TColor(-1);
    Exit;
  end;
  RawImg := TCastleHackBitmap(Bmp).GetRawImagePtr;
  if (RawImg <> nil) and (RawImg^.Data <> nil) then
  begin
    Desc := @RawImg^.Description;
    if (X >= 0) and (Y >= 0) and
       (Cardinal(X) < Desc^.Width) and (Cardinal(Y) < Desc^.Height) then
    begin
      if Desc^.LineOrder = riloBottomToTop then
        LineY := Integer(Desc^.Height) - 1 - Y
      else
        LineY := Y;
      PixelPtr := RawImg^.Data;
      Inc(PixelPtr, PtrUInt(LineY) * Desc^.BytesPerLine);
      if (Desc^.PaletteColorCount = 0) and
         (Desc^.RedPrec = 8) and (Desc^.GreenPrec = 8) and (Desc^.BluePrec = 8) then
      begin
        if Desc^.BitsPerPixel = 32 then
        begin
          if Desc^.ByteOrder = riboMSBFirst then
          begin
            RIdx := (Desc^.RedShift shr 3) xor 3;
            GIdx := (Desc^.GreenShift shr 3) xor 3;
            BIdx := (Desc^.BlueShift shr 3) xor 3;
          end
          else
          begin
            RIdx := Desc^.RedShift shr 3;
            GIdx := Desc^.GreenShift shr 3;
            BIdx := Desc^.BlueShift shr 3;
          end;
          Inc(PixelPtr, PtrUInt(X) * 4);
          Result := TColor(
            Integer(PByteArray(PixelPtr)^[RIdx]) or
            (Integer(PByteArray(PixelPtr)^[GIdx]) shl 8) or
            (Integer(PByteArray(PixelPtr)^[BIdx]) shl 16));
          Exit;
        end
        else if Desc^.BitsPerPixel = 24 then
        begin
          if Desc^.ByteOrder = riboMSBFirst then
          begin
            RIdx := Byte(2 - (Desc^.RedShift shr 3));
            GIdx := Byte(2 - (Desc^.GreenShift shr 3));
            BIdx := Byte(2 - (Desc^.BlueShift shr 3));
          end
          else
          begin
            RIdx := Desc^.RedShift shr 3;
            GIdx := Desc^.GreenShift shr 3;
            BIdx := Desc^.BlueShift shr 3;
          end;
          Inc(PixelPtr, PtrUInt(X) * 3);
          Result := TColor(
            Integer(PByteArray(PixelPtr)^[RIdx]) or
            (Integer(PByteArray(PixelPtr)^[GIdx]) shl 8) or
            (Integer(PByteArray(PixelPtr)^[BIdx]) shl 16));
          Exit;
        end;
      end
      else if (Desc^.BitsPerPixel = 8) and (Desc^.PaletteColorCount = 0) and
              (Desc^.Format = ricfGray) and (Desc^.RedPrec = 8) then
      begin
        Inc(PixelPtr, PtrUInt(X));
        GrayVal := PixelPtr^;
        Result := TColor(
          Integer(GrayVal) or
          (Integer(GrayVal) shl 8) or
          (Integer(GrayVal) shl 16));
        Exit;
      end;
    end;
  end;
  Result := Bmp.Canvas.Pixels[X, Y];
end;

procedure CastleFloodFill(Bmp: TBitmap; StartX, StartY: Integer; SurfaceColor, FillCol: TColor);
var
  RawImg: PRawImage;
  Desc: PRawImageDescription;
  SurfRGB, FillRGB: Cardinal;
  SurfR, SurfG, SurfB, FillR, FillG, FillB: Byte;
  RIdx, GIdx, BIdx, BytesPerPix: Byte;
  WidthInt, HeightInt, Top, Cap, CX, CY, NX, NY: Integer;
  BytesPerLine: PtrUInt;
  BottomToTop: Boolean;
  DataBase, PixelPtr: PByte;
  StackX, StackY: array of Integer;

  procedure PushPoint(PX, PY: Integer); inline;
  begin
    if Top >= Cap then
    begin
      if Cap = 0 then Cap := 256 else Cap := Cap * 2;
      SetLength(StackX, Cap);
      SetLength(StackY, Cap);
    end;
    StackX[Top] := PX;
    StackY[Top] := PY;
    Inc(Top);
  end;

  function GetPixelPtr(PX, PY: Integer): PByte; inline;
  var
    LY: Integer;
  begin
    if BottomToTop then
      LY := HeightInt - 1 - PY
    else
      LY := PY;
    Result := DataBase;
    Inc(Result, PtrUInt(LY) * BytesPerLine + PtrUInt(PX) * BytesPerPix);
  end;

begin
  if Bmp = nil then Exit;
  SurfRGB := Cardinal(Graphics.ColorToRGB(SurfaceColor)) and $00FFFFFF;
  FillRGB := Cardinal(Graphics.ColorToRGB(FillCol)) and $00FFFFFF;
  if SurfRGB = FillRGB then Exit;

  RawImg := CastlePrepareRawImageForWrite(Bmp);
  if (RawImg <> nil) and (RawImg^.Data <> nil) then
  begin
    Desc := @RawImg^.Description;
    if (StartX >= 0) and (StartY >= 0) and
       (Cardinal(StartX) < Desc^.Width) and (Cardinal(StartY) < Desc^.Height) and
       (Desc^.PaletteColorCount = 0) and
       (Desc^.RedPrec = 8) and (Desc^.GreenPrec = 8) and (Desc^.BluePrec = 8) and
       ((Desc^.BitsPerPixel = 24) or (Desc^.BitsPerPixel = 32)) then
    begin
      if Desc^.BitsPerPixel = 32 then
      begin
        BytesPerPix := 4;
        if Desc^.ByteOrder = riboMSBFirst then
        begin
          RIdx := (Desc^.RedShift shr 3) xor 3;
          GIdx := (Desc^.GreenShift shr 3) xor 3;
          BIdx := (Desc^.BlueShift shr 3) xor 3;
        end
        else
        begin
          RIdx := Desc^.RedShift shr 3;
          GIdx := Desc^.GreenShift shr 3;
          BIdx := Desc^.BlueShift shr 3;
        end;
      end
      else
      begin
        BytesPerPix := 3;
        if Desc^.ByteOrder = riboMSBFirst then
        begin
          RIdx := Byte(2 - (Desc^.RedShift shr 3));
          GIdx := Byte(2 - (Desc^.GreenShift shr 3));
          BIdx := Byte(2 - (Desc^.BlueShift shr 3));
        end
        else
        begin
          RIdx := Desc^.RedShift shr 3;
          GIdx := Desc^.GreenShift shr 3;
          BIdx := Desc^.BlueShift shr 3;
        end;
      end;

      SurfR := Byte(SurfRGB);
      SurfG := Byte(SurfRGB shr 8);
      SurfB := Byte(SurfRGB shr 16);
      FillR := Byte(FillRGB);
      FillG := Byte(FillRGB shr 8);
      FillB := Byte(FillRGB shr 16);

      WidthInt := Integer(Desc^.Width);
      HeightInt := Integer(Desc^.Height);
      BytesPerLine := Desc^.BytesPerLine;
      BottomToTop := Desc^.LineOrder = riloBottomToTop;
      DataBase := RawImg^.Data;

      PixelPtr := GetPixelPtr(StartX, StartY);
      if (PByteArray(PixelPtr)^[RIdx] <> SurfR) or
         (PByteArray(PixelPtr)^[GIdx] <> SurfG) or
         (PByteArray(PixelPtr)^[BIdx] <> SurfB) then
        Exit;

      PByteArray(PixelPtr)^[RIdx] := FillR;
      PByteArray(PixelPtr)^[GIdx] := FillG;
      PByteArray(PixelPtr)^[BIdx] := FillB;

      Top := 0;
      Cap := 0;
      PushPoint(StartX, StartY);
      while Top > 0 do
      begin
        Dec(Top);
        CX := StackX[Top];
        CY := StackY[Top];

        NX := CX - 1;
        if NX >= 0 then
        begin
          PixelPtr := GetPixelPtr(NX, CY);
          if (PByteArray(PixelPtr)^[RIdx] = SurfR) and
             (PByteArray(PixelPtr)^[GIdx] = SurfG) and
             (PByteArray(PixelPtr)^[BIdx] = SurfB) then
          begin
            PByteArray(PixelPtr)^[RIdx] := FillR;
            PByteArray(PixelPtr)^[GIdx] := FillG;
            PByteArray(PixelPtr)^[BIdx] := FillB;
            PushPoint(NX, CY);
          end;
        end;

        NX := CX + 1;
        if NX < WidthInt then
        begin
          PixelPtr := GetPixelPtr(NX, CY);
          if (PByteArray(PixelPtr)^[RIdx] = SurfR) and
             (PByteArray(PixelPtr)^[GIdx] = SurfG) and
             (PByteArray(PixelPtr)^[BIdx] = SurfB) then
          begin
            PByteArray(PixelPtr)^[RIdx] := FillR;
            PByteArray(PixelPtr)^[GIdx] := FillG;
            PByteArray(PixelPtr)^[BIdx] := FillB;
            PushPoint(NX, CY);
          end;
        end;

        NY := CY - 1;
        if NY >= 0 then
        begin
          PixelPtr := GetPixelPtr(CX, NY);
          if (PByteArray(PixelPtr)^[RIdx] = SurfR) and
             (PByteArray(PixelPtr)^[GIdx] = SurfG) and
             (PByteArray(PixelPtr)^[BIdx] = SurfB) then
          begin
            PByteArray(PixelPtr)^[RIdx] := FillR;
            PByteArray(PixelPtr)^[GIdx] := FillG;
            PByteArray(PixelPtr)^[BIdx] := FillB;
            PushPoint(CX, NY);
          end;
        end;

        NY := CY + 1;
        if NY < HeightInt then
        begin
          PixelPtr := GetPixelPtr(CX, NY);
          if (PByteArray(PixelPtr)^[RIdx] = SurfR) and
             (PByteArray(PixelPtr)^[GIdx] = SurfG) and
             (PByteArray(PixelPtr)^[BIdx] = SurfB) then
          begin
            PByteArray(PixelPtr)^[RIdx] := FillR;
            PByteArray(PixelPtr)^[GIdx] := FillG;
            PByteArray(PixelPtr)^[BIdx] := FillB;
            PushPoint(CX, NY);
          end;
        end;
      end;
      Exit;
    end;
  end;

  Bmp.Canvas.Brush.Color := FillCol;
  Bmp.Canvas.FloodFill(StartX, StartY, SurfaceColor, fsSurface);
end;
{$ELSE}
function CastleGetPixel(Bmp: TBitmap; X, Y: Integer): TColor;
begin
  Result := Bmp.Canvas.Pixels[X, Y];
end;

procedure CastleFloodFill(Bmp: TBitmap; StartX, StartY: Integer; SurfaceColor, FillCol: TColor);
begin
  Bmp.Canvas.Brush.Color := FillCol;
  Bmp.Canvas.FloodFill(StartX, StartY, SurfaceColor, fsSurface);
end;
{$ENDIF}

{ @routine $7292B4 TXVariationItem_Create }
constructor TXVariationItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  Green := 0;
  VariationName := '';
  FVariationItem := nil;
  Frequency := 0;
end;
{ @end $7292B4 }

{ @routine $729300 TXVariationItem_Destroy }
destructor TXVariationItem.Destroy;
begin
  inherited Destroy;
end;
{ @end $729300 }

{ @routine $729328 TXVariationItem_LoadFromStruct }
procedure TXVariationItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Green := Node.ReadAsInteger('Green', Green);
    VariationName := Node.ReadAsString('VariationName', VariationName);
    Frequency := Node.ReadAsSingle('Frequency', Frequency);
  end;
end;
{ @end $729328 }

procedure TXVariationItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if not Assigned(Node) then Exit;
  Node.WriteAsInteger('Green', Green);
  Node.WriteAsString('VariationName', VariationName);
  Node.WriteAsSingle('Frequency', Frequency);
end;

{ @routine $7293E8 TXVariationsCollection_Create }
constructor TXVariationsCollection.Create;
begin
  inherited Create(TXVariationItem);
end;
{ @end $7293E8 }

{ @routine $729424 TXVariationsCollection_Destroy }
destructor TXVariationsCollection.Destroy;
begin
  Clear;
  inherited Destroy;
end;
{ @end $729424 }

{ @routine $729450 TXVariationsCollection_AddVariationItem }
function TXVariationsCollection.AddVariationItem: TXVariationItem;
begin
  Result := TXVariationItem(Add);
end;
{ @end $729450 }

{ @routine $72945C TXVariationsCollection_GetVariationItem }
function TXVariationsCollection.GetVariationItem(Index: Integer): TXVariationItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXVariationItem(Items[Index])
  else Result := nil;
end;
{ @end $72945C }

function TXVariationsCollection.GetRandomVariation: TXVariationItem;
var
  Target, Total: Single;
  I: Integer;
begin
  Total := 0;
  for I := 0 to Count - 1 do
    Total := Total + GetVariationItem(I).Frequency;
  if Total = 0 then
  begin
    Result := GetVariationItem(System.Random(Count));
    Exit;
  end;
  Target := System.Random * Total;
  Total := 0;
  for I := 0 to Count - 1 do
  begin
    Total := Total + GetVariationItem(I).Frequency;
    if Total >= Target then Break;
  end;
  Result := GetVariationItem(I);
end;

{ @routine $729484 TXVariationsCollection_LoadFromStruct }
procedure TXVariationsCollection.LoadFromStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
  Item: TXVariationItem;
begin
  if Node = nil then Exit;
  Clear;
  for I := 0 to Node.GetCount - 1 do
  begin
    Child := Node.GetChildByIndex(I);
    Item := AddVariationItem;
    Item.LoadFromStruct(Child);
  end;
end;
{ @end $729484 }

procedure TXVariationsCollection.SaveToStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
begin
  if Node = nil then Exit;
  for I := 0 to Count - 1 do
  begin
    Child := Node.AddChild('*');
    GetVariationItem(I).SaveToStruct(Child);
  end;
end;

{ @routine $7294D4 TXCastleBlock_Create }
constructor TXCastleBlock.Create;
begin
  CastleName := '';
  BlockName := '';
  Block := nil;
  Frequency := 0;
  MinHeight := -3.4e+38;
  MaxHeight := 3.4e+38;
  DeltaHeight := 3.4e+38;
  PlateauRadius := 0;
  PlateauRadiusFactor := 0;
  SmoothRadius := 0;
  SmoothRadiusFactor := 0;
  SmoothPasses := 0;
  FinalSmoothMinRadius := 0;
  FinalSmoothMaxRadius := 0;
  FinalSmoothPasses := 0;
  PatternMaskRadius := 0;
  FVariations := TXVariationsCollection.Create;
end;
{ @end $7294D4 }

{ @routine $72956C TXCastleBlock_Destroy }
destructor TXCastleBlock.Destroy;
begin
  Variations.Free;
  inherited Destroy;
end;
{ @end $72956C }

{ @routine $72959C TXCastleBlock_LoadFromStruct }
procedure TXCastleBlock.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    CastleName := Node.ReadAsString('CastleName', CastleName);
    BlockName := Node.ReadAsString('BlockName', BlockName);
    Frequency := Node.ReadAsSingle('Frequency', Frequency);
    MinHeight := Node.ReadAsSingle('MinHeight', MinHeight);
    MaxHeight := Node.ReadAsSingle('MaxHeight', MaxHeight);
    DeltaHeight := Node.ReadAsSingle('DeltaHeight', DeltaHeight);
    PlateauRadius := Node.ReadAsSingle('PlateauRadius', PlateauRadius);
    PlateauRadiusFactor := Node.ReadAsSingle('PlateauRadiusFactor', PlateauRadiusFactor);
    SmoothRadius := Node.ReadAsSingle('SmoothRadius', SmoothRadius);
    SmoothRadiusFactor := Node.ReadAsSingle('SmoothRadiusFactor', SmoothRadiusFactor);
    SmoothPasses := Node.ReadAsInteger('SmoothPasses', SmoothPasses);
    FinalSmoothMinRadius := Node.ReadAsSingle('FinalSmoothMinRadius', FinalSmoothMinRadius);
    FinalSmoothMaxRadius := Node.ReadAsSingle('FinalSmoothMaxRadius', FinalSmoothMaxRadius);
    FinalSmoothPasses := Node.ReadAsInteger('FinalSmoothPasses', FinalSmoothPasses);
    PatternMaskRadius := Node.ReadAsInteger('PatternMaskRadius', PatternMaskRadius);
    Variations.LoadFromStruct(Node.GetChild('Variations'));
  end;
end;
{ @end $72959C }

procedure TXCastleBlock.SaveToStruct(Node: TOSWParserStruct);
begin
  if not Assigned(Node) then Exit;
  Node.WriteAsString('CastleName', CastleName);
  Node.WriteAsString('BlockName', BlockName);
  Node.WriteAsSingle('Frequency', Frequency);
  Node.WriteAsSingle('MinHeight', MinHeight);
  Node.WriteAsSingle('MaxHeight', MaxHeight);
  Node.WriteAsSingle('DeltaHeight', DeltaHeight);
  Node.WriteAsSingle('PlateauRadius', PlateauRadius);
  Node.WriteAsSingle('PlateauRadiusFactor', PlateauRadiusFactor);
  Node.WriteAsSingle('SmoothRadius', SmoothRadius);
  Node.WriteAsSingle('SmoothRadiusFactor', SmoothRadiusFactor);
  Node.WriteAsInteger('SmoothPasses', SmoothPasses);
  Node.WriteAsSingle('FinalSmoothMinRadius', FinalSmoothMinRadius);
  Node.WriteAsSingle('FinalSmoothMaxRadius', FinalSmoothMaxRadius);
  Node.WriteAsInteger('FinalSmoothPasses', FinalSmoothPasses);
  Node.WriteAsInteger('PatternMaskRadius', PatternMaskRadius);
  Variations.SaveToStruct(Node.AddChild('Variations'));
end;

{ @routine $7298B4 TXCastleBlockSet_Destroy }
destructor TXCastleBlockSet.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $7298B4 }

{ @routine $7298E0 TXCastleBlockSet_GetCastleBlockItem }
function TXCastleBlockSet.GetCastleBlockItem(Index: Integer): TXCastleBlock;
begin
  if (Index > -1) and (Index < Count) then Result := TXCastleBlock(Items[Index])
  else Result := nil;
end;
{ @end $7298E0 }

{ @routine $729904 TXCastleBlockSet_AddCastleBlock }
function TXCastleBlockSet.AddCastleBlock: TXCastleBlock;
begin
  Result := TXCastleBlock.Create;
  Add(Result);
end;
{ @end $729904 }

function TXCastleBlockSet.GetCastleBlockByName(const BlockName: AnsiString): TXCastleBlock;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if TXMainWallBlockItem(GetCastleBlockItem(I).Block).FName = BlockName then
    begin
      Result := GetCastleBlockItem(I);
      Break;
    end;
end;

function TXCastleBlockSet.GetRandomCastleBlock: TXCastleBlock;
var
  Target, Total: Single;
  I: Integer;
begin
  Total := 0;
  for I := 0 to Count - 1 do
    Total := Total + GetCastleBlockItem(I).Frequency;
  if Total = 0 then
  begin
    Result := GetCastleBlockItem(System.Random(Count));
    Exit;
  end;
  Target := System.Random * Total;
  Total := 0;
  for I := 0 to Count - 1 do
  begin
    Total := Total + GetCastleBlockItem(I).Frequency;
    if Total >= Target then Break;
  end;
  Result := GetCastleBlockItem(I);
end;

{ @routine $729924 TXCastleBlockSet_LoadFromStruct }
procedure TXCastleBlockSet.LoadFromStruct(Node: TOSWParserStruct);
var Item: TXCastleBlock; Child: TOSWParserStruct; I: Integer;
begin
  if not Assigned(Node) then Exit;
  Red := Node.ReadAsInteger('Red', 0);
  Green := Node.ReadAsInteger('Green', 0);
  Blue := Node.ReadAsInteger('Blue', 0);
  Child := Node.GetChild('CastleBlocks');
  Clean;
  if Assigned(Child) then
    for I := 0 to Child.GetCount - 1 do
    begin
      Item := AddCastleBlock;
      Item.LoadFromStruct(Child.GetChildByIndex(I));
    end;
end;
{ @end $729924 }

procedure TXCastleBlockSet.SaveToStruct(Node: TOSWParserStruct);
var
  Parent, Child: TOSWParserStruct;
  I: Integer;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsInteger('Red', Red);
    Node.WriteAsInteger('Green', Green);
    Node.WriteAsInteger('Blue', Blue);
    Parent := Node.AddChild('CastleBlocks');
    for I := 0 to Count - 1 do
    begin
      Child := Parent.AddChild('*');
      GetCastleBlockItem(I).SaveToStruct(Child);
    end;
  end;
end;

{ @routine $729A04 TXCastleBlockSetList_Destroy }
destructor TXCastleBlockSetList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $729A04 }

{ @routine $729A30 TXCastleBlockSetList_GetCastleBlockSet }
function TXCastleBlockSetList.GetCastleBlockSet(Index: Integer): TXCastleBlockSet;
begin
  if (Index > -1) and (Index < Count) then Result := TXCastleBlockSet(Items[Index])
  else Result := nil;
end;
{ @end $729A30 }

{ @routine $729A54 TXCastleBlockSetList_AddCastleBlockSet }
function TXCastleBlockSetList.AddCastleBlockSet: TXCastleBlockSet;
begin
  Result := TXCastleBlockSet.Create;
  Add(Result);
end;
{ @end $729A54 }

{ @routine $729A74 TXCastleBlockSetList_GetCastleBlockByName }
function TXCastleBlockSetList.GetCastleBlockByName(BlockName: AnsiString): TXCastleBlock;
var
  I, J: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    for J := 0 to GetCastleBlockSet(I).Count - 1 do
      if TXMainWallBlockItem(GetCastleBlockSet(I).GetCastleBlockItem(J).Block).FName = BlockName then
      begin
        Result := GetCastleBlockSet(I).GetCastleBlockItem(J);
        Exit;
      end;
end;
{ @end $729A74 }

procedure TXCastleBlockSetList.LoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
end;

procedure TXCastleBlockSetList.LoadFromStream(Stream: TStream);
var
  Node, Child: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
  Item: TXCastleBlockSet;
begin
  if not Assigned(Stream) then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Assigned(Node) then
  begin
    Node := Node.GetChild('CastleBlockSetList');
    if Assigned(Node) then
    begin
      Clean;
      for I := 0 to Node.GetCount - 1 do
      begin
        Child := Node.GetChildByIndex(I);
        Item := AddCastleBlockSet;
        Item.LoadFromStruct(Child);
      end;
    end;
  end;
  Parser.Free;
end;

{ @routine $729B2C TXCastleBlockSetList_LoadFromStruct }
procedure TXCastleBlockSetList.LoadFromStruct(Node: TOSWParserStruct);
var Item: TXCastleBlockSet; I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddCastleBlockSet;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;
{ @end $729B2C }

procedure TXCastleBlockSetList.SaveToFile(const FileName: AnsiString);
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

procedure TXCastleBlockSetList.SaveToStream(Stream: TStream);
var
  Parent, Child: TOSWParserStruct;
  I: Integer;
begin
  with TOSWParserEx.Create do
  begin
    Parent := AddSection(nil, '', '', '').AddChild('CastleBlockSetList');
    for I := 0 to Count - 1 do
    begin
      Child := Parent.AddChild('*');
      GetCastleBlockSet(I).SaveToStruct(Child);
    end;
    SaveToStream(Stream);
    Free;
  end;
end;

procedure TXCastleBlockSetList.SaveToStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
  I: Integer;
begin
  if Assigned(Node) then
    for I := 0 to Count - 1 do
    begin
      Child := Node.AddChild('*');
      GetCastleBlockSet(I).SaveToStruct(Child);
    end;
end;

{ @routine $729B7C TXCastleColorMapItem_Create }
constructor TXCastleColorMapItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  Name := '';
  FCastleBlockSetList := TXCastleBlockSetList.Create;
end;
{ @end $729B7C }

{ @routine $729BC8 TXCastleColorMapItem_Destroy }
destructor TXCastleColorMapItem.Destroy;
begin
  CastleBlockSetList.Free;
  inherited Destroy;
end;
{ @end $729BC8 }

{ @routine $729BF8 TXCastleColorMapItem_LoadFromStruct }
procedure TXCastleColorMapItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    CastleBlockSetList.LoadFromStruct(Node.GetChild('CastleBlockSetList'));
  end;
end;
{ @end $729BF8 }

procedure TXCastleColorMapItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('Name', Name);
    CastleBlockSetList.SaveToStruct(Node.AddChild('CastleBlockSetList'));
  end;
end;

{ @routine $729C98 TXCastleColorMapCollection_Create }
constructor TXCastleColorMapCollection.Create;
begin
  inherited Create(TXCastleColorMapItem);
end;
{ @end $729C98 }

{ @routine $729CD4 TXCastleColorMapCollection_Destroy }
destructor TXCastleColorMapCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $729CD4 }

{ @routine $729CFC TXCastleColorMapCollection_AddCastleColorMapItem }
function TXCastleColorMapCollection.AddCastleColorMapItem: TXCastleColorMapItem;
begin
  Result := TXCastleColorMapItem(Add);
end;
{ @end $729CFC }

{ @routine $729D08 TXCastleColorMapCollection_GetCastleColorMapItem }
function TXCastleColorMapCollection.GetCastleColorMapItem(Index: Integer): TXCastleColorMapItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXCastleColorMapItem(Items[Index])
  else Result := nil;
end;
{ @end $729D08 }

{ @routine $729D30 TXCastleColorMapCollection_GetCastleColorMapItemByName }
function TXCastleColorMapCollection.GetCastleColorMapItemByName(const Value: AnsiString): TXCastleColorMapItem;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetCastleColorMapItem(I).Name = Value then
    begin
      Result := GetCastleColorMapItem(I);
      Break;
    end;
end;
{ @end $729D30 }

{ @routine $729D80 TXCastleColorMapCollection_LoadFromFile }
procedure TXCastleColorMapCollection.LoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
end;
{ @end $729D80 }

{ @routine $729DE0 TXCastleColorMapCollection_LoadFromStream }
procedure TXCastleColorMapCollection.LoadFromStream(Stream: TStream);
var
  Node, Child: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
  Item: TXCastleColorMapItem;
begin
  if not Assigned(Stream) then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Assigned(Node) then
  begin
    Node := Node.GetChild('CastleColorMaps');
    if Assigned(Node) then
    begin
      Clear;
      for I := 0 to Node.GetCount - 1 do
      begin
        Child := Node.GetChildByIndex(I);
        Item := AddCastleColorMapItem;
        Item.LoadFromStruct(Child);
      end;
    end;
  end;
  Parser.Free;
end;
{ @end $729DE0 }

procedure TXCastleColorMapCollection.SaveToFile(const FileName: AnsiString);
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

procedure TXCastleColorMapCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Parent, Child: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parent := Parser.AddSection(nil, '', '', '').AddChild('CastleColorMaps');
  for I := 0 to Count - 1 do
  begin
    Child := Parent.AddChild('*');
    GetCastleColorMapItem(I).SaveToStruct(Child);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $729E94 TXDonjonColor_Create }
constructor TXDonjonColor.Create;
begin
  Name := '';
  Red := 0;
  Green := 0;
  Blue := 0;
  DonjonPatterns := TXPatternFreqs.Create;
end;
{ @end $729E94 }

{ @routine $729EE8 TXDonjonColor_Destroy }
destructor TXDonjonColor.Destroy;
begin
  DonjonPatterns.Free;
  inherited Destroy;
end;
{ @end $729EE8 }

{ @routine $729F18 TXDonjonColor_LoadFromStruct }
procedure TXDonjonColor.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    Red := Node.ReadAsInteger('Red', Red);
    Green := Node.ReadAsInteger('Green', Green);
    Blue := Node.ReadAsInteger('Blue', Blue);
    DonjonPatterns.LoadFromStruct(Node.GetChild('DonjonPatterns'));
  end;
end;
{ @end $729F18 }

procedure TXDonjonColor.SaveToStruct(Node: TOSWParserStruct);
begin
  if not Assigned(Node) then Exit;
  Node.WriteAsString('Name', Name);
  Node.WriteAsInteger('Red', Red);
  Node.WriteAsInteger('Green', Green);
  Node.WriteAsInteger('Blue', Blue);
  DonjonPatterns.SaveToStruct(Node.AddChild('DonjonPatterns'));
end;

{ @routine $72A018 TXDonjonColorList_Destroy }
destructor TXDonjonColorList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $72A018 }

{ @routine $72A044 TXDonjonColorList_AddDonjonColor }
function TXDonjonColorList.AddDonjonColor: TXDonjonColor;
begin
  Result := TXDonjonColor.Create;
  Add(Result);
end;
{ @end $72A044 }

{ @routine $72A064 TXDonjonColorList_GetDonjonColor }
function TXDonjonColorList.GetDonjonColor(Index: Integer): TXDonjonColor;
begin
  if (Index > -1) and (Index < Count) then Result := TXDonjonColor(Items[Index])
  else Result := nil;
end;
{ @end $72A064 }

{ @routine $72A088 TXDonjonColorList_LoadFromStruct }
procedure TXDonjonColorList.LoadFromStruct(Node: TOSWParserStruct);
var Item: TXDonjonColor; I: Integer;
begin
  if not Assigned(Node) then Exit;
  Clean;
  for I := 0 to Node.GetCount - 1 do
  begin
    Item := AddDonjonColor;
    Item.LoadFromStruct(Node.GetChildByIndex(I));
  end;
end;
{ @end $72A088 }

procedure TXDonjonColorList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Assigned(Node) then
    for I := 0 to Count - 1 do
      GetDonjonColor(I).SaveToStruct(Node);
end;

{ @routine $72A0D8 TXDonjonColorMapItem_Create }
constructor TXDonjonColorMapItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  Name := '';
  DonjonColorList := TXDonjonColorList.Create;
end;
{ @end $72A0D8 }

{ @routine $72A124 TXDonjonColorMapItem_Destroy }
destructor TXDonjonColorMapItem.Destroy;
begin
  DonjonColorList.Destroy;
  inherited Destroy;
end;
{ @end $72A124 }

{ @routine $72A154 TXDonjonColorMapItem_LoadFromStruct }
procedure TXDonjonColorMapItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    DonjonColorList.LoadFromStruct(Node.GetChild('DonjonColorList'));
  end;
end;
{ @end $72A154 }

procedure TXDonjonColorMapItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('Name', Name);
    DonjonColorList.SaveToStruct(Node.AddChild('DonjonColorList'));
  end;
end;

{ @routine $72A1F0 TXDonjonColorMapCollection_Create }
constructor TXDonjonColorMapCollection.Create;
begin
  inherited Create(TXDonjonColorMapItem);
end;
{ @end $72A1F0 }

{ @routine $72A22C TXDonjonColorMapCollection_Destroy }
destructor TXDonjonColorMapCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $72A22C }

{ @routine $72A254 TXDonjonColorMapCollection_AddDonjonColorMapItem }
function TXDonjonColorMapCollection.AddDonjonColorMapItem: TXDonjonColorMapItem;
begin
  Result := TXDonjonColorMapItem(Add);
end;
{ @end $72A254 }

{ @routine $72A260 TXDonjonColorMapCollection_GetDonjonColorMapItem }
function TXDonjonColorMapCollection.GetDonjonColorMapItem(Index: Integer): TXDonjonColorMapItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXDonjonColorMapItem(Items[Index])
  else Result := nil;
end;
{ @end $72A260 }

{ @routine $72A288 TXDonjonColorMapCollection_GetDonjonColorMapItemByName }
function TXDonjonColorMapCollection.GetDonjonColorMapItemByName(const Value: AnsiString): TXDonjonColorMapItem;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetDonjonColorMapItem(I).Name = Value then
    begin
      Result := GetDonjonColorMapItem(I);
      Break;
    end;
end;
{ @end $72A288 }

{ @routine $72A2D8 TXDonjonColorMapCollection_LoadFromFile }
procedure TXDonjonColorMapCollection.LoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
end;
{ @end $72A2D8 }

{ @routine $72A338 TXDonjonColorMapCollection_LoadFromStream }
procedure TXDonjonColorMapCollection.LoadFromStream(Stream: TStream);
var
  Node, Child: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
  Item: TXDonjonColorMapItem;
begin
  if not Assigned(Stream) then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Assigned(Node) then
  begin
    Node := Node.GetChild('DonjonColorMaps');
    if Assigned(Node) then
    begin
      Clear;
      for I := 0 to Node.GetCount - 1 do
      begin
        Child := Node.GetChildByIndex(I);
        Item := AddDonjonColorMapItem;
        Item.LoadFromStruct(Child);
      end;
    end;
  end;
  Parser.Free;
end;
{ @end $72A338 }

procedure TXDonjonColorMapCollection.SaveToFile(const FileName: AnsiString);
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

procedure TXDonjonColorMapCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Parent, Child: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parent := Parser.AddSection(nil, '', '', '').AddChild('DonjonColorMaps');
  for I := 0 to Count - 1 do
  begin
    Child := Parent.AddChild('*');
    GetDonjonColorMapItem(I).SaveToStruct(Child);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $72A3EC TXPatternListItem_Create }
constructor TXPatternListItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  Name := '';
  PatternList := TXPatternFreqs.Create;
end;
{ @end $72A3EC }

{ @routine $72A438 TXPatternListItem_Destroy }
destructor TXPatternListItem.Destroy;
begin
  PatternList.Free;
  inherited Destroy;
end;
{ @end $72A438 }

{ @routine $72A468 TXPatternListItem_LoadFromStruct }
procedure TXPatternListItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    PatternList.LoadFromStruct(Node.GetChild('PatternList'));
  end;
end;
{ @end $72A468 }

procedure TXPatternListItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('Name', Name);
    PatternList.SaveToStruct(Node.AddChild('PatternList'));
  end;
end;

{ @routine $72A500 TXPatternListCollection_Create }
constructor TXPatternListCollection.Create;
begin
  inherited Create(TXPatternListItem);
end;
{ @end $72A500 }

{ @routine $72A53C TXPatternListCollection_Destroy }
destructor TXPatternListCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $72A53C }

{ @routine $72A564 TXPatternListCollection_AddPatternListItem }
function TXPatternListCollection.AddPatternListItem: TXPatternListItem;
begin
  Result := TXPatternListItem(Add);
end;
{ @end $72A564 }

{ @routine $72A570 TXPatternListCollection_GetPatternListItem }
function TXPatternListCollection.GetPatternListItem(Index: Integer): TXPatternListItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXPatternListItem(Items[Index])
  else Result := nil;
end;
{ @end $72A570 }

{ @routine $72A598 TXPatternListCollection_GetPatternListItemByName }
function TXPatternListCollection.GetPatternListItemByName(const Value: AnsiString): TXPatternListItem;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetPatternListItem(I).Name = Value then
    begin
      Result := GetPatternListItem(I);
      Break;
    end;
end;
{ @end $72A598 }

{ @routine $72A5E8 TXPatternListCollection_LoadFromFile }
procedure TXPatternListCollection.LoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
end;
{ @end $72A5E8 }

{ @routine $72A648 TXPatternListCollection_LoadFromStream }
procedure TXPatternListCollection.LoadFromStream(Stream: TStream);
var
  Node, Child: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
  Item: TXPatternListItem;
begin
  if not Assigned(Stream) then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Assigned(Node) then
  begin
    Node := Node.GetChild('CastlePatternLists');
    if Assigned(Node) then
    begin
      Clear;
      for I := 0 to Node.GetCount - 1 do
      begin
        Child := Node.GetChildByIndex(I);
        Item := AddPatternListItem;
        Item.LoadFromStruct(Child);
      end;
    end;
  end;
  Parser.Free;
end;
{ @end $72A648 }

procedure TXPatternListCollection.SaveToFile(const FileName: AnsiString);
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

procedure TXPatternListCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Parent, Child: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parent := Parser.AddSection(nil, '', '', '').AddChild('CastlePatternLists');
  for I := 0 to Count - 1 do
  begin
    Child := Parent.AddChild('*');
    GetPatternListItem(I).SaveToStruct(Child);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $72A700 TXCastleTypeItem_Create }
constructor TXCastleTypeItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  Name := '';
  FCastleColorMapName := '';
  FDonjonColorMapName := '';
  FPatternListName := '';
  CastleSchemeList := '';
  ResolvedCastleColorMap := nil;
  ResolvedDonjonColorMap := nil;
  ResolvedPatternList := nil;
  ResolvedCastleSchemeList := nil;
end;
{ @end $72A700 }

{ @routine $72A774 TXCastleTypeItem_Destroy }
destructor TXCastleTypeItem.Destroy;
begin
  inherited Destroy;
end;
{ @end $72A774 }

{ @routine $72A79C TXCastleTypeItem_LoadFromStruct }
procedure TXCastleTypeItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', Name);
    FCastleColorMapName := Node.ReadAsString('CastleColorMap', FCastleColorMapName);
    FDonjonColorMapName := Node.ReadAsString('DonjonColorMap', FDonjonColorMapName);
    FPatternListName := Node.ReadAsString('PatternList', FPatternListName);
    CastleSchemeList := Node.ReadAsString('CastleSchemeList', CastleSchemeList);
  end;
end;
{ @end $72A79C }

procedure TXCastleTypeItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if not Assigned(Node) then Exit;
  Node.WriteAsString('Name', Name);
  Node.WriteAsString('CastleColorMap', FCastleColorMapName);
  Node.WriteAsString('DonjonColorMap', FDonjonColorMapName);
  Node.WriteAsString('PatternList', FPatternListName);
  Node.WriteAsString('CastleSchemeList', CastleSchemeList);
end;

{ @routine $72A8F0 TXCastleTypeCollection_Create }
constructor TXCastleTypeCollection.Create;
begin
  inherited Create(TXCastleTypeItem);
end;
{ @end $72A8F0 }

{ @routine $72A92C TXCastleTypeCollection_Destroy }
destructor TXCastleTypeCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $72A92C }

{ @routine $72A954 TXCastleTypeCollection_AddCastleTypeItem }
function TXCastleTypeCollection.AddCastleTypeItem: TXCastleTypeItem;
begin
  Result := TXCastleTypeItem(Add);
end;
{ @end $72A954 }
{ @routine $72A960 TXCastleTypeCollection_GetCastleTypeItem }
function TXCastleTypeCollection.GetCastleTypeItem(Index: Integer): TXCastleTypeItem;
begin
  if (Index > -1) and (Index < Count) then Result := TXCastleTypeItem(Items[Index])
  else Result := nil;
end;
{ @end $72A960 }

{ @routine $72A988 TXCastleTypeCollection_GetCastleTypeItemByName }
function TXCastleTypeCollection.GetCastleTypeItemByName(Value: AnsiString): TXCastleTypeItem;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetCastleTypeItem(I).Name = Value then
    begin
      Result := GetCastleTypeItem(I);
      Break;
    end;
end;
{ @end $72A988 }

{ @routine $72AA14 TXCastleTypeCollection_LoadFromFile }
procedure TXCastleTypeCollection.LoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
end;
{ @end $72AA14 }

{ @routine $72AA74 TXCastleTypeCollection_LoadFromStream }
procedure TXCastleTypeCollection.LoadFromStream(Stream: TStream);
var
  Node, Child: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
  Item: TXCastleTypeItem;
begin
  if not Assigned(Stream) then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Assigned(Node) then
  begin
    Node := Node.GetChild('CastleTypes');
    if Assigned(Node) then
    begin
      Clear;
      for I := 0 to Node.GetCount - 1 do
      begin
        Child := Node.GetChildByIndex(I);
        Item := AddCastleTypeItem;
        Item.LoadFromStruct(Child);
      end;
    end;
  end;
  Parser.Free;
end;
{ @end $72AA74 }

procedure TXCastleTypeCollection.SaveToFile(const FileName: AnsiString);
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

procedure TXCastleTypeCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Parent, Child: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parent := Parser.AddSection(nil, '', '', '').AddChild('CastleTypes');
  for I := 0 to Count - 1 do
  begin
    Child := Parent.AddChild('*');
    GetCastleTypeItem(I).SaveToStruct(Child);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $72AB24 TXCastleGenerator_Create }
constructor TXCastleGenerator.Create;
begin
  Project := nil;
  VariationsFileName := '';
  DonjonsFileName := '';
  PatternsFileName := '';
  SchemesFileName := '';
  CastleTypesFileName := '';
  WallSouth := 0;
  WallNorth := 0;
  WallWest := 0;
  WallEast := 0;
  WallPercent := 100;
  SchemeScale := 0;
  WallMaskRadius := 0;
  GatesMaskRadius := 0;
  FillColor := 0;
  PatternColor := 0;
  CastleColorMaps := TXCastleColorMapCollection.Create;
  DonjonColorMaps := TXDonjonColorMapCollection.Create;
  Patterns := TXPatternListCollection.Create;
  Schemes := TXCastleSchemesCollection.Create;
  CastleTypes := TXCastleTypeCollection.Create;
  Towers := TXSchemeTowerList.Create;
  WallConnection := TXSchemeTower.Create;
  WallPixels := 0;
  ConnectionPixels := 0;
  SchemeWidth := 0;
  SchemeHeight := 0;
  Donjons := TXSchemeDonjonList.Create;
  with RoadPointsColor do
  begin
    Red := 0;
    Green := 0;
    Blue := 0;
  end;
  with RoadConnectionsColor do
  begin
    Red := 0;
    Green := 0;
    Blue := 0;
  end;
  RoadDecalSetName := '';
  RoadDecalSet := nil;
  Roads := TXDecalTrackNodeList.Create;
  BaseCastleName := '';
  CastleCenter := AffineVectorMake(0, 0, 0);
  SchemeMask := nil;
  CastleTypeName := '';
  SelectedCastleType := nil;
  SelectedScheme := nil;
  Bitmap := nil;
end;
{ @end $72AB24 }

{ @routine $72ACF8 TXCastleGenerator_Destroy }
destructor TXCastleGenerator.Destroy;
begin
  DonjonColorMaps.Free;
  CastleColorMaps.Free;
  Patterns.Free;
  Schemes.Free;
  CastleTypes.Free;
  Towers.Free;
  WallConnection.Free;
  Donjons.Free;
  Roads.Free;
  SchemeMask := nil;
  Bitmap.Free;
  inherited Destroy;
end;
{ @end $72ACF8 }

{ @routine $72AD84 TXCastleGenerator_GetPatternMapValue }
function TXCastleGenerator.GetPatternMapValue(X, Y: Integer): Boolean;
begin
  if (X <= High(SchemeMask)) and (Y <= High(SchemeMask[X])) then
    Result := SchemeMask[X, Y]
  else Result := False;
end;
{ @end $72AD84 }

{ @routine $72ADC4 TXCastleGenerator_AfterLoad }
procedure TXCastleGenerator.AfterLoad;
var
  SetIndex, BlockIndex, MapIndex, VariationIndex: Integer;
  Castle: TXCastleItem;
begin
  for MapIndex := 0 to CastleColorMaps.Count - 1 do
    for SetIndex := 0 to CastleColorMaps.GetCastleColorMapItem(MapIndex).CastleBlockSetList.Count - 1 do
      for BlockIndex := 0 to CastleColorMaps.GetCastleColorMapItem(MapIndex).CastleBlockSetList.GetCastleBlockSet(SetIndex).Count - 1 do
        with CastleColorMaps.GetCastleColorMapItem(MapIndex).CastleBlockSetList.GetCastleBlockSet(SetIndex).GetCastleBlockItem(BlockIndex) do
        begin
          Castle := TXProject(Project).WallConstructor.CastleTypes.GetCastleByName(CastleName);
          if Castle <> nil then
          begin
            Block := Castle.MainWallBlocks.GetMainWallBlockByName(BlockName);
            if Block <> nil then
              for VariationIndex := 0 to Variations.Count - 1 do
                Variations.GetVariationItem(VariationIndex).VariationItem := TXMainWallBlockItem(Block).BlockVariations.
                  GetBlockVariationByName(Variations.GetVariationItem(VariationIndex).VariationName);
          end;
        end;
  for SetIndex := 0 to DonjonColorMaps.Count - 1 do
    for VariationIndex := 0 to DonjonColorMaps.GetDonjonColorMapItem(SetIndex).DonjonColorList.Count - 1 do
      for BlockIndex := 0 to DonjonColorMaps.GetDonjonColorMapItem(SetIndex).DonjonColorList.GetDonjonColor(VariationIndex).DonjonPatterns.Count - 1 do
        with DonjonColorMaps.GetDonjonColorMapItem(SetIndex).DonjonColorList.GetDonjonColor(VariationIndex).DonjonPatterns.GetPatternFreq(BlockIndex) do
          ResolvedPattern := TXProject(Project).Resources.PatternCollection.GetPatternByName(PatternName);
  for SetIndex := 0 to Patterns.Count - 1 do
    for VariationIndex := 0 to Patterns.GetPatternListItem(SetIndex).PatternList.Count - 1 do
      with Patterns.GetPatternListItem(SetIndex).PatternList.GetPatternFreq(VariationIndex) do
        ResolvedPattern := TXProject(Project).Resources.PatternCollection.GetPatternByName(PatternName);
  for SetIndex := 0 to CastleTypes.Count - 1 do
    with CastleTypes.GetCastleTypeItem(SetIndex) do
    begin
      ResolvedCastleColorMap := CastleColorMaps.GetCastleColorMapItemByName(CastleColorMapName);
      ResolvedDonjonColorMap := DonjonColorMaps.GetDonjonColorMapItemByName(DonjonColorMapName);
      ResolvedPatternList := Patterns.GetPatternListItemByName(PatternListName);
      ResolvedCastleSchemeList := Schemes.GetCastleSchemesItemByName(CastleSchemeList);
    end;
  RoadDecalSet := TXProject(Project).DecalSetManager.DecalSetList.GetDecalSetByName(RoadDecalSetName);
end;
{ @end $72ADC4 }

{ @routine $72B0B0 TXCastleGenerator_LoadFromFile }
procedure TXCastleGenerator.LoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
end;
{ @end $72B0B0 }

{ @routine $72B110 TXCastleGenerator_LoadFromStream }
procedure TXCastleGenerator.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node, PatternsNode: TOSWParserStruct;
  R, G, B: Integer;
  UnusedLocal: array[0..3] of Byte; // Four bytes precede the FPC exception frame.
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    Node := Parser.GetSection(0);
    if Assigned(Node) then
    begin
      VariationsFileName := Node.ReadAsString('VariationsFileName', VariationsFileName);
      DonjonsFileName := Node.ReadAsString('DonjonsFileName', DonjonsFileName);
      PatternsFileName := Node.ReadAsString('PatternsFileName', PatternsFileName);
      SchemesFileName := Node.ReadAsString('SchemesFileName', SchemesFileName);
      CastleTypesFileName := Node.ReadAsString('CastleTypesFileName', CastleTypesFileName);
      WallSouth := Node.ReadAsInteger('WallSouth', WallSouth);
      WallNorth := Node.ReadAsInteger('WallNorth', WallNorth);
      WallWest := Node.ReadAsInteger('WallWest', WallWest);
      WallEast := Node.ReadAsInteger('WallEast', WallEast);
      WallPercent := Node.ReadAsSingle('WallPercent', WallPercent);
      SchemeScale := Node.ReadAsSingle('SchemeScale', SchemeScale);
      WallMaskRadius := Node.ReadAsInteger('WallMaskRadius', WallMaskRadius);
      GatesMaskRadius := Node.ReadAsInteger('GatesMaskRadius', GatesMaskRadius);
      R := Node.ReadAsInteger('FillColor.Red', 0);
      G := Node.ReadAsInteger('FillColor.Green', 0);
      B := Node.ReadAsInteger('FillColor.Blue', 0);
      FillColor := (G shl 8) + R + (B shl 16);
      R := Node.ReadAsInteger('PatternColor.Red', 0);
      G := Node.ReadAsInteger('PatternColor.Green', 0);
      B := Node.ReadAsInteger('PatternColor.Blue', 0);
      PatternColor := (G shl 8) + R + (B shl 16);
      PatternsNode := Node.GetChild('Patterns');
      with RoadPointsColor do
      begin
        Red := Node.ReadAsInteger('RoadPointsColor.Red', Red);
        Green := Node.ReadAsInteger('RoadPointsColor.Green', Green);
        Blue := Node.ReadAsInteger('RoadPointsColor.Blue', Blue);
      end;
      with RoadConnectionsColor do
      begin
        Red := Node.ReadAsInteger('RoadConnectionsColor.Red', Red);
        Green := Node.ReadAsInteger('RoadConnectionsColor.Green', Green);
        Blue := Node.ReadAsInteger('RoadConnectionsColor.Blue', Blue);
      end;
      RoadDecalSetName := Node.ReadAsString('RoadDecalSetName', RoadDecalSetName);
      CastleColorMaps.LoadFromFile(VariationsFileName);
      DonjonColorMaps.LoadFromFile(DonjonsFileName);
      Patterns.LoadFromFile(PatternsFileName);
      Schemes.LoadFromFile(SchemesFileName);
      CastleTypes.LoadFromFile(CastleTypesFileName);
    end;
    Parser.Free;
    AfterLoad;
  end;
end;
{ @end $72B110 }

procedure TXCastleGenerator.SaveToFile(const FileName: AnsiString);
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

procedure TXCastleGenerator.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  R, G, B: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  Node.WriteAsString('VariationsFileName', VariationsFileName);
  Node.WriteAsString('DonjonsFileName', DonjonsFileName);
  Node.WriteAsString('PatternsFileName', PatternsFileName);
  Node.WriteAsString('SchemesFileName', SchemesFileName);
  Node.WriteAsString('CastleTypesFileName', CastleTypesFileName);
  Node.WriteAsInteger('WallSouth', WallSouth);
  Node.WriteAsInteger('WallNorth', WallNorth);
  Node.WriteAsInteger('WallWest', WallWest);
  Node.WriteAsInteger('WallEast', WallEast);
  Node.WriteAsSingle('WallPercent', WallPercent);
  Node.WriteAsSingle('SchemeScale', SchemeScale);
  Node.WriteAsSingle('WallMaskRadius', WallMaskRadius);
  Node.WriteAsSingle('GatesMaskRadius', GatesMaskRadius);
  B := FillColor div 65536;
  G := FillColor mod 65536 div 256;
  R := FillColor mod 256;
  Node.WriteAsInteger('FillColor.Red', R);
  Node.WriteAsInteger('FillColor.Green', G);
  Node.WriteAsInteger('FillColor.Blue', B);
  B := PatternColor div 65536;
  G := PatternColor mod 65536 div 256;
  R := PatternColor mod 256;
  Node.WriteAsInteger('PatternColor.Red', R);
  Node.WriteAsInteger('PatternColor.Green', G);
  Node.WriteAsInteger('PatternColor.Blue', B);
  CastleColorMaps.SaveToFile(VariationsFileName);
  DonjonColorMaps.SaveToFile(DonjonsFileName);
  Patterns.SaveToFile(PatternsFileName);
  Schemes.SaveToFile(SchemesFileName);
  CastleTypes.SaveToFile(CastleTypesFileName);
  Parser.SaveToStream(Stream);
  Parser.Free;
  AfterLoad;
end;

{ @routine $72B70C TXCastleGenerator_Prepare }
procedure TXCastleGenerator.Prepare;
var
  Index: Integer;
begin
  SelectedCastleType := nil;
  SelectedScheme := nil;
  SelectedCastleType := CastleTypes.GetCastleTypeItemByName(CastleTypeName);
  if Assigned(SelectedCastleType) and Assigned(SelectedCastleType.ResolvedCastleSchemeList) and
     (SelectedCastleType.ResolvedCastleSchemeList.Schemes.Count > 0) then
  begin
    Index := Random(SelectedCastleType.ResolvedCastleSchemeList.Schemes.Count);
    SelectedScheme := SelectedCastleType.ResolvedCastleSchemeList.Schemes.GetCastleScheme(Index);
  end;
end;
{ @end $72B70C }

{ @routine $72B780 TXCastleGenerator_UnPrepare }
procedure TXCastleGenerator.UnPrepare;
begin
  Towers.Clean;
  Donjons.Clean;
  Roads.Clean;
  SetLength(SchemeMask, 0, 0);
  CastleTypeName := '';
  SelectedCastleType := nil;
  SelectedScheme := nil;
end;
{ @end $72B780 }

{ @routine $72B7D8 TXCastleGenerator_RecognizeCastle }
procedure TXCastleGenerator.RecognizeCastle;
var
  Donjon: TXSchemeDonjon;
  Tower, FirstTower, SecondTower: TXSchemeTower;
  Block: TXCastleBlock;
  Variation: TXVariationItem;
  Color: TColor;
  Red, Green, Blue, X, Y, Right, Bottom, I: Integer;
  X1, X2, Y1: Integer;
  RoadNode: TXDecalTrackNode;
  Name: AnsiString; // The color-map receiver also has a Name field.
  Position: TAffineVector;
begin
  if SelectedScheme = nil then Exit;
  SchemeWidth := Bitmap.Width;
  SchemeHeight := Bitmap.Height;
  Initialize;
  for X := 0 to Bitmap.Width - 1 do
    for Y := 0 to Bitmap.Height - 1 do
    begin
      Color := CastleGetPixel(Bitmap, X, Y);
      Blue := Color div 65536;
      Green := Color mod 65536 div 256;
      Red := Color mod 256;
      if Color = PatternColor then SchemeMask[X, Y] := True;
      with SelectedCastleType.ResolvedCastleColorMap do
        for I := 0 to CastleBlockSetList.Count - 1 do
          if (CastleBlockSetList.GetCastleBlockSet(I).Red = Red) and
             (CastleBlockSetList.GetCastleBlockSet(I).Green = Green) and
             (CastleBlockSetList.GetCastleBlockSet(I).Blue = Blue) and
             (CastleBlockSetList.GetCastleBlockSet(I).Count > 0) then
          begin
            Name := CastleBlockSetList.GetCastleBlockSet(I).GetCastleBlockItem(0).BlockName;
            if TXProject(Project).WallConstructor.CastleTypes.GetMainWallBlockByName(Name).FBlockType <> btWall then
            begin
              BaseCastleName := CastleBlockSetList.GetCastleBlockSet(I).GetCastleBlockItem(0).CastleName;
              Block := GetRandomCastleBlock(CastleBlockSetList.GetCastleBlockSet(I));
              Variation := GetRandomVariation(Block.Variations);
              Tower := Towers.AddSchemeTower;
              Tower.Red := Red;
              Tower.Green := Green;
              Tower.Blue := Blue;
              for Right := X to Bitmap.Width - 1 do
                if CastleGetPixel(Bitmap, Right, Y) <> Color then Break;
              for Bottom := Y to Bitmap.Height - 1 do
                if CastleGetPixel(Bitmap, X, Bottom) <> Color then Break;
              Tower.X := (X + Right) / 2 - (Bitmap.Width + 1) / 2;
              Tower.Z := (Y + Bottom) / 2 - (Bitmap.Height + 1) / 2;
              Tower.PixelX := (X + Right) div 2;
              Tower.PixelY := (Y + Bottom) div 2;
              Tower.Block := TXMainWallBlockItem(Block.Block);
              Tower.Variation := Variation.VariationItem;
              CastleFloodFill(Bitmap, X, Y, Color, FillColor);
            end;
          end;
      with SelectedCastleType.ResolvedDonjonColorMap.DonjonColorList do
        for I := 0 to Count - 1 do
          if (GetDonjonColor(I).Red = Red) and (GetDonjonColor(I).Green = Green) and (GetDonjonColor(I).Blue = Blue) then
          begin
            Donjon := Donjons.AddSchemeDonjon;
            for Right := X to Bitmap.Width - 1 do
              if CastleGetPixel(Bitmap, Right, Y) <> Color then Break;
            for Bottom := Y to Bitmap.Height - 1 do
              if CastleGetPixel(Bitmap, X, Bottom) <> Color then Break;
            Donjon.X := (X + Right) / 2 - (Bitmap.Width + 1) / 2;
            Donjon.Z := (Y + Bottom) / 2 - (Bitmap.Height + 1) / 2;
            Donjon.PixelX := (X + Right) div 2;
            Donjon.PixelY := (Y + Bottom) div 2;
            Donjon.Patterns := GetDonjonColor(I).DonjonPatterns;
            CastleFloodFill(Bitmap, X, Y, Color, FillColor);
          end;
      if (Red = RoadPointsColor.Red) and (Green = RoadPointsColor.Green) and
         (Blue = RoadPointsColor.Blue) then
      begin
        for Right := X to Bitmap.Width - 1 do
          if CastleGetPixel(Bitmap, Right, Y) <> Color then Break;
        for Bottom := Y to Bitmap.Height - 1 do
          if CastleGetPixel(Bitmap, X, Bottom) <> Color then Break;
        RoadNode := Roads.AddDecalTrackNode;
        RoadNode.SetPosition(AffineVectorMake((X + Right) / 2, 0, (Y + Bottom) / 2));
        CastleFloodFill(Bitmap, X, Y, Color, FillColor);
      end;
    end;
  for X := 0 to Towers.Count - 1 do
    for Y := X + 1 to Towers.Count - 1 do
    begin
      FirstTower := Towers.GetSchemeTower(X);
      SecondTower := Towers.GetSchemeTower(Y);
      if IsConnected(FirstTower, SecondTower) then
      begin
        FirstTower.Neighbours.Add(SecondTower);
        SecondTower.Neighbours.Add(FirstTower);
      end;
    end;
  for X := 0 to Roads.Count - 1 do
    for Y := X + 1 to Roads.Count - 1 do
      if IsConnected(Roads.GetDecalTrackNode(X), Roads.GetDecalTrackNode(Y), RoadConnectionsColor) then
      begin
        Roads.GetDecalTrackNode(X).Links.Add(Roads.GetDecalTrackNode(Y));
        Roads.GetDecalTrackNode(X).LinkNames.Add(Roads.GetDecalTrackNode(Y).Name);
        Roads.GetDecalTrackNode(Y).Links.Add(Roads.GetDecalTrackNode(X));
        Roads.GetDecalTrackNode(Y).LinkNames.Add(Roads.GetDecalTrackNode(X).Name);
      end;
  for X := 0 to Roads.Count - 1 do
  begin
    Position[0] := Roads.GetDecalTrackNode(X).Position[0] - (Bitmap.Width + 1) / 2;
    Position[1] := 0;
    Position[2] := Roads.GetDecalTrackNode(X).Position[2] - (Bitmap.Height + 1) / 2;
    Roads.GetDecalTrackNode(X).SetPosition(Position);
    Roads.GetDecalTrackNode(X).SetPosition(VectorScale(Roads.GetDecalTrackNode(X).Position, SchemeScale));
  end;
end;
{ @end $72B7D8 }

{ @routine $72C0C0 TXCastleGenerator_FindCastleBlockItems }
procedure TXCastleGenerator.FindCastleBlockItems;
begin
end;
{ @end $72C0C0 }

{ @routine $72C0C4 TXCastleGenerator_GenerateCastleScheme }
procedure TXCastleGenerator.GenerateCastleScheme;
begin
  RecognizeCastle;
  FindCastleBlockItems;
end;
{ @end $72C0C4 }

{ @routine $72C0D8 TXCastleGenerator_GetRandomCastleBlock }
function TXCastleGenerator.GetRandomCastleBlock(Blocks: TXCastleBlockSet): TXCastleBlock;
var
  I: Integer;
  Position, Sum: Single;
begin
  Sum := 0;
  for I := 0 to Blocks.Count - 1 do Sum := Sum + Blocks.GetCastleBlockItem(I).Frequency;
  if Sum = 0 then Result := Blocks.GetCastleBlockItem(Random(Blocks.Count))
  else
  begin
    Position := Random * Sum;
    Sum := 0;
    for I := 0 to Blocks.Count - 1 do
    begin
      Sum := Sum + Blocks.GetCastleBlockItem(I).Frequency;
      if Sum >= Position then Break;
    end;
    Result := Blocks.GetCastleBlockItem(I);
  end;
end;
{ @end $72C0D8 }

{ @routine $72C18C TXCastleGenerator_GetRandomVariation }
function TXCastleGenerator.GetRandomVariation(Variations: TXVariationsCollection): TXVariationItem;
var
  I: Integer;
  Position, Sum: Single;
begin
  Sum := 0;
  for I := 0 to Variations.Count - 1 do Sum := Sum + Variations.GetVariationItem(I).Frequency;
  if Sum = 0 then
  begin
    Result := Variations.GetVariationItem(Random(Variations.Count));
    Exit;
  end;
  Position := Random * Sum;
  Sum := 0;
  for I := 0 to Variations.Count - 1 do
  begin
    Sum := Sum + Variations.GetVariationItem(I).Frequency;
    if Sum >= Position then Break;
  end;
  Result := Variations.GetVariationItem(I);
end;
{ @end $72C18C }

{ @routine $72C250 TXCastleGenerator_IsConnected }
function TXCastleGenerator.IsConnected(First, Second: TXSchemeTower): Boolean;
var
  SelectedBlock: TXCastleBlock;
  SelectedVariation: TXVariationItem;
  X, Y, X1, X2, Y1, Y2, Red, Green, Blue: Integer;
  Color, LastColor: TColor;
  BlockIndex: Integer;
  LineX, LineY: Single;
  CrossedFill, Found: Boolean;
begin
  if (Bitmap.Width > 0) and (Bitmap.Height > 0) then
  begin
    X1 := First.PixelX;
    X2 := Second.PixelX;
    Y1 := First.PixelY;
    Y2 := Second.PixelY;
    WallPixels := 0;
    ConnectionPixels := 0;
    CrossedFill := False;
    SelectedBlock := nil;
    SelectedVariation := nil;
    if X1 = X2 then
    begin
      X := X1;
      if Y1 > Y2 then
      begin
        Y1 := Y1 + Y2;
        Y2 := Y1 - Y2;
        Y1 := Y1 - Y2;
      end;
      Found := False;
      LastColor := -1;
      for Y := Y1 to Y2 do
      begin
        Color := CastleGetPixel(Bitmap, X, Y);
        if Color <> LastColor then
        begin
          Blue := Color div 65536;
          Green := Color mod 65536 div 256;
          Red := Color mod 256;
          Found := False;
          for BlockIndex := 0 to SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.Count - 1 do
            if SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockSet(BlockIndex).Red = Red then
            begin
              Found := True;
              Break;
            end;
          LastColor := Color;
          if Found then Break;
        end;
      end;
      if Found then
      begin
        SelectedBlock := GetRandomCastleBlock(SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockSet(BlockIndex));
        SelectedVariation := GetRandomVariation(SelectedBlock.Variations);
        Color := LastColor;
        WallPixels := 0;
        ConnectionPixels := 0;
        for Y := Y1 to Y2 do
        begin
          if CastleGetPixel(Bitmap, X, Y) = FillColor then
          begin
            if WallPixels > 0 then CrossedFill := True;
          end
          else
          begin
            if CrossedFill then
            begin
              WallPixels := 0;
              ConnectionPixels := 1;
              Break;
            end;
            if Color = CastleGetPixel(Bitmap, X, Y) then WallPixels := WallPixels + 1;
            ConnectionPixels := ConnectionPixels + 1;
          end;
        end;
      end;
    end
    else if Y1 = Y2 then
    begin
      Y := Y1;
      if X1 > X2 then
      begin
        X1 := X1 + X2;
        X2 := X1 - X2;
        X1 := X1 - X2;
      end;
      LastColor := -1;
      Found := False;
      for X := X1 to X2 do
      begin
        Color := CastleGetPixel(Bitmap, X, Y);
        if Color <> LastColor then
        begin
          Blue := Color div 65536;
          Green := Color mod 65536 div 256;
          Red := Color mod 256;
          Found := False;
          for BlockIndex := 0 to SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.Count - 1 do
            if SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockSet(BlockIndex).Red = Red then
            begin
              Found := True;
              Break;
            end;
          LastColor := Color;
          if Found then Break;
        end;
      end;
      if Found then
      begin
        SelectedBlock := GetRandomCastleBlock(SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockSet(BlockIndex));
        SelectedVariation := GetRandomVariation(SelectedBlock.Variations);
        Color := LastColor;
        WallPixels := 0;
        for X := X1 to X2 do
        begin
          if CastleGetPixel(Bitmap, X, Y) = FillColor then
          begin
            if WallPixels > 0 then CrossedFill := True;
          end
          else
          begin
            if CrossedFill then
            begin
              WallPixels := 0;
              ConnectionPixels := 1;
              Break;
            end;
            if Color = CastleGetPixel(Bitmap, X, Y) then WallPixels := WallPixels + 1;
            ConnectionPixels := ConnectionPixels + 1;
          end;
        end;
      end;
    end
    else if Abs(X2 - X1) > Abs(Y2 - Y1) then
    begin
      LineY := 1 / (Y1 - X1 * (Y2 - Y1) / (X2 - X1));
      LineX := -LineY * (Y2 - Y1) / (X2 - X1);
      if X1 > X2 then
      begin
        X1 := X1 + X2;
        X2 := X1 - X2;
        X1 := X1 - X2;
        Y1 := Y1 + Y2;
        Y2 := Y1 - Y2;
        Y1 := Y1 - Y2;
      end;
      LastColor := -1;
      Found := False;
      for X := X1 to X2 do
      begin
        Y := OSWGeometry.Floor((1 - X * LineX) / LineY);
        Color := CastleGetPixel(Bitmap, X, Y);
        if Color <> LastColor then
        begin
          Blue := Color div 65536;
          Green := Color mod 65536 div 256;
          Red := Color mod 256;
          Found := False;
          for BlockIndex := 0 to SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.Count - 1 do
            if SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockSet(BlockIndex).Red = Red then
            begin
              Found := True;
              Break;
            end;
          LastColor := Color;
          if Found then Break;
        end;
      end;
      if Found then
      begin
        SelectedBlock := GetRandomCastleBlock(SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockSet(BlockIndex));
        SelectedVariation := GetRandomVariation(SelectedBlock.Variations);
        Color := LastColor;
        WallPixels := 0;
        for X := X1 to X2 do
        begin
          Y := OSWGeometry.Floor((1 - X * LineX) / LineY);
          if CastleGetPixel(Bitmap, X, Y) = FillColor then
          begin
            if WallPixels > 0 then CrossedFill := True;
          end
          else
          begin
            if CrossedFill then
            begin
              WallPixels := 0;
              ConnectionPixels := 1;
              Break;
            end;
            if Color = CastleGetPixel(Bitmap, X, Y) then WallPixels := WallPixels + 1;
            ConnectionPixels := ConnectionPixels + 1;
          end;
        end;
      end;
    end
    else if Abs(X2 - X1) <= Abs(Y2 - Y1) then
    begin
      LineY := 1 / (Y1 - X1 * (Y2 - Y1) / (X2 - X1));
      LineX := -LineY * (Y2 - Y1) / (X2 - X1);
      if Y1 > Y2 then
      begin
        X1 := X1 + X2;
        X2 := X1 - X2;
        X1 := X1 - X2;
        Y1 := Y1 + Y2;
        Y2 := Y1 - Y2;
        Y1 := Y1 - Y2;
      end;
      LastColor := -1;
      Found := False;
      for Y := Y1 to Y2 do
      begin
        X := OSWGeometry.Floor((1 - Y * LineY) / LineX);
        Color := CastleGetPixel(Bitmap, X, Y);
        if Color <> LastColor then
        begin
          Blue := Color div 65536;
          Green := Color mod 65536 div 256;
          Red := Color mod 256;
          Found := False;
          for BlockIndex := 0 to SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.Count - 1 do
            if SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockSet(BlockIndex).Red = Red then
            begin
              Found := True;
              Break;
            end;
          LastColor := Color;
          if Found then Break;
        end;
      end;
      if Found then
      begin
        SelectedBlock := GetRandomCastleBlock(SelectedCastleType.ResolvedCastleColorMap.CastleBlockSetList.GetCastleBlockSet(BlockIndex));
        SelectedVariation := GetRandomVariation(SelectedBlock.Variations);
        WallPixels := 0;
        for Y := Y1 to Y2 do
        begin
          X := OSWGeometry.Floor((1 - Y * LineY) / LineX);
          if CastleGetPixel(Bitmap, X, Y) = FillColor then
          begin
            if WallPixels > 0 then CrossedFill := True;
          end
          else
          begin
            if CrossedFill then
            begin
              WallPixels := 0;
              ConnectionPixels := 1;
              Break;
            end;
            if Color = CastleGetPixel(Bitmap, X, Y) then WallPixels := WallPixels + 1;
            ConnectionPixels := ConnectionPixels + 1;
          end;
        end;
      end;
    end;
    if Found and (WallPercent / 100 < WallPixels / ConnectionPixels) then
    begin
      Result := True;
      with WallConnection do
      begin
        Blue := Color div 65536;
        Green := Color mod 65536 div 256;
        Red := Color mod 256;
        Block := TXMainWallBlockItem(SelectedBlock.Block);
        Variation := SelectedVariation.VariationItem;
        Direction := GetDirectionByBlueComponent(Blue);
      end;
    end
    else Result := False;
  end;
end;
{ @end $72C250 }

{ @routine $72CB98 TXCastleGenerator_IsRoadConnected }
function TXCastleGenerator.IsConnected(First, Second: TXTrackNode;
  Color: TXColor): Boolean; // @identity IsRoadConnected
var
  CrossedFill: Boolean;
  X2, Red, Green, Blue: Integer;
  LineX, LineY: Single;
  Y1, X1, Y2, X, Y: Integer;
  PixelColor: TColor;
begin
  if (Bitmap.Width > 0) and (Bitmap.Height > 0) then
  begin
    X1 := OSWGeometry.Round(First.Position[0]);
    X2 := OSWGeometry.Round(Second.Position[0]);
    Y1 := OSWGeometry.Round(First.Position[2]);
    Y2 := OSWGeometry.Round(Second.Position[2]);
    WallPixels := 0;
    ConnectionPixels := 0;
    CrossedFill := False;
    if X1 = X2 then
    begin
      X := X1;
      if Y1 > Y2 then
      begin
        Y1 := Y1 + Y2;
        Y2 := Y1 - Y2;
        Y1 := Y1 - Y2;
      end;
      WallPixels := 0;
      ConnectionPixels := 0;
      for Y := Y1 to Y2 do
      begin
        PixelColor := CastleGetPixel(Bitmap, X, Y);
        Blue := PixelColor div 65536;
        Green := PixelColor mod 65536 div 256;
        Red := PixelColor mod 256;
        if PixelColor = FillColor then
        begin
          if WallPixels > 0 then CrossedFill := True;
        end
        else
        begin
          if CrossedFill then
          begin
            WallPixels := 0;
            ConnectionPixels := 1;
            Break;
          end;
          if (Red = Color.Red) and (Green = Color.Green) and (Blue = Color.Blue) then WallPixels := WallPixels + 1;
          ConnectionPixels := ConnectionPixels + 1;
        end;
      end;
    end
    else if Y1 = Y2 then
    begin
      Y := Y1;
      if X1 > X2 then
      begin
        X1 := X1 + X2;
        X2 := X1 - X2;
        X1 := X1 - X2;
      end;
      WallPixels := 0;
      for X := X1 to X2 do
      begin
        PixelColor := CastleGetPixel(Bitmap, X, Y);
        Blue := PixelColor div 65536;
        Green := PixelColor mod 65536 div 256;
        Red := PixelColor mod 256;
        if PixelColor = FillColor then
        begin
          if WallPixels > 0 then CrossedFill := True;
        end
        else
        begin
          if CrossedFill then
          begin
            WallPixels := 0;
            ConnectionPixels := 1;
            Break;
          end;
          if (Red = Color.Red) and (Green = Color.Green) and (Blue = Color.Blue) then WallPixels := WallPixels + 1;
          ConnectionPixels := ConnectionPixels + 1;
        end;
      end;
    end
    else
    begin
      if X2 - X1 > Y2 - Y1 then
      begin
        LineY := 1 / (Y1 - X1 * (Y2 - Y1) / (X2 - X1));
        LineX := -LineY * (Y2 - Y1) / (X2 - X1);
        if X1 > X2 then
        begin
          X1 := X1 + X2;
          X2 := X1 - X2;
          X1 := X1 - X2;
          Y1 := Y1 + Y2;
          Y2 := Y1 - Y2;
          Y1 := Y1 - Y2;
        end;
        WallPixels := 0;
        for X := X1 to X2 do
        begin
          Y := OSWGeometry.Floor((1 - X * LineX) / LineY);
          PixelColor := CastleGetPixel(Bitmap, X, Y);
          Blue := PixelColor div 65536;
          Green := PixelColor mod 65536 div 256;
          Red := PixelColor mod 256;
          if PixelColor = FillColor then
          begin
            if WallPixels > 0 then CrossedFill := True;
          end
          else
          begin
            if CrossedFill then
            begin
              WallPixels := 0;
              ConnectionPixels := 1;
              Break;
            end;
            if (Red = Color.Red) and (Green = Color.Green) and (Blue = Color.Blue) then WallPixels := WallPixels + 1;
            ConnectionPixels := ConnectionPixels + 1;
          end;
        end;
      end
      else if X2 - X1 <= Y2 - Y1 then
      begin
        LineY := 1 / (Y1 - X1 * (Y2 - Y1) / (X2 - X1));
        LineX := -LineY * (Y2 - Y1) / (X2 - X1);
        if Y1 > Y2 then
        begin
          X1 := X1 + X2;
          X2 := X1 - X2;
          X1 := X1 - X2;
          Y1 := Y1 + Y2;
          Y2 := Y1 - Y2;
          Y1 := Y1 - Y2;
        end;
        WallPixels := 0;
        for Y := Y1 to Y2 do
        begin
          X := OSWGeometry.Floor((1 - Y * LineY) / LineX);
          PixelColor := CastleGetPixel(Bitmap, X, Y);
          Blue := PixelColor div 65536;
          Green := PixelColor mod 65536 div 256;
          Red := PixelColor mod 256;
          if PixelColor = FillColor then
          begin
            if WallPixels > 0 then CrossedFill := True;
          end
          else
          begin
            if CrossedFill then
            begin
              WallPixels := 0;
              ConnectionPixels := 1;
              Break;
            end;
            if (Red = Color.Red) and (Green = Color.Green) and (Blue = Color.Blue) then WallPixels := WallPixels + 1;
            ConnectionPixels := ConnectionPixels + 1;
          end;
        end;
      end;
    end;
    if WallPercent / 100 < WallPixels / ConnectionPixels then Result := True
    else Result := False;
  end;
end;
{ @end $72CB98 }

{ @routine $72D130 TXCastleGenerator_GetDirectionByBlueComponent }
function TXCastleGenerator.GetDirectionByBlueComponent(ColorCode: Integer): TAffineVector;
begin
  if ColorCode = WallSouth then Result := ZVector
  else if ColorCode = WallNorth then Result := VectorNegate(ZVector)
  else if ColorCode = WallEast then Result := XVector
  else if ColorCode = WallWest then Result := VectorNegate(XVector)
  else Result := XVector;
end;
{ @end $72D130 }

{ @routine $72D1A8 TXCastleGenerator_Initialize }
procedure TXCastleGenerator.Initialize;
var
  X, Y: Integer;
begin
  SetLength(SchemeMask, SchemeWidth, SchemeHeight);
  for X := 0 to SchemeWidth - 1 do
    for Y := 0 to SchemeHeight - 1 do SchemeMask[X, Y] := False;
end;
{ @end $72D1A8 }

{ @routine $72D200 TXCastleGenerator_MarkTowers }
procedure TXCastleGenerator.MarkTowers;
var
  I, Current: Integer;
  Changed: Boolean;
  Neighbours: TPersistentObjectList;
begin
  if Towers.Count = 0 then Exit;
  for I := 0 to Towers.Count - 1 do Towers.GetSchemeTower(I).Visited := False;
  Changed := True;
  Current := 0;
  Towers.GetSchemeTower(Current).Visited := True;
  while Changed do
  begin
    Changed := False;
    Neighbours := Towers.GetSchemeTower(Current).Neighbours;
    for I := 0 to Neighbours.Count - 1 do
      if not TXSchemeTower(Neighbours.Get(I)).Visited then
      begin
        Changed := True;
        TXSchemeTower(Neighbours.Get(I)).Visited := True;
        Current := Towers.IndexOf(Neighbours.Get(I));
        Break;
      end;
  end;
end;
{ @end $72D200 }

{ @routine $72D2B8 TXCastleGenerator_Random }
function TXCastleGenerator.Random: Single;
var
  Generator: TXMapGenerator;
begin
  if Assigned(Project) then
  begin
    Generator := TXMapGenerator(TXProject(Project).MapGen);
    Generator.Seed := (64525 * Generator.Seed + 1013904223) mod 4294967296;
    Result := Generator.Seed / 4294967296;
  end
  else Result := System.Random;
end;
{ @end $72D2B8 }

{ @routine $72D314 TXCastleGenerator_RandomIndex }
function TXCastleGenerator.Random(Count: Integer): Integer; // @identity RandomIndex
begin
  Result := OSWGeometry.Trunc(Random * Count);
end;
{ @end $72D314 }

// @unit-initialization $72D36C
// @unit-finalization $72D33C
initialization
end.
