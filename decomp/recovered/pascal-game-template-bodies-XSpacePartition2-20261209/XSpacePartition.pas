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
  Behavior and source-edit tests: pending.

  Source revision v2 (CLS22, wave 14; coordinator decisions 2026-12-08 Q-ANON17-W60 option 1 and 01:56 (1)): the
  placeholder-shaped field names of v1 (TXSpaceSector FFlag28/29, FValue34; TXSpacePartition FValueA0, FListC0,
  FAxis148..14E, FValue150/154/194/198/1BC/1D0/1D4, FList158/190/1B4/1C0/1D8/1DC, FFlag160/19C, FOnEvent168/170/180,
  FPool1A0/1A4/1AC, FShaderPool1A8/1B0, FItem1C4/1C8/1CC) get descriptive role names; each carries the comment
  "identifier not evidenced; role from code" and the routines that show its role (the three method pointers without
  a call site keep "role not evidenced"). No layout, type, declaration-order or statement change: the compiled bytes
  are those of v1. }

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
    FFullyVisible: Boolean;                             { 28 identifier not evidenced; role from code: the render routine 0x827908 stores the out flag of XViewFrustum 0x829120 (all four corners inside the view quadrilateral), or True when FSectorCulling of the partition is 0 }
    FVisible: Boolean;                                  { 29 identifier not evidenced; role from code: 0x827908 sets it when the sector passes the frustum test 0x829120; the progress routine 0x828264 visits only sectors with it set }
    FEnabledCount: Integer;                             { 2C }
    FWeight: Integer;                                   { 30 }
    FRenderStamp: Integer;                              { 34 identifier not evidenced; role from code: the partition's render pass counter (150) of the pass that last drew the sector (0x827908, 0x826AD8, 0x826770) }
    FCenterX: Single;                                   { 38 }
    FCenterY: Single;                                   { 3C }
    FRect: TVector;                                     { 40 }
    FBorderRect: TVector;                               { 50 }
  public
    constructor dep_00820600(APartition: TXSpacePartition);   { Create }
  end;

  TXSpacePartition = class(TOSWBaseSceneObject)
  private
    FProjector: Integer;                                { A0 identifier not evidenced; role from code: the constructor stores 0 (the only store in the unit); 0x8242A8 passes it as Self to XProject 0x716420, which projects a point through the TXViewer at its +54 like the scene buffer routine 0x4D1B94 that 0x8242A8 calls for the same points (an object reference declared Integer by v1) }
    FCountX: Integer;                                   { A4 }
    FCountY: Integer;                                   { A8 }
    FWidth: Single;                                     { AC }
    FHeight: Single;                                    { B0 }
    FSectorWidth: Single;                               { B4 }
    FSectorHeight: Single;                              { B8 }
    FSectors: array of array of TXSpaceSector;          { BC }
    FSpaceChildren: TPersistentObjectList;              { C0 identifier not evidenced; role from code: one TXSpaceChild per scene child, index-parallel with the children: 0x822398 adds, 0x822408 inserts, 0x82243C removes, 0x8223C4 frees them all, 0x822338 rebuilds or re-sorts them }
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
    FProgressMode: Byte;                                { 148 identifier not evidenced; role from code: the progress routine 0x828264: 1 progresses every child (inherited 0x4CBB04), 2 with sector culling on only the children of the visible sectors and of FOutside; Create := 2 }
    FSectorCulling: Byte;                               { 149 identifier not evidenced; role from code: set by 0x822024; 0x827908 tests each sector against the frustum when it is 1 and marks every sector fully visible when it is 0; Create := 1 }
    FShowGrid: Byte;                                    { 14A identifier not evidenced; role from code: 0x82839C draws the sector grid lines (0x822480, GL_LINES) when it is set; Create := 0 }
    FBaseColumnAxis: Byte;                              { 14B identifier not evidenced; role from code: Create := 0 and Assign copy it into FColumnAxis }
    FBaseRowAxis: Byte;                                 { 14C identifier not evidenced; role from code: Create := 2 and Assign copy it into FRowAxis }
    FColumnAxis: Byte;                                  { 14D identifier not evidenced; role from code: the vector component that the cell routines read for the column (CellX 0x822048 of a point component indexed by it: 0x827908, 0x822480, 0x822F50, ...) }
    FRowAxis: Byte;                                     { 14E identifier not evidenced; role from code: the vector component read for the row (CellY 0x8220C4, same routines) }
    FRenderStamp: Integer;                              { 150 identifier not evidenced; role from code: incremented once per render or culling pass (0x825714, 0x826770, 0x826AD8, 0x827908); children (0x81F5EC..0x81F774) and sectors (34) compare it to their stamp to do their per-pass work once }
    FProgressStamp: Integer;                            { 154 identifier not evidenced; role from code: incremented once per progress pass (0x828264); a child progresses its object (virtual slot +30) only when its stamp differs (0x81F7F0) }
    FDepthSorted: TPersistentObjectList;                { 158 identifier not evidenced; role from code: objects sorted by the distances in FSingles (0x4A9254, 0x827814) and rendered from the far end (virtual +94) }
    FSingles: TSingleList;                              { 15C }
    FInProgress: Boolean;                               { 160 identifier not evidenced; role from code: True while the progress routine 0x828264 runs; the culling 0x825714 and render 0x827908 routines do nothing while it is set }
    FUnknownEvent168: TDirectRenderEvent;               { 168 cleared by the constructor and copied by Assign like FOnRender; no call site in the image; role not evidenced }
    FUnknownEvent170: TDirectRenderEvent;               { 170 as FUnknownEvent168: role not evidenced }
    FOnRender: TDirectRenderEvent;                      { 178 }
    FUnknownEvent180: TDirectRenderEvent;               { 180 as FUnknownEvent168: role not evidenced }
    FOnChange: TXSpaceChangeEvent;                      { 188 }
    FGameObjects: TPersistentObjectList;                { 190 identifier not evidenced; role from code: TXGameObject registry indexed by the object's slot at its +174 (0x828554 assigns, 0x828694 moves, 0x828488 and 0x828630 release; slot 0 unused) }
    FAddedCount: Integer;                               { 194 identifier not evidenced; role from code: the AddChild override 0x8283C0 increments it and clamps it to the child count; 0x828450 resets it; no other reader in the unit }
    FFreeSlot: Integer;                                 { 198 identifier not evidenced; role from code: a free FGameObjects slot that 0x828554 reuses before appending, then clears; cleared by 0x828450 and when FReuseFreeSlot is switched off }
    FReuseFreeSlot: Boolean;                            { 19C identifier not evidenced; role from code: set by 0x82202C, which clears FFreeSlot when it switches to False; Create := True }
    FSortedPool: TObject;                               { 1A0 identifier not evidenced; role from code: render pool collection drawn by 0x826FA0, its items sorted by their order (+30) with FSortItems/FIntegers; the items of order 100 and 200 are kept for later in FOrder100Item/FOrder200Item }
    FFinalPool: TObject;                                { 1A4 identifier not evidenced; role from code: render pool collection drawn last in the culling pass (0x825FE0 after the other four; 0x825FE0 skips it when the context ignores materials) }
    FSortedShaderPool: TObject;                         { 1A8 identifier not evidenced; role from code: shader LOD pool collection drawn first by 0x8263A0, its items sorted by order; the item of order 300 is kept in FOrder300Item }
    FUnsortedPool: TObject;                             { 1AC identifier not evidenced; role from code: render pool collection drawn by 0x827688 item by item, without the order sort }
    FActorLODPool: TObject;                             { 1B0 identifier not evidenced; role from code: shader LOD pool collection drawn by 0x8272E0, which calls the XLODActor routines 0x566078/0x566E78 }
    FSortItems: TPersistentObjectList;                  { 1B4 identifier not evidenced; role from code: the pool items of a positive order collected by 0x8263A0/0x826FA0 and sorted with their orders in FIntegers (0x4A9348) }
    FIntegers: TIntegerList;                            { 1B8 }
    FContactStamp: Integer;                             { 1BC identifier not evidenced; role from code: incremented by the contact update 0x820058 of a child; each neighbour child stores it at its +74 so that a pair is handled once per update }
    FReflectionSectors: TPersistentObjectList;          { 1C0 identifier not evidenced; role from code: the visible sectors that 0x826AD8 collects when the water shader is active (XWaterShader 0x855FE0) and that the reflection pass 0x826770 draws again }
    FOrder100Item: TObject;                             { 1C4 identifier not evidenced; role from code: the pool item of order 100 kept by 0x826FA0 and drawn at the end of the culling pass (0x825D2E); cleared by 0x825714/0x827908 }
    FOrder200Item: TObject;                             { 1C8 identifier not evidenced; role from code: the pool item of order 200 kept by 0x826FA0 and drawn by 0x826F88 at the end of the culling pass }
    FOrder300Item: TObject;                             { 1CC identifier not evidenced; role from code: the shader pool item of order 300 kept by 0x8263A0 and drawn by 0x826288 with FOrder300Group }
    FOrder300Group: Integer;                            { 1D0 identifier not evidenced; role from code: the shader pool group (element of the collection list) of FOrder300Item, stored with it by 0x8263A0 and passed to 0x826288 (an object reference declared Integer by v1) }
    FMaxHeight: Single;                                 { 1D4 identifier not evidenced; role from code: the greatest height (vector component 1) of the children inside the grid, computed by 0x82817C }
    FQueryResult: TPersistentObjectList;                { 1D8 identifier not evidenced; role from code: the result list that the area queries 0x822F50, 0x8231C0, 0x8233F4, 0x823584, 0x823A60, 0x8242A8, 0x824778 clear and fill }
    FFreeQueue: TPersistentObjectList;                  { 1DC identifier not evidenced; role from code: objects queued once each by 0x828728 and freed at the end of the progress routine 0x828264 (virtual +4C: free the objects, then Clear); 0x828750 drops the queue }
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
  FRenderStamp := 0;
  FProgressStamp := 0;
  FContactStamp := 0;
  FMaxHeight := 0;
  dep_00822338;
end;

end.
