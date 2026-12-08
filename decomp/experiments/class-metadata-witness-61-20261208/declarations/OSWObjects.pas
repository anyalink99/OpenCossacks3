unit OSWObjects;

{ Classes of the native unit OSWObjects (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWMisc, OSWTexture, OSWScene;

type
  { Sixty-first route (class-metadata-witness-61, ANON17): the spline mode of the line objects (enumeration TypeInfo of unit
    OSWObjects; PropType of TOSWMovementPath.PathSplineMode). }
  TLineSplineMode = (lsmLines, lsmCubicSpline, lsmBezierSpline, lsmNURBSCurve, lsmSegments, lsmLoop);

  TOSWLinesNodes = class(TOSWNodes);

type
  TOSWLinesNode = class(TOSWNode)
  private
    FColor: TOSWColor;
    procedure dep_008778F8(Value: TOSWColor);
    function dep_0087791C: Boolean;
  published
    property Color: TOSWColor read FColor write dep_008778F8 stored dep_0087791C;
  end;

type
  { Seventh route (class-metadata-witness-7): the quadric objects of the OSW fork (GLScene TGLQuadricObject /
    TGLSphere). Every own field but one is a published property's field accessor (RTTI); each property setter is
    the installed static method at its native PropInfo address (dep_<VA> boundary). The enumerations' and
    subranges' TypeInfo name OSWObjects; names of the fields are those of the GLScene ancestor. TOSWSphere's own
    fields start at $B0, not at the parent's InstanceSize $AC: Delphi 7 aligns the start of a class's own field
    block to the largest field alignment of its ancestors (8: TOSWBaseSceneObject's method pointers under $A8);
    the 4-byte hole is no field (a witness with an extra Integer there has InstanceSize $C8, the native one $C4). }
  TNormalSmoothing = (nsFlat, nsSmooth, nsNone);
  TCapType = (ctNone, ctCenter, ctFlat);
  TAngleLimit1 = -90..90;
  TAngleLimit2 = 0..360;

  TOSWQuadricObject = class(TOSWCustomSceneObject)
  private
    FNormals: TNormalSmoothing;
    FNormalDirection: TNormalDirection;
    procedure dep_00878658(const Value: TNormalSmoothing);
    procedure dep_00878670(const Value: TNormalDirection);
  published
    property Normals: TNormalSmoothing read FNormals write dep_00878658 default nsSmooth;
    property NormalDirection: TNormalDirection read FNormalDirection write dep_00878670 default ndOutside;
  end;

  TOSWSphere = class(TOSWQuadricObject)
  private
    FRadius: Single;
    FSlices, FStacks: Integer;
    FTop: TAngleLimit1;
    FBottom: TAngleLimit1;
    FStart: TAngleLimit2;
    FStop: TAngleLimit2;
    FTopCap, FBottomCap: TCapType;
    procedure dep_00879220(const Value: TAngleLimit1);
    procedure dep_00879238(const Value: TCapType);
    procedure dep_00879250(const Value: Single);
    procedure dep_0087927C(Value: Integer);
    procedure dep_008792A4(Value: Integer);
    procedure dep_008792CC(const Value: TAngleLimit2);
    procedure dep_008792E8(const Value: TAngleLimit2);
    procedure dep_00879304(const Value: TAngleLimit1);
    procedure dep_0087931C(const Value: TCapType);
  published
    property Bottom: TAngleLimit1 read FBottom write dep_00879220 default -90;
    property BottomCap: TCapType read FBottomCap write dep_00879238 default ctNone;
    property Radius: Single read FRadius write dep_00879250;
    property Slices: Integer read FSlices write dep_0087927C default 16;
    property Stacks: Integer read FStacks write dep_008792A4 default 16;
    property Start: TAngleLimit2 read FStart write dep_008792CC default 0;
    property Stop: TAngleLimit2 read FStop write dep_008792E8 default 360;
    property Top: TAngleLimit1 read FTop write dep_00879304 default 90;
    property TopCap: TCapType read FTopCap write dep_0087931C default ctNone;
  end;

implementation

procedure TOSWLinesNode.dep_008778F8(Value: TOSWColor); begin end;
function TOSWLinesNode.dep_0087791C: Boolean; begin end;
procedure TOSWQuadricObject.dep_00878658(const Value: TNormalSmoothing); begin end;
procedure TOSWQuadricObject.dep_00878670(const Value: TNormalDirection); begin end;
procedure TOSWSphere.dep_00879220(const Value: TAngleLimit1); begin end;
procedure TOSWSphere.dep_00879238(const Value: TCapType); begin end;
procedure TOSWSphere.dep_00879250(const Value: Single); begin end;
procedure TOSWSphere.dep_0087927C(Value: Integer); begin end;
procedure TOSWSphere.dep_008792A4(Value: Integer); begin end;
procedure TOSWSphere.dep_008792CC(const Value: TAngleLimit2); begin end;
procedure TOSWSphere.dep_008792E8(const Value: TAngleLimit2); begin end;
procedure TOSWSphere.dep_00879304(const Value: TAngleLimit1); begin end;
procedure TOSWSphere.dep_0087931C(const Value: TCapType); begin end;

end.
