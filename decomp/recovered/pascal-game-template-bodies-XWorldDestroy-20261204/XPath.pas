unit XPath;
{ The real unit XPath as far as XCollisionMask's declaration needs it (TXCollisionInterface.FPath is a TXPath): the
  declarations of the XPath revision (game-template-bodies-XPath-20261202), unchanged except that TXPath's destructor,
  that layer's body, is neither declared nor implemented here. Two classes in their native order: the A* node list
  TXAStarList (VMT 0x85BAB8, size 0x1C, parent the OSW fork's TPersistentObjectList, no fields of its own) and the path
  finder TXPath (VMT 0x85BBF8, size 0x38, parent TObject). TXAStarList is `.1`, TXPath `.2`, its cell array `.3`, the
  element `.4` and the static array `.5` of its two list arrays, and its path `.6` (the native records
  0x85BB38..0x85BB8C, unit XPath); this layer reads none of them.

  Layout (the XPath revision's): 0x04 the world and 0x08 the collision interface are typed TObject (owner decision B2;
  XPath cannot use XCollisionMask in its interface, which uses XPath), 0x0C the path length, 0x10/0x18 the start and
  goal cells, 0x20 the cell array, 0x24 the two list arrays, 0x2C/0x30 the two TXAStarList objects, 0x34 the path. The
  cell record has no TypeInfo: its name TXPathCell is invented and does not reach the image (owner decision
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
  end;

implementation

end.
