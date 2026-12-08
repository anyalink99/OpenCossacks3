unit XMeshObjectsLibrary;

{ Sixty-third route (class-metadata-witness-63, ANON17): the mesh objects data of the native unit XMeshObjectsLibrary
  (detached class TypeInfo unit; IDR unit _Unit142). Fields whose only attributable accesses are the constructor's
  zero store (and the destructor's Free) are FUnknown<OFFSET> (COORDINATOR 2026-12-08); other names descriptive
  (identifier not evidenced; role from code); undeclared class types as their nearest declarable ancestor (B2).
  Methods are outside this description. }

interface

uses OSWPersistentClasses;

type
  TXMeshObjectsData = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FMeshObjects: TPersistentObjectList;         { 08 TMeshObjectList; identifier not evidenced; role from code }
    FName: String;                               { 0C identifier not evidenced; role from code }
    FOwner: TObject;                             { 10 TXMeshObjectsLibrary; identifier not evidenced; role from code }
    FRefCount: Integer;                          { 14 identifier not evidenced; role from code }
    FUnknown18: TObject;                         { 18 zeroed by the constructor and freed by the destructor; role not evidenced }
    FUnknown1C: TObject;                         { 1C zeroed by the constructor and freed by the destructor; role not evidenced }
    FUnknown20: TObject;                         { 20 zeroed by the constructor and freed by the destructor; role not evidenced }
    FUnknown24: TObject;                         { 24 zeroed by the constructor and freed by the destructor; role not evidenced }
    FUnknown28: Integer;                         { 28 only written (zero) by the constructor; role not evidenced }
  end;

implementation

end.
