unit XGroupDataViewer;

{ Classes of the native unit XGroupDataViewer declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Owned lists and collections of their unit (RTTI unit name); each field is evidenced by its installed constructor,
  destructor or loader and named after that role (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWScene;

type
  TXGroupDataViewerCollection = class(TCollection)
  private
    FOwner: TOSWBaseSceneObject;                 { 18 TXGroupDataViewer }
  end;

  { Sixty-second route (class-metadata-witness-62, ANON17): the player zone collection. FOwner as for
    TXGroupDataViewerCollection; the other names are descriptive (identifier not evidenced; role from code) after the
    zone outline routine 0x5D90C8. declarations.json cites the native accesses. }
  TXPlayerZonesCollection = class(TCollection)
  private
    FOwner: TOSWBaseSceneObject;                 { 18 TXGroupDataViewer }
    FFollowGround: Boolean;                      { 1C identifier not evidenced; role from code }
    FRadiusFactor: Single;                       { 20 identifier not evidenced; role from code }
    FHeight: Single;                             { 24 identifier not evidenced; role from code }
    FSegmentLength: Single;                      { 28 identifier not evidenced; role from code }
  end;

type
  { type stub; layout declared elsewhere or pending (RTTI unit name XGroupDataViewer): no declaration in the installed routes or accepted layers. }
  TXGroupDataViewer = class(TOSWBaseSceneObject);


implementation

end.
