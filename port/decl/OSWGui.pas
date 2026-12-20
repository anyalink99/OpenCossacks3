unit OSWGui;
{$I oc3.inc}

{ Classes of the native unit OSWGui declared by the twenty-fifth class witness route (class-metadata-witness-25, META19).
  The GUI controls of the OSW fork of GLScene (native unit OSWGui: RTTI unit name of the class TypeInfo
  0x86722C..0x8679D8, IDR unit name; the hit mask TOSWGuiHitMask by its IDR method prefix). Layouts, types and names
  are those of the accepted source revision
  decomp/recovered/pascal-game-template-bodies-XProgressBar-20261205/OSWGui.pas (which the class witness routes
  cannot select: its TOSWBaseGuiControl names the Integer at +$180 FTag180); here that Integer is FTabOrder
  (descriptive, identifier not evidenced). Every own field is evidenced by installed game code (declarations.json).
  Only the layout is described: the methods stay native. }

interface

uses Classes, Types, OSWVectorTypes, OSWMisc, OSWScene, OSWTexture, OSWSpaceText;

type
  { the horizontal alignment (TypeInfo 0x866EF8, unit OSWGui) }
  TOSWHAlign = (halLeft, halRight, halMiddle, halRightWidth, halParentLeft, halParentRight, halParentMiddle, halParentRightWidth);
  { the vertical alignment (TypeInfo 0x866F88, unit OSWGui) }
  TOSWVAlign = (valTop, valBottom, valMiddle, valBottomHeight, valParentTop, valParentBottom, valParentMiddle, valParentBottomHeight);

  { D4: the blink mode (bits 0/1) and phase (bit 2); descriptive names (accepted revision). }
  TOSWGuiBlinkState = (gbsBlinkHide, gbsBlinkColor, gbsBlinkPhase);
  TOSWGuiBlinkStates = set of TOSWGuiBlinkState;

  { 170: the names of the reader's table 0x8FAD14 (attribute Events). }
  TOSWControlEvent = (ceMouse, ceKeyPress, ceFocuseAble, ceDrag);
  TOSWControlEvents = set of TOSWControlEvent;

  { 171: the mouse buttons (Create sets all three); descriptive names. }
  TOSWGuiMouseButton = (gmbLeft, gmbRight, gmbMiddle);
  TOSWGuiMouseButtons = set of TOSWGuiMouseButton;

  { 214 and 240: the names of the reader's table 0x8FAD24 (attribute FadeOptions). }
  TOSWFadeOption = (foIn, foOut, foFreeze);
  TOSWFadeOptions = set of TOSWFadeOption;

  { The event types of GLScene's GLWindows (B3), with the parameters each dispatcher passes. }
  TOSWGuiMouseAction = procedure(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
    X, Y: Integer) of object;
  TOSWGuiMouseMoveAction = procedure(Sender: TObject; Shift: TShiftState; X, Y: Integer) of object;
  TOSWGuiKeyAction = procedure(Sender: TObject; var Key: Word; Shift: TShiftState) of object;
  TOSWGuiKeyPressAction = procedure(Sender: TObject; var Key: Char) of object;


type
  { Twenty-fifth route (class-metadata-witness-25, META19), second batch: The GUI controls of the OSW fork of GLScene
    (native unit OSWGui: RTTI unit name of the class TypeInfo 0x86722C..0x8679D8, IDR unit name; the hit mask
    TOSWGuiHitMask by its IDR method prefix). Layouts, types and names are those of the accepted source revision
    decomp/recovered/pascal-game-template-bodies-XProgressBar-20261205/OSWGui.pas (which the class witness routes
    cannot select: its TOSWBaseGuiControl names the Integer at +$180 FTag180); here that Integer is FTabOrder
    (descriptive, identifier not evidenced). Every own field is evidenced by installed game code (declarations.json). }
  TOSWGuiHitMask = class(TObject)
  private
    FWidth: Integer;                             { 04 }
    FHeight: Integer;                            { 08 }
    FMask: array of array of Boolean;            { 0C }
    FFileName: String;                           { 10 }
  end;

  TOSWBaseGui = class(TOSWBaseSceneObject)
  private
    FWidth: Integer;                             { A0 }
    FHeight: Integer;                            { A4 }
    FLogicWidth: Integer;                        { A8 }
    FLogicHeight: Integer;                       { AC }
    FCursor: Integer;                            { B0 }
    FVAlign: TOSWVAlign;                         { B4 }
    FHAlign: TOSWHAlign;                         { B5 }
    FPositionX: Integer;                         { B8 }
    FPositionY: Integer;                         { BC }
    FRotation: Single;                           { C0 }
    FNoZWrite: Boolean;                          { C4 }
    FAllowScroll: Boolean;                       { C5 }
    FNoScreenRect: Boolean;                      { C6 }
    FBlinkTime: Single;                          { C8 }
    FBlinkCount: Integer;                        { CC }
    FBlinkInterval: Single;                      { D0 }
    FBlinkState: TOSWGuiBlinkStates;             { D4 }
    FAbsoluteBlend: Single;                      { D8 }
    FUserBlend: Single;                          { DC }
    FUseColor: Boolean;                          { E0 }
    FColor: TVector;                             { E4 }
    FAbsoluteScaleX: Single;                     { F4 }
    FAbsoluteScaleY: Single;                     { F8 }
    FStringTag: String;                          { FC }
    FUpdateBeforeRender: Boolean;                { 100 }
    FIgnoreParentScale: Boolean;                 { 101 }
    FScreenRect: TRect;                          { 102 }
  end;

  TOSWBaseGuiControl = class(TOSWBaseGui)
  private
    FOnMouseDown: TOSWGuiMouseAction;            { 118 }
    FOnMouseMove: TOSWGuiMouseMoveAction;        { 120 }
    FOnMouseUp: TOSWGuiMouseAction;              { 128 }
    FOnMouseEnter: TNotifyEvent;                 { 130 }
    FOnMouseLeave: TNotifyEvent;                 { 138 }
    FOnKeyDown: TOSWGuiKeyAction;                { 140 }
    FOnKeyRepeat: TOSWGuiKeyAction;              { 148 }
    FOnKeyPress: TOSWGuiKeyPressAction;          { 150 }
    FOnKeyUp: TOSWGuiKeyAction;                  { 158 }
    FOnFocusLost: TNotifyEvent;                  { 160 }
    FOnFocusGot: TNotifyEvent;                   { 168 }
    FEvents: TOSWControlEvents;                  { 170 }
    FMouseButtons: TOSWGuiMouseButtons;          { 171 }
    FGuiName: String;                            { 174 }
    FInherited: String;                          { 178 }
    FHint: String;                               { 17C }
    FTabOrder: Integer;                          { 180 }
    FHitMask: TOSWGuiHitMask;                    { 184 }
  end;

  TOSWBaseGuiTextControl = class(TOSWBaseGuiControl)
  private
    FTextVAlign: TOSWVAlign;                     { 188 }
    FTextHAlign: TOSWHAlign;                     { 189 }
    FTextOffsetX: Integer;                       { 18C }
    FTextOffsetY: Integer;                       { 190 }
    FBitmapFont: TOSWUpdateAbleComponent;        { 194 TOSWCustomBitmapFont }
    FSpaceText: TOSWSpaceText;       { 198 TOSWSpaceText }
    FTextColor: TVector;                         { 19C }
    FTextBlinkColor: TVector;                    { 1AC }
    FFontName: String;                           { 1BC }
    FCaption: String;                            { 1C0 }
    FCaptionW: WideString;                       { 1C4 }
    FUseCaptionW: Boolean;                       { 1C8 }
    FFormatted: Boolean;                         { 1C9 }
    FFormatColAtt: TVector;                      { 1CC }
    FFormatColInf: TVector;                      { 1DC }
    FFormatColExt: TVector;                      { 1EC }
    FFormatColWar: TVector;                      { 1FC }
  end;

  TOSWDummyGuiControl = class(TOSWBaseGuiControl);

  TOSWImageGuiControl = class(TOSWBaseGuiTextControl)
  private
    FMaterial: TOSWMaterial;                     { 210 }
    FFadeOptions: TOSWFadeOptions;               { 214 }
    FFadeTime: Single;                           { 218 }
    FFadeAutoDestroy: Boolean;                   { 21C }
    FFadeFreezeTime: Single;                     { 220 }
    FFadeCount: Integer;                         { 224 }
    FOnFadeInEnd: TNotifyEvent;                  { 228 }
    FOnFadeOutEnd: TNotifyEvent;                 { 230 }
    FOnFreezeEnd: TNotifyEvent;                  { 238 }
    FFadePhase: TOSWFadeOption;                  { 240 }
    FFadeAlpha: Single;                          { 244 }
    FFadeStarted: Boolean;                       { 248 }
    FTileOffsetX: Integer;                       { 24C }
    FTileOffsetY: Integer;                       { 250 }
    FTileScaleX: Single;                         { 254 }
    FTileScaleY: Single;                         { 258 }
    FMatOffsetX: Integer;                        { 25C }
    FMatOffsetY: Integer;                        { 260 }
  end;

implementation

end.
