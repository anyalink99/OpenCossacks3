unit OSWGui;

{ The GUI controls of the OSW fork of GLScene (native unit OSWGui: IDR unit name and RTTI unit name of the class
  TypeInfo 0x86722c..0x8679d8 and of the enumerations TOSWHAlign 0x866EF8 / TOSWVAlign 0x866F88). This description
  declares the two alignment enumerations (their TypeInfo names and elements) and the first three control classes in
  their native order with their complete field layouts: TOSWBaseGui (VMT 0x867120, parent OSWScene's
  TOSWBaseSceneObject, InstanceSize 0x114), TOSWBaseGuiControl (0x867298, 0x188) and TOSWBaseGuiTextControl (0x867480,
  0x20C). The classes publish nothing of their own (PropCount 2: TComponent's Name and Tag).

  Names: the attribute names of the classes' own XML readers where a field has one (TOSWBaseGui 0x8689D0: Width,
  Height, Cursor, PositionX, PositionY, HAlign, VAlign, LogicWidth, LogicHeight, NoZWrite, Rotation, AllowScroll,
  UserBlend, StringTag; TOSWBaseGuiControl 0x86A2B4: Events (element names of the table 0x8FAD14), Inherited, Hint,
  HitMask; TOSWBaseGuiTextControl 0x86B824: TextHAlign, TextVAlign, TextOffsetX, TextOffsetY, Caption, TextColor,
  TextBlinkColor, FontName, Formatted, FormatColAtt, FormatColInf, FormatColExt, FormatColWar); the event fields take
  the names of their GLScene GLWindows ancestors (owner decision B3); the other names are descriptive (no field name
  reaches the image). Every own field is read or written by a routine of the unit with exactly its width (evidence in
  the experiment's declarations.json). Delphi 7 (record alignment 8) starts the own fields of a class at the parent's
  InstanceSize rounded up to the largest alignment of the class's fields, inherited ones included (8 here: the
  method pointers of TOSWBaseSceneObject and of the controls), so TOSWBaseGuiControl starts at 118 after
  TOSWBaseGui's 114: the dword at 114 is that alignment gap (no instruction of the game or of the Cossacks 3 editor's
  OSWGui addresses it); the lab compile reproduces every offset and the InstanceSizes 114/188/20C.

  TOSWBaseGui (A0..113):
    A0/A4 Width/Height, A8/AC LogicWidth/LogicHeight (Integers: fild, add; the reader 0x8689D0, the stream reader
    0x8688B8 and writer 0x868D54 with 4 bytes each; the slot-44/45 setters 0x8687C0/0x8687C8 write A8/AC), B0 Cursor
    (Integer), B4 VAlign and B5 HAlign (TOSWVAlign/TOSWHAlign: the reader maps the attribute through the name tables
    0x8FACF4/0x8FACD4, 8 names each), B8/BC PositionX/PositionY (Integers), C0 Rotation (Single: fstp/push of the
    reader), C4 NoZWrite and C5 AllowScroll (Booleans; Create: True, True), C6 a Boolean that empties the screen rect
    (the render slot 38 0x869330; Create: False), C8 the blink countdown (Single, slot 12 0x869674 subtracts the
    frame time), CC the blink count (Integer: dec/cmp in 0x869674, setter 0x86911C), D0 the blink interval (Single,
    setter 0x8690C8 clamps it at 0), D4 the blink state (a 1-byte set: bits 0/1 the blink mode (setter 0x868768 masks
    both, getter 0x8687A4), bit 2 the phase toggled by 0x869674), D8 the absolute blend (Single: UserBlend times the
    parent's, 0x869264; Create: 1.0), DC UserBlend (Single), E0 a Boolean that selects E4 (the render routines
    0x86CA14/0x86CC80/0x86CF5C), E4 the control colour (TVector, Create copies clrWhite), F4/F8 the absolute scale
    (Singles: the Scaling coordinates times the parent's, 0x869264), FC StringTag (String, InitTable), 100 a Boolean
    that makes the render slot call 0x54170C first, 101 a Boolean that ignores the parent's scale (0x869264), 102 the
    screen rectangle (Types.TRect, a packed record: dwords at 102/106/10A/10E, IntersectRect 0x407E64 with @102).
  TOSWBaseGuiControl (118..187):
    118..168 eleven event method pointers called by the virtual dispatchers of slots 58..69
    (0x869F38 mouse down, 0x869FE8 mouse move, 0x86A018 mouse up, 0x869F6C/0x869FBC enter/leave, 0x869EA0 key down,
    0x869F10 key repeat, 0x869EF0 key press, 0x869EC8 key up, 0x86A1AC focus lost, 0x86A18C focus got; the parameter
    lists follow the register and stack use of each call); 170 Events (a 1-byte set of the four names of the table
    0x8FAD14, reader 0x86A2B4; bits 0..3 tested in 0x86A67C), 171 the accepted mouse buttons (a 1-byte set, bt in
    0x86A67C; Create: the three buttons), 174 the control's GUI name (String, InitTable; compared by the child lookup
    0x869C40), 178 Inherited and 17C Hint (Strings, InitTable), 180 an Integer (Create: -1), 184 the hit mask
    (TOSWGuiHitMask, VMT 0x8670A4, looked up by name in 0x869E3C; its fields 04/08 are not established here, so it is
    declared with its nearest declarable ancestor TObject, owner decision B2).
  TOSWBaseGuiTextControl (188..20B):
    188 TextVAlign and 189 TextHAlign (the reader maps them through the TOSWVAlign/TOSWHAlign tables; the text render
    0x86B018 sets the vertical/horizontal adjustment from them), 18C/190 TextOffsetX/TextOffsetY (Integers), 194 the
    bitmap font (an OSWBitmapFont TOSWCustomBitmapFont, VMT 0x53AE94: the render calls its routine 0x53C558; declared
    with its nearest declarable ancestor TOSWUpdateAbleComponent, B2), 198 the space text (an OSWSpaceText
    TOSWSpaceText, VMT 0x53E96C, whose +C8 TOSWTextAdjust the render sets; declared with its nearest declarable
    ancestor TOSWCustomSceneObject, B2), 19C TextColor and 1AC TextBlinkColor (TVectors: Create copies clrWhite and
    the typed constant at 0x8FC9DC), 1BC FontName and 1C0 Caption (Strings, InitTable), 1C4 the wide caption
    (WideString, InitTable), 1C8 a Boolean that selects it (setters 0x86BF48/0x86BF68), 1C9 Formatted (Boolean),
    1CC/1DC/1EC/1FC FormatColAtt/FormatColInf/FormatColExt/FormatColWar (TVectors; Create copies clrWhite).

  Methods: TOSWBaseGui's virtual slot 44 (VMT+0xB0, the LogicWidth setter 0x8687C0, which TXPerfView overrides) as a
  method bound to the native body; the property LogicWidth reads A8. Everything else is outside this description. }

interface

uses
  Classes, Types, OSWVectorTypes, OSWMisc, OSWScene;

type
  TOSWHAlign = (halLeft, halRight, halMiddle, halRightWidth, halParentLeft, halParentRight, halParentMiddle,
    halParentRightWidth);
  TOSWVAlign = (valTop, valBottom, valMiddle, valBottomHeight, valParentTop, valParentBottom, valParentMiddle,
    valParentBottomHeight);

  { D4: the blink mode (bits 0/1) and phase (bit 2); descriptive names. }
  TOSWGuiBlinkState = (gbsBlinkHide, gbsBlinkColor, gbsBlinkPhase);
  TOSWGuiBlinkStates = set of TOSWGuiBlinkState;

  { 170: the names of the reader's table 0x8FAD14 (attribute Events). }
  TOSWControlEvent = (ceMouse, ceKeyPress, ceFocuseAble, ceDrag);
  TOSWControlEvents = set of TOSWControlEvent;

  { 171: the mouse buttons (Create sets all three); descriptive names. }
  TOSWGuiMouseButton = (gmbLeft, gmbRight, gmbMiddle);
  TOSWGuiMouseButtons = set of TOSWGuiMouseButton;

  { The event types of GLScene's GLWindows (B3), with the parameters each dispatcher passes. }
  TOSWGuiMouseAction = procedure(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
    X, Y: Integer) of object;
  TOSWGuiMouseMoveAction = procedure(Sender: TObject; Shift: TShiftState; X, Y: Integer) of object;
  TOSWGuiKeyAction = procedure(Sender: TObject; var Key: Word; Shift: TShiftState) of object;
  TOSWGuiKeyPressAction = procedure(Sender: TObject; var Key: Char) of object;

  TOSWBaseGui = class(TOSWBaseSceneObject)
  private
    FWidth: Integer;                                    { A0 }
    FHeight: Integer;                                   { A4 }
    FLogicWidth: Integer;                               { A8 }
    FLogicHeight: Integer;                              { AC }
    FCursor: Integer;                                   { B0 }
    FVAlign: TOSWVAlign;                                { B4 }
    FHAlign: TOSWHAlign;                                { B5 }
    FPositionX: Integer;                                { B8 }
    FPositionY: Integer;                                { BC }
    FRotation: Single;                                  { C0 }
    FNoZWrite: Boolean;                                 { C4 }
    FAllowScroll: Boolean;                              { C5 }
    FNoScreenRect: Boolean;                             { C6 }
    FBlinkTime: Single;                                 { C8 }
    FBlinkCount: Integer;                               { CC }
    FBlinkInterval: Single;                             { D0 }
    FBlinkState: TOSWGuiBlinkStates;                    { D4 }
    FAbsoluteBlend: Single;                             { D8 }
    FUserBlend: Single;                                 { DC }
    FUseColor: Boolean;                                 { E0 }
    FColor: TVector;                                    { E4 }
    FAbsoluteScaleX: Single;                            { F4 }
    FAbsoluteScaleY: Single;                            { F8 }
    FStringTag: String;                                 { FC }
    FUpdateBeforeRender: Boolean;                       { 100 }
    FIgnoreParentScale: Boolean;                        { 101 }
    FScreenRect: TRect;                                 { 102 }
  public
    procedure SetLogicWidth(Value: Integer); virtual;
    property LogicWidth: Integer read FLogicWidth write SetLogicWidth;
  end;

  TOSWBaseGuiControl = class(TOSWBaseGui)
  private
    FOnMouseDown: TOSWGuiMouseAction;                   { 118 }
    FOnMouseMove: TOSWGuiMouseMoveAction;               { 120 }
    FOnMouseUp: TOSWGuiMouseAction;                     { 128 }
    FOnMouseEnter: TNotifyEvent;                        { 130 }
    FOnMouseLeave: TNotifyEvent;                        { 138 }
    FOnKeyDown: TOSWGuiKeyAction;                       { 140 }
    FOnKeyRepeat: TOSWGuiKeyAction;                     { 148 }
    FOnKeyPress: TOSWGuiKeyPressAction;                 { 150 }
    FOnKeyUp: TOSWGuiKeyAction;                         { 158 }
    FOnFocusLost: TNotifyEvent;                         { 160 }
    FOnFocusGot: TNotifyEvent;                          { 168 }
    FEvents: TOSWControlEvents;                         { 170 }
    FMouseButtons: TOSWGuiMouseButtons;                 { 171 }
    FGuiName: String;                                   { 174 }
    FInherited: String;                                 { 178 }
    FHint: String;                                      { 17C }
    FTag180: Integer;                                   { 180 }
    FHitMask: TObject;                                  { 184 }
  end;

  TOSWBaseGuiTextControl = class(TOSWBaseGuiControl)
  private
    FTextVAlign: TOSWVAlign;                            { 188 }
    FTextHAlign: TOSWHAlign;                            { 189 }
    FTextOffsetX: Integer;                              { 18C }
    FTextOffsetY: Integer;                              { 190 }
    FBitmapFont: TOSWUpdateAbleComponent;               { 194 }
    FSpaceText: TOSWCustomSceneObject;                  { 198 }
    FTextColor: TVector;                                { 19C }
    FTextBlinkColor: TVector;                           { 1AC }
    FFontName: String;                                  { 1BC }
    FCaption: String;                                   { 1C0 }
    FCaptionW: WideString;                              { 1C4 }
    FUseCaptionW: Boolean;                              { 1C8 }
    FFormatted: Boolean;                                { 1C9 }
    FFormatColAtt: TVector;                             { 1CC }
    FFormatColInf: TVector;                             { 1DC }
    FFormatColExt: TVector;                             { 1EC }
    FFormatColWar: TVector;                             { 1FC }
  end;

implementation

procedure TOSWBaseGui.SetLogicWidth(Value: Integer); begin end;

end.
