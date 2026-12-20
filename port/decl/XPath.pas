unit XPath;
{$I oc3.inc}
{ Source revision of GB0085BE98 (game-template-bodies-96-20261123): the real unit XPath with its two classes in their
  native order: the A* node list TXAStarList (VMT 0x85BAB8, size 0x1C, parent the OSW fork's TPersistentObjectList,
  no fields of its own) and the path finder TXPath (VMT 0x85BBF8, size 0x38, parent TObject; IDR names its
  constructor XPath.TXPath.Create, 0x85BE1C). Delphi 7 numbers a unit's anonymous types in declaration order, every
  class declaration takes one number before its fields, and a static array with a managed element type takes one
  after its element: TXAStarList is `.1`, TXPath `.2`, its cell array `.3`, the element `.4` and the static array `.5`
  of its two list arrays, and its path `.6` (the native records 0x85BB38..0x85BB8C, unit XPath).

  Layout (native constructor 0x85BE1C, destructor 0x85BE98 and the accepted views of the unit's routines):
  0x04 the world (XWorld.TXWorld: 0x7D9440 converts a cell to a world vector, rounds 131/133) and 0x08 the collision
  interface (TXCollisionInterface, unit _Unit332: 0x84A958 tests a cell, round 80) belong to classes that no
  installed source declares; both descend from TObject and are typed TObject (owner decision B2, 2026-12-02). The
  constructor clears 4, 8, 0x0C and 0x10..0x1C. 0x0C is the path length (0x85F618 compares it with 2); 0x10 and 0x18
  are the start and goal cells, passed to 0x7D9440 like the elements of 0x20 and 0x34. The cells are integer pairs
  (0x85F740 compares the coordinates of 0x34's elements as integers; 0x85BF0C moves 0x20's elements as two dwords).
  0x2C and 0x30 are the two TXAStarList objects the constructor creates. The cell record has no TypeInfo (unmanaged
  8-byte elements, element type 2 nil): its name TXPathCell is invented and does not reach the image (owner decision
  2026-12-01). }

interface

uses
  OSWPersistentClasses;

type
  TXPathCell = record
    X, Y: Integer;
  end;

  TXAStarList = class(TPersistentObjectList)
  end;

  TXPath = class(TObject)
    FWorld: TObject;                              { 04 }
    FCollision: TObject;                          { 08 }
    FCount: Integer;                              { 0C }
    FStart: TXPathCell;                           { 10 }
    FGoal: TXPathCell;                            { 18 }
    FCells: array of TXPathCell;                  { 20 }
    FLists: array[0..1] of array of TXPathCell;   { 24 }
    FOpen: TXAStarList;                           { 2C }
    FClosed: TXAStarList;                         { 30 }
    FPath: array of TXPathCell;                   { 34 }
    destructor Destroy; override;
  end;

implementation

destructor TXPath.Destroy;
begin
  FOpen.Destroy;
  FClosed.Destroy;
  FCells := nil;
  FLists[0] := nil;
  FLists[1] := nil;
  FPath := nil;
  inherited Destroy;
end;

end.
