unit OSWMisc;

{ OSWObjectsLines revision companion (wave 14 ANON17): the OSWVFOBuildList revision's copy of this unit with the
  node list's and the node's routines that TOSWLines.BuildList calls, as round 236's boundaries (dep_<VA>):
  TOSWNodes' GetItems 0x890F2C (GLScene's default Items property) and CreateNewCubicSpline 0x891004 (returns
  OSWSpline's TCubicSpline), TOSWNode's AsAffineVector 0x890E88 (GLScene names).

  Classes of the native unit OSWMisc (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWVectorTypes, OSWSpline;

type
  { OSWLensFlare revision: the first virtual slots after TComponent's (12 at VMT+0x30, 13 at VMT+0x34), GLScene's
    DoProgress and NotifyChange, as virtual slot placeholders bound to the native bodies of these classes
    (0x890850, 0x890854; owner decision V2 of 2026-12-03), so that the scene objects' slots keep their native
    positions. }
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure dep_00890850; virtual;
  end;
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure dep_00890854; virtual;
  end;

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
  public
    function dep_00890E88: TAffineVector;                        { AsAffineVector }
  published
    property X: Single index 0 read FCoords[0] write dep_00890E94 stored dep_00890EBC;
    property Y: Single index 1 read FCoords[1] write dep_00890E94 stored dep_00890EBC;
    property Z: Single index 2 read FCoords[2] write dep_00890E94 stored dep_00890EBC;
  end;

  { OSWObjectsLines revision: declared after TOSWNode (the original companion declares it, member-less, before
    TOSWUpdateAbleObject); the order of these declarations does not reach the image. }
  TOSWNodes = class(TOwnedCollection)
  public
    function dep_00890F2C(Index: Integer): TOSWNode;             { GetItems }
    function dep_00891004: TCubicSpline;                         { CreateNewCubicSpline }
    property Items[Index: Integer]: TOSWNode read dep_00890F2C; default;
  end;

type
  { Sixth route: the sorting and culling modes of the scene objects; their TypeInfo names OSWMisc as EnumUnitName. }
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);

implementation
procedure TOSWCadenceAbleComponent.dep_00890850; begin end;
procedure TOSWUpdateAbleComponent.dep_00890854; begin end;

procedure TOSWCoordinates.dep_00890D34(Index: Integer; Value: Single); begin end;
procedure TOSWNode.dep_00890E94(Index: Integer; Value: Single); begin end;
function TOSWNode.dep_00890EBC(Index: Integer): Boolean; begin Result := False; end;
function TOSWNode.dep_00890E88: TAffineVector; begin end;
function TOSWNodes.dep_00890F2C(Index: Integer): TOSWNode; begin Result := nil; end;
function TOSWNodes.dep_00891004: TCubicSpline; begin Result := nil; end;

end.
