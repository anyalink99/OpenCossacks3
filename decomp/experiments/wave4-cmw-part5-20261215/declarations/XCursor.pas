unit XCursor;

interface

uses
  Wave4Base, XViewer;

type
  TXCursorLayer = class(TOSWHUDSprite)
  public
    FCursorIndex: Integer;
    FViewer: TXViewer;
    FField0199: Boolean;
    FCursors: TXCursorsCollection;
  end;

implementation

end.
