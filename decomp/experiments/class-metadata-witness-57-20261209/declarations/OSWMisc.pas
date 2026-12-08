unit OSWMisc;

{ Classes of the native unit OSWMisc (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWVectorTypes;

type
  { Thirty-fourth route (CORE14): the progress parameter record of GLScene GLMisc (DoProgress), the type of
    TOSWFireFXManager.FProgressTimes. }
  TProgressTimes = record
    deltaTime, newTime: Double;
  end;

  { Ninth route (class-metadata-witness-9, owner decision V2 of 2026-12-03): each class introduces one native virtual
    method, here a dep_<VA> placeholder at the same VMT slot, so that the slots of its descendants line up: slot 12
    (+$30) of TOSWCadenceAbleComponent is the installed body 0x890850 (GLScene's TGLCadenceAbleComponent.DoProgress),
    slot 13 (+$34) of TOSWUpdateAbleComponent the installed body 0x890854 (GLScene's TGLUpdateAbleComponent.NotifyChange). }
  TOSWCadenceAbleComponent = class(TComponent)
  protected
    procedure dep_00890850; virtual;
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  protected
    procedure dep_00890854; virtual;
  end;

  TOSWNodes = class(TOwnedCollection);

type
  { Fifth route (class-metadata-witness-5): own fields evidenced by the installed code of the class
    (declarations.json); the names are those of the GLScene ancestor of the OSW fork (TGLUpdateAbleObject),
    which has the same fields at the same offsets. Methods are outside this description. }
  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;
    FUpdating: Integer;
    FOnNotifyChange: TNotifyEvent;
  end;

  { The coordinate style has no TypeInfo in the game image; its values are those of the GLScene ancestor
    (TGLCoordinatesStyle) and do not reach the image. }
  TOSWCoordinatesStyle = (csUnknown, csPoint2D, csPoint, csVector);

  { Published X, Y, Z (and W of TOSWCoordinates4) read the elements of FCoords and write through the installed
    indexed setter 0x890D34 (dep_00890D34 boundary). }
  TOSWCoordinates = class(TOSWUpdateAbleObject)
  private
    FStyle: TOSWCoordinatesStyle;
    FCoords: TVector;
    FPDefaultCoords: PVector;
    procedure dep_00890D34(Index: Integer; Value: Single);
  published
    property X: Single index 0 read FCoords[0] write dep_00890D34 stored False;
    property Y: Single index 1 read FCoords[1] write dep_00890D34 stored False;
    property Z: Single index 2 read FCoords[2] write dep_00890D34 stored False;
  end;

  TOSWCoordinates4 = class(TOSWCoordinates)
  published
    property W: Single index 3 read FCoords[3] write dep_00890D34;
  end;

  { Published X, Y, Z read the elements of FCoords, write through the installed indexed setter 0x890E94 and are
    stored as the installed indexed IsStored 0x890EBC answers (dep_<VA> boundaries). }
  TOSWNode = class(TCollectionItem)
  private
    FCoords: TVector;
    procedure dep_00890E94(Index: Integer; Value: Single);
    function dep_00890EBC(Index: Integer): Boolean;
  published
    property X: Single index 0 read FCoords[0] write dep_00890E94 stored dep_00890EBC;
    property Y: Single index 1 read FCoords[1] write dep_00890E94 stored dep_00890EBC;
    property Z: Single index 2 read FCoords[2] write dep_00890E94 stored dep_00890EBC;
  end;

type
  { Sixth route: the sorting and culling modes of the scene objects; their TypeInfo names OSWMisc as EnumUnitName. }
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);

  { the minification filter (native TypeInfo 0x88FD94, EnumUnitName OSWMisc; GLScene GLMisc) }
  TGLMinFilter = (miNearest, miLinear, miNearestMipmapNearest, miLinearMipmapNearest, miNearestMipmapLinear, miLinearMipmapLinear);

  { the magnification filter (native TypeInfo 0x88FE28, EnumUnitName OSWMisc; GLScene GLMisc) }
  TGLMagFilter = (maNearest, maLinear);

  { Eightieth route (FREE20): the mesh mode of GLScene GLMisc, values and EnumUnitName OSWMisc from the native
    TypeInfo 0x88FE64 }
  TMeshMode = (mmTriangleStrip, mmTriangleFan, mmTriangles, mmQuadStrip, mmQuads, mmPolygon);

  { Eightieth route (FREE20): the vertex mode of GLScene GLMisc, values and EnumUnitName OSWMisc from the native
    TypeInfo 0x88FED0 }
  TVertexMode = (vmV, vmVN, vmVNC, vmVNCT, vmVNT, vmVT);

implementation

procedure TOSWCadenceAbleComponent.dep_00890850; begin end;
procedure TOSWUpdateAbleComponent.dep_00890854; begin end;
procedure TOSWCoordinates.dep_00890D34(Index: Integer; Value: Single); begin end;
procedure TOSWNode.dep_00890E94(Index: Integer; Value: Single); begin end;
function TOSWNode.dep_00890EBC(Index: Integer): Boolean; begin Result := False; end;

end.
