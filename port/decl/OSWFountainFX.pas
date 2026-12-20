unit OSWFountainFX;
{$I oc3.inc}

{ Sixth route (class-metadata-witness-6): the effect renderer of the native unit OSWFountainFX (RTTI unit name). Its own
  field holds the list of the effect managers drawn by the renderer: the installed constructor creates the OSW
  fork's TPersistentObjectList into it, the installed destructor frees it. The seventh route declares the field with
  that class (declared OSWPersistentClasses, owner decision V1; the sixth route used its nearest declarable ancestor, B2); the name is that of the GLScene ancestor
  (TGLParticleFXRenderer.FManagerList). Methods are outside this description. }

interface

uses Classes, OSWScene, OSWPersistentClasses, OSWMisc, OSWCadencer, OSWTexture;

type
  TOSWFountainFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;
  end;

  { Thirty-sixth route (class-metadata-witness-36, CORE14): the fountain effect manager (FProgressTimes is a descriptive
    name). }
  TOSWFountainFXManager = class(TOSWCadenceAbleComponent)
  private
    FClients: TList;                             { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FRenderer: TOSWFountainFXRenderer;           { 38 }
    FManagerName: String;                        { 3C }
    FProgressTimes: TProgressTimes;              { 40 }
    FMaterialLibrary: TOSWMaterialLibrary;       { 50 }
    procedure dep_00879CC4(Value: TOSWCadencer);
    procedure dep_00879C28(Value: TOSWFountainFXRenderer);
    procedure dep_00879CF0(Value: TOSWMaterialLibrary);
  published
    property Cadencer: TOSWCadencer read FCadencer write dep_00879CC4;
    property Renderer: TOSWFountainFXRenderer read FRenderer write dep_00879C28;
    property ManagerName: String read FManagerName write FManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write dep_00879CF0;
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR method prefix. }
  TListSPTR = class(TObject)
  private
    FHead: Pointer; { 04 }
    FTail: Pointer; { 08 }
    FCurrent: Pointer; { 0C }
    FCount: Cardinal; { 10 }
    FElementSize: Cardinal; { 14 }
  end;


implementation

procedure TOSWFountainFXManager.dep_00879CC4(Value: TOSWCadencer); begin end;
procedure TOSWFountainFXManager.dep_00879C28(Value: TOSWFountainFXRenderer); begin end;
procedure TOSWFountainFXManager.dep_00879CF0(Value: TOSWMaterialLibrary); begin end;

end.
