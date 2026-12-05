unit XWaterField;

{ Classes of the native unit XWaterField declared by the thirtieth class witness route (class-metadata-witness-30, META18).
  The water field list of the native unit XWaterField (IDR method prefix TXWaterFields.Create): two fields named
  after the published properties of the sibling builds (Real Warfare / XIII Century editor.exe), the owned item list
  descriptive.
  Only the layout is described: the methods stay native. }

interface

uses OSWPersistentClasses, OSWScene;

type
  TXWaterFields = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FParentSceneObject: TOSWBaseSceneObject;     { 08 }
    FWaterManager: TObject;                      { 0C TXWaterManager }
  end;

type
  { Thirtieth route (class-metadata-witness-30, META18), second batch: The water field of the native unit XWaterField
    (RTTI unit name): names after the published properties of the sibling builds (Real Warfare / XIII Century
    editor.exe); the game's own TypeInfo publishes none. }
  TXWaterField = class(TOSWBaseSceneObject)
  private
    FName: String;                               { A0 }
    FHeight: Single;                             { A4 }
    FWidth: Single;                              { A8 }
    FWaterFields: TXWaterFields;                 { AC }
  end;

implementation

end.
