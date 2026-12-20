unit OSWSpriteFX;
{$I oc3.inc}

{ Sixth route (class-metadata-witness-6): the effect renderer of the native unit OSWSpriteFX (RTTI unit name). Its own
  field holds the list of the effect managers drawn by the renderer: the installed constructor creates the OSW
  fork's TPersistentObjectList into it, the installed destructor frees it. The seventh route declares the field with
  that class (declared OSWPersistentClasses, owner decision V1; the sixth route used its nearest declarable ancestor, B2); the name is that of the GLScene ancestor
  (TGLParticleFXRenderer.FManagerList). Methods are outside this description. }

interface

uses Classes, OSWScene, OSWPersistentClasses, OSWMisc, OSWCadencer, OSWTexture;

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

implementation

procedure TOSWSpriteFXManager.dep_007F8E50(Value: TOSWCadencer); begin end;
procedure TOSWSpriteFXManager.dep_007F8D7C(Value: TOSWSpriteFXRenderer); begin end;
procedure TOSWSpriteFXManager.dep_007F8E7C(Value: TOSWMaterialLibrary); begin end;

end.
