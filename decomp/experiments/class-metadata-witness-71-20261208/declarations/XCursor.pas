unit XCursor;

{ Classes of the native unit XCursor (RTTI unit name) declared by the class witness routes. }

interface

uses Classes, OSWMisc, OSWTexture, Windows;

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

  { Seventy-first route (META19): a cursor of the cursor collection (published file names, size and hot spot). }
  TXCursorItem = class(TCollectionItem)
  private
    FCursor: Integer;                            { 0C }
    FName: String;                               { 10 }
    FFileIcon: String;                           { 14 }
    FFileTexture: String;                        { 18 }
    FMaterial: TOSWLibMaterial;                  { 1C }
    FCursorWidth: Integer;                       { 20 }
    FCursorHeight: Integer;                      { 24 }
    FSpotX: Integer;                             { 28 }
    FSpotY: Integer;                             { 2C }
    FCursorHandle: HCURSOR;                      { 30; identifier not evidenced; role from code }
  published
    property Name: String read FName write FName;
    property FileIcon: String read FFileIcon write FFileIcon;
    property FileTexture: String read FFileTexture write FFileTexture;
    property Cursor: Integer read FCursor write FCursor;
    property Material: TOSWLibMaterial read FMaterial;
    property CursorWidth: Integer read FCursorWidth write FCursorWidth;
    property CursorHeight: Integer read FCursorHeight write FCursorHeight;
    property SpotX: Integer read FSpotX write FSpotX;
    property SpotY: Integer read FSpotY write FSpotY;
  end;

implementation

procedure TXCursorsCollection.dep_005A68BC(Value: Boolean); begin end;

end.
