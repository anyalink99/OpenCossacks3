unit OSWSpriteFX;

{ Sixth route (class-metadata-witness-6): the effect renderer of the native unit OSWSpriteFX (RTTI unit name). Its own
  field holds the list of the effect managers drawn by the renderer: the installed constructor creates the OSW
  fork's TPersistentObjectList into it, the installed destructor frees it. The seventh route declares the field with
  that class (declared OSWPersistentClasses, owner decision V1; the sixth route used its nearest declarable ancestor, B2); the name is that of the GLScene ancestor
  (TGLParticleFXRenderer.FManagerList). Methods are outside this description. }

interface

uses Classes, OSWScene, OSWPersistentClasses, OSWMisc, OSWCadencer, OSWTexture, OSWObjects;

type
  TOSWSpriteFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;
  end;

  { the sprite sorting mode (native TypeInfo 0x7F8818, EnumUnitName OSWSpriteFX) }
  TSpriteFXSorting = (ssBackward, ssForward);

  { Thirty-fifth route (class-metadata-witness-35, CORE14): the sprite effect manager (+$44 aligns the event to 8). }
  TOSWSpriteFXManager = class(TOSWCadenceAbleComponent)
  private
    FClients: TList;                             { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FRenderer: TOSWSpriteFXRenderer;             { 38 }
    FManagerName: String;                        { 3C }
    FMaterialLibrary: TOSWMaterialLibrary;       { 40 }
    FOnEndTimeReached: TNotifyEvent;             { 48 }
    FSorting: TSpriteFXSorting;                  { 50 }
    procedure dep_007F8E50(Value: TOSWCadencer);
    procedure dep_007F8D7C(Value: TOSWSpriteFXRenderer);
    procedure dep_007F8E7C(Value: TOSWMaterialLibrary);
  published
    property Cadencer: TOSWCadencer read FCadencer write dep_007F8E50;
    property Renderer: TOSWSpriteFXRenderer read FRenderer write dep_007F8D7C;
    property ManagerName: String read FManagerName write FManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write dep_007F8E7C;
    property OnEndTimeReached: TNotifyEvent read FOnEndTimeReached write FOnEndTimeReached;
    property Sorting: TSpriteFXSorting read FSorting write FSorting;
  end;

  { Sixty-second route (class-metadata-witness-62, ANON17): the sprite effect. Names of the XML attributes that its
    attribute loaders 0x7F9FD0 / 0x7FA4F8 / 0x7FA588 / 0x7FABDC compare before they store each field; FManager and
    FSprite are descriptive (identifier not evidenced; role from code); FSprite is typed TOSWSprite, declared by the sixty-fourth route
    (before: its nearest declarable ancestor, B2). declarations.json cites the native accesses. }
  TOSWBSpriteFX = class(TOSWObjectPostEffect)
  private
    FManager: TOSWSpriteFXManager;               { 10 identifier not evidenced; role from code }
    FSprite: TOSWSprite;                         { 14 identifier not evidenced; role from code }
    FOnEndTimeFree: Boolean;                     { 18 }
    FOnEndTimeHide: Boolean;                     { 19 }
    FOnEndTimeDisable: Boolean;                  { 1A }
    FOnEndTimeFreeOwner: Boolean;                { 1B }
    FOnEndTimeState: String;                     { 1C }
    FUnscale: Boolean;                           { 20 }
    FUnrotate: Boolean;                          { 21 }
    FUnposition: Boolean;                        { 22 }
    FUseTLF: Boolean;                            { 23 }
    FUseAnim: Boolean;                           { 24 }
    FAnimIgnoreBlend: Boolean;                   { 25 }
    FAnimNameOnly: String;                       { 28 }
    FAnimIndOnly: Integer;                       { 2C }
    FAnimStartFrame: Integer;                    { 30 }
    FAnimEndFrame: Integer;                      { 34 }
    FAnimFadeTime: Single;                       { 38 }
  end;

implementation

procedure TOSWSpriteFXManager.dep_007F8E50(Value: TOSWCadencer); begin end;
procedure TOSWSpriteFXManager.dep_007F8D7C(Value: TOSWSpriteFXRenderer); begin end;
procedure TOSWSpriteFXManager.dep_007F8E7C(Value: TOSWMaterialLibrary); begin end;

end.
