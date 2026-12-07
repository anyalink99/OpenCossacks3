unit XPHDR;

{ Classes of the native unit XPHDR declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Classes of detached-TypeInfo units whose fields the record's published field accessors name, and the fields their
  installed code evidences (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWPersistentClasses, OSWTexture;

type
  TXPHDRCollection = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FCurrentHDRIndex: Integer;                   { 08 }
    FHDR: TObject;                               { 0C TXPHDR }
    FLightShader: TOSWShader;                    { 10 TXLightShader }
    FLightPatterns: TCollection;                 { 14 TXLightPatterns }
  end;

implementation

end.
