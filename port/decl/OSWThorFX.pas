unit OSWThorFX;
{$I oc3.inc}

{ Sixth route (class-metadata-witness-6): the effect renderer of the native unit OSWThorFX (RTTI unit name). Its own
  field holds the list of the effect managers drawn by the renderer: the installed constructor creates the OSW
  fork's TPersistentObjectList into it, the installed destructor frees it. The seventh route declares the field with
  that class (declared OSWPersistentClasses, owner decision V1; the sixth route used its nearest declarable ancestor, B2); the name is that of the GLScene ancestor
  (TGLParticleFXRenderer.FManagerList). Methods are outside this description. }

interface

uses Classes, OSWScene, OSWPersistentClasses, OSWVectorTypes, OSWMisc, OSWCadencer;

type
  TOSWThorFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;
  end;

  { The thor point record and array of GLScene GLThorFX (element stride 20: 0x87E6F0). }
  PThorpoint = ^TThorpoint;
  TThorpoint = record
    Position: TVector;
    Size: Single;
  end;
  PThorpointArray = ^TThorpointArray;
  TThorpointArray = array[0..MAXINT shr 6] of TThorpoint;

  { Thirty-fourth route (class-metadata-witness-34, CORE14): the thor effect manager (GLScene TGLThorFXManager); its
    point array types are those of GLScene GLThorFX. }
  TOSWThorFXManager = class(TOSWCadenceAbleComponent)
  private
    FClients: TList;                             { 30 }
    FThorpoints: PThorpointArray;                { 34 }
    FCadencer: TOSWCadencer;                     { 38 }
    FMaxPoints: Integer;                         { 3C }
    NP: Integer;                                 { 40 }
    FRenderer: TOSWThorFXRenderer;               { 44 }
    FManagerName: String;                        { 48 }
    procedure dep_0087E678(Value: TOSWCadencer);
    procedure dep_0087E6A4(Value: Integer);
    procedure dep_0087E460(Value: TOSWThorFXRenderer);
  published
    property Cadencer: TOSWCadencer read FCadencer write dep_0087E678;
    property MaxPoints: Integer read FMaxPoints write dep_0087E6A4 default 256;
    property Renderer: TOSWThorFXRenderer read FRenderer write dep_0087E460;
    property ManagerName: String read FManagerName write FManagerName;
  end;

implementation

procedure TOSWThorFXManager.dep_0087E678(Value: TOSWCadencer); begin end;
procedure TOSWThorFXManager.dep_0087E6A4(Value: Integer); begin end;
procedure TOSWThorFXManager.dep_0087E460(Value: TOSWThorFXRenderer); begin end;

end.
