unit XCursor;

{ Classes of the native unit XCursor (RTTI unit name) declared by the class witness routes. }

interface

uses Classes, OSWMisc, OSWTexture, OSWHUDObjects;

type
  { Eighth route (class-metadata-witness-8): own fields and published properties from the RTTI; the
    UseIconCursors setter is a dep_<VA> boundary of its installed body; the material library field is typed with
    its nearest declarable ancestor (owner decision B2). Other methods are outside this description. }
  TXCursorsCollection = class(TCollection)
  private
    FFileName: String;
    FUseIconCursors: Boolean;
    FMaterialLibrary: TOSWMaterialLibrary;
    procedure dep_005A68BC(Value: Boolean);
  published
    property FileName: String read FFileName write FFileName;
    property UseIconCursors: Boolean read FUseIconCursors write dep_005A68BC;
  end;

type
  { type stub; layout declared elsewhere or pending (RTTI unit name XCursor): no declaration in the installed routes or accepted layers. }
  TXCursorLayer = class(TOSWHUDSprite);


implementation

procedure TXCursorsCollection.dep_005A68BC(Value: Boolean); begin end;

end.
