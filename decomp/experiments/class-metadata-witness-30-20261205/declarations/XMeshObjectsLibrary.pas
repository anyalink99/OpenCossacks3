unit XMeshObjectsLibrary;

{ Classes of the native unit XMeshObjectsLibrary declared by the thirtieth class witness route (class-metadata-witness-30, META18).
  The mesh object library of the native unit XMeshObjectsLibrary (unit name from the class's own detached TypeInfo
  record, Q-META10-1): the lists and the memory viewer that its installed constructor creates; descriptive names
  after the unit's routines.
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWPersistentClasses;

type
  TXMeshObjectsLibrary = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FMemoryViewer: TComponent;                   { 08 TOSWMemoryViewer }
    FClassItems: TPersistentObjectList;          { 0C }
  end;

implementation

end.
