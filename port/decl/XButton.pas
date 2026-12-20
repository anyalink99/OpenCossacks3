unit XButton;
{$I oc3.inc}

{ Classes of the native unit XButton declared by the twenty-sixth class witness route (class-metadata-witness-26, META19).
  The buttons of the native unit XButton (RTTI unit name): TXButton and its collection item TXButtonItem. Every own
  field is evidenced by installed game code or the published field accessors (declarations.json).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWGui, OSWTexture, OSWVectorTypes;

type
  TXButtonVisibleProperties = class;

  { The button styles: the names of the game's table 0x8F7080 through which the reader maps the attribute ButtonStyle
    (sub_00895358 with the high index 2); the type identifier is descriptive (no TypeInfo). }
  TXButtonStyle = (bsButton, bsCheckbox, bsUser);

  { Twenty-sixth route (class-metadata-witness-26, META19), first batch: The button (TOSWImageGuiControl descendant). }
  TXButton = class(TOSWImageGuiControl)
  private
    FDownProperty: TXButtonVisibleProperties;                      { 268 TXButtonVisibleProperties }
    FCheckOnProperty: TXButtonVisibleProperties;                   { 26C TXButtonVisibleProperties }
    FUpProperty: TXButtonVisibleProperties;                        { 270 TXButtonVisibleProperties }
    FDisableProperty: TXButtonVisibleProperties;                   { 274 TXButtonVisibleProperties }
    FHoverProperty: TXButtonVisibleProperties;                     { 278 TXButtonVisibleProperties }
    FCurrentProperty: TXButtonVisibleProperties;                   { 27C TXButtonVisibleProperties }
    FPendingProperty: TXButtonVisibleProperties;                   { 280 TXButtonVisibleProperties }
    FEnable: Boolean;                            { 284 }
    FOnButtonDown: TNotifyEvent;                 { 288 }
    FOnButtonUp: TNotifyEvent;                   { 290 }
    FOnButtonClick: TNotifyEvent;                { 298 }
    FMouseTarget: TOSWBaseGuiControl;            { 2A0 }
    FHoverEnabled: Boolean;                      { 2A4 }
    FButtonStyle: TXButtonStyle;                 { 2A5 }
    FChecked: Boolean;                           { 2A6 }
  end;

  { TXButtonItem (RTTI unit XButton): the published properties button (TXButton) and Name (String) read and write
    their fields directly (PropInfo field accessors $C / $10). }
  TXButtonItem = class(TCollectionItem)
  private
    Fbutton: TXButton;                           { 0C }
    FName: String;                               { 10 }
  published
    property Name: String read FName write FName;
    property button: TXButton read Fbutton write Fbutton;
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR method prefix. }
  TXButtonVisibleProperties = class(TObject)
  private
    FButton: TXButton; { 04 }
    FTextureName: String; { 08 }
    FXOffset: Integer; { 0C }
    FYOffset: Integer; { 10 }
    FTextYOffset: Integer; { 14 }
    FTextXOffset: Integer; { 18 }
    FCursorIndex: Integer; { 1C }
    FMaterial: TOSWLibMaterial; { 20 }
    FTextColor: TVector; { 24 }
  end;



implementation

end.
