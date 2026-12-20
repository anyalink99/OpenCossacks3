unit XLightSourceManager;
{$I oc3.inc}

{ Classes of the native unit XLightSourceManager declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Classes of detached-TypeInfo units whose fields the record's published field accessors name, and the fields their
  installed code evidences (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses OSWMisc, OSWScene;

type
  TXLightSourceManager = class(TObject)
  private
    FScene: TOSWScene;                           { 04 }
    FFileName: String;                           { 08 }
    FMainIndex: Integer;                         { 0C }
    FShadowIndex: Integer;                       { 10 }
    FLensFlareIndex: Integer;                    { 14 }
    FMoonIndex: Integer;                         { 18 }
    FAttached: Boolean;                          { 1C }
  end;

implementation

end.
