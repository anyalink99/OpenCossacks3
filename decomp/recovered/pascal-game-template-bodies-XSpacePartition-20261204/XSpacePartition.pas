unit XSpacePartition;

{ The space partition of the game's scene (native unit XSpacePartition: RTTI unit name of the classes' TypeInfo,
  TXSpaceSector 0x81ED64 and TXSpacePartition 0x81EF04). This revision declares the unit's three classes in their
  native order (VMTs 0x81ECA4, 0x81ED00, 0x81EE2C) and implements one accepted body, TXSpacePartition.BuildSectors
  0x8214D8 (game-template-bodies-241-20261123). TXSpaceChild (parent TObject, size 0x80) is a type stub; the other
  routines of the unit are outside this description.

  TXSpaceSector (parent OSWPersistentClasses' TPersistentObjectList, InstanceSize 0x60), own fields 1C..5F:
    1C the partition (the constructor 0x820600 stores its argument; the sector routines read the partition's sizes
    through it), 20/24 the column and row (BuildSectors), 28/29 two Booleans (round 112's sector view), 2C the
    count of enabled children (incremented/decremented by the child's SetEnabled/RemoveChild, script-services-91),
    30 the weight (summed by the child's Invalidate), 34 an Integer (Create := 0), 38/3C the cached centre X/Y
    (Create := 1048576.0; computed by 0x8206C0/0x82075C), 40 and 50 the cached regular and border rectangles, four
    Singles each (Create := 1048576.0; computed by 0x8207F8/0x8208A4).
  TXSpacePartition (parent OSWScene's TOSWBaseSceneObject, InstanceSize 0x1E0), own fields A0..1DF, evidenced by the
  constructor 0x822910 (round 94: every field but E8..147, 188 and 1C4..1D4), Assign 0x822E08 (round 71), Clear
  0x8215C8 (round 190), BuildSectors (round 241), the culling routine 0x825714 (round 112) and the render routine
  0x827908 (round 143):
    A0 an Integer; A4/A8 the column and row counts; AC/B0 the width and height and B4/B8 the sector width and
    height (Create := 1.0); BC the sectors, `array of array of TXSpaceSector` (InitTable); C0 and C4 (the objects
    outside the grid) persistent object lists; C8..D4 the visible cell rectangle (left, top, right, bottom) and
    D8..E4 a second cell rectangle (0x825714: CellX/CellY of a quad's bounds); E8 and 118 two quadrilaterals of four
    affine points each (the four-point routines of XViewFrustum 0x828E3C/0x828FC0/0x829120 read them; 0x825714
    passes 118's points one by one); 148..14E seven axis bytes (Create := 2, 1, 0, 0, 2, then 14D := 14B and
    14E := 14C; 0x825714 indexes the points' components with 14D); 150/154 Integers; 158 a persistent object
    list; 15C a TSingleList (Create: TSingleList.Create); 160 a Boolean; 168..18F five method pointers, 8-aligned:
    178 is called as a TDirectRenderEvent (Sender = the partition, the render context; 0x828158), 188 as the change
    event of a child (the child and its old cell rectangle; 0x81FB3E, 0x8205E1); 168, 170 and 180 are cleared by
    Create and copied by Assign like 178 and are declared with 178's type (no call site in the image; type by
    width and neighbour, coordinator question Q-ANONJ2-2); 190 a persistent object list; 194/198 Integers; 19C a
    Boolean; 1A0..1B0 the five render pool collections (TXRenderPoolCollection 0x5459E4 and
    TXRenderShaderLODPoolCollection 0x545B18 of IDR's _Unit144, a segment without unit evidence: declared with
    their nearest declarable ancestor TObject, owner decision B2); 1B4 a persistent object list; 1B8 a TIntegerList;
    1BC an Integer; 1C0 a persistent object list; 1C4..1CC three render pool items (a list at +4 and a render event
    at +28: _Unit144's TXRenderPoolItem layout; TObject, B2); 1D0 an Integer; 1D4 a Single (compared with FCOMP at
    0x82822C); 1D8/1DC persistent object lists.
  Names: GLScene's for the inherited parts; the others are descriptive (no name reaches the image).

  Anonymous TypeInfo: one number per class declaration, in declaration order: TXSpaceChild `.1`, TXSpaceSector `.2`,
  TXSpacePartition `.3`, then the sectors field's two levels, inner first: `.4` `array of TXSpaceSector` (0x81ED94)
  and `.5` `array of array of TXSpaceSector` (0x81EDBC), unit XSpacePartition. BuildSectors' SetLength references
  `.5`; a compiled-typeinfo-tails batch then owns both records (the inner level through the element witness).

  Boundaries (owner decision V1): TXSpaceSector's constructor 0x820600, TXSpacePartition's Clear 0x8215C8 and the
  routine 0x822338 that BuildSectors calls last, OSWGeometry's Ceil 0x4A6A6C. The class reference of TXSpaceSector
  binds to the native VMT 0x81ED00 under its real name (builder rule vmt-real-name-v1, coordinator question
  Q-ANONJ2-2). Remaining: the unit's other routines, the members of TXSpaceChild, the published interfaces.
  Behavior and source-edit tests: pending. }

interface

uses
  Classes, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, OSWScene;

type
  TXSpacePartition = class;

  TXSpaceChild = class(TObject);

  TXSpaceChangeEvent = procedure(Child: TXSpaceChild; OldLeft, OldTop, OldRight, OldBottom: Integer) of object;

  TXSpaceSector = class(TPersistentObjectList)
  private
    FPartition: TXSpacePartition;                       { 1C }
    FX: Integer;                                        { 20 }
    FY: Integer;                                        { 24 }
    FFlag28: Boolean;                                   { 28 }
    FFlag29: Boolean;                                   { 29 }
    FEnabledCount: Integer;                             { 2C }
    FWeight: Integer;                                   { 30 }
    FValue34: Integer;                                  { 34 }
    FCenterX: Single;                                   { 38 }
    FCenterY: Single;                                   { 3C }
    FRect: TVector;                                     { 40 }
    FBorderRect: TVector;                               { 50 }
  public
    constructor dep_00820600(APartition: TXSpacePartition);   { Create }
  end;

  TXSpacePartition = class(TOSWBaseSceneObject)
  private
    FValueA0: Integer;                                  { A0 }
    FCountX: Integer;                                   { A4 }
    FCountY: Integer;                                   { A8 }
    FWidth: Single;                                     { AC }
    FHeight: Single;                                    { B0 }
    FSectorWidth: Single;                               { B4 }
    FSectorHeight: Single;                              { B8 }
    FSectors: array of array of TXSpaceSector;          { BC }
    FListC0: TPersistentObjectList;                     { C0 }
    FOutside: TPersistentObjectList;                    { C4 }
    FVisibleLeft: Integer;                              { C8 }
    FVisibleTop: Integer;                               { CC }
    FVisibleRight: Integer;                             { D0 }
    FVisibleBottom: Integer;                            { D4 }
    FRangeLeft: Integer;                                { D8 }
    FRangeTop: Integer;                                 { DC }
    FRangeRight: Integer;                               { E0 }
    FRangeBottom: Integer;                              { E4 }
    FViewQuad: array[0..3] of TAffineVector;            { E8 }
    FGroundQuad: array[0..3] of TAffineVector;          { 118 }
    FAxis148: Byte;                                     { 148 }
    FAxis149: Byte;                                     { 149 }
    FAxis14A: Byte;                                     { 14A }
    FAxis14B: Byte;                                     { 14B }
    FAxis14C: Byte;                                     { 14C }
    FAxis14D: Byte;                                     { 14D }
    FAxis14E: Byte;                                     { 14E }
    FValue150: Integer;                                 { 150 }
    FValue154: Integer;                                 { 154 }
    FList158: TPersistentObjectList;                    { 158 }
    FSingles: TSingleList;                              { 15C }
    FFlag160: Boolean;                                  { 160 }
    FOnEvent168: TDirectRenderEvent;                    { 168 }
    FOnEvent170: TDirectRenderEvent;                    { 170 }
    FOnRender: TDirectRenderEvent;                      { 178 }
    FOnEvent180: TDirectRenderEvent;                    { 180 }
    FOnChange: TXSpaceChangeEvent;                      { 188 }
    FList190: TPersistentObjectList;                    { 190 }
    FValue194: Integer;                                 { 194 }
    FValue198: Integer;                                 { 198 }
    FFlag19C: Boolean;                                  { 19C }
    FPool1A0: TObject;                                  { 1A0 }
    FPool1A4: TObject;                                  { 1A4 }
    FShaderPool1A8: TObject;                            { 1A8 }
    FPool1AC: TObject;                                  { 1AC }
    FShaderPool1B0: TObject;                            { 1B0 }
    FList1B4: TPersistentObjectList;                    { 1B4 }
    FIntegers: TIntegerList;                            { 1B8 }
    FValue1BC: Integer;                                 { 1BC }
    FList1C0: TPersistentObjectList;                    { 1C0 }
    FItem1C4: TObject;                                  { 1C4 }
    FItem1C8: TObject;                                  { 1C8 }
    FItem1CC: TObject;                                  { 1CC }
    FValue1D0: Integer;                                 { 1D0 }
    FValue1D4: Single;                                  { 1D4 }
    FList1D8: TPersistentObjectList;                    { 1D8 }
    FList1DC: TPersistentObjectList;                    { 1DC }
  public
    procedure dep_008215C8;                             { Clear }
    procedure dep_00822338;
    procedure BuildSectors;
  end;

implementation

uses OSWGeometry;

constructor TXSpaceSector.dep_00820600(APartition: TXSpacePartition); begin end;

procedure TXSpacePartition.dep_008215C8; begin end;

procedure TXSpacePartition.dep_00822338; begin end;

procedure TXSpacePartition.BuildSectors;
var
  I, J: Integer;
begin
  dep_008215C8;
  FCountX := dep_004A6A6C(FWidth / FSectorWidth);
  FCountY := dep_004A6A6C(FHeight / FSectorHeight);
  SetLength(FSectors, FCountX, FCountY);
  for J := 0 to FCountY - 1 do
    for I := 0 to FCountX - 1 do
    begin
      FSectors[I, J] := TXSpaceSector.dep_00820600(Self);
      FSectors[I, J].FX := I;
      FSectors[I, J].FY := J;
    end;
  FValue150 := 0;
  FValue154 := 0;
  FValue1BC := 0;
  FValue1D4 := 0;
  dep_00822338;
end;

end.
