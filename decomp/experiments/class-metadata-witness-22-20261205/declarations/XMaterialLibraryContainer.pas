unit XMaterialLibraryContainer;

{ Classes of the native unit XMaterialLibraryContainer declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Container classes whose fields their installed constructor, destructor and unit routines evidence; names from their
  published property (detached TypeInfo record) or the role that code gives each field (declarations.json:
  name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc;

type
  TXMaterialLibraryContainer = class(TObject)
  private
    FMaterialLibrary: TOSWCadenceAbleComponent;  { 04 TOSWMaterialLibrary }
    FTextureFileNames: TStringList;              { 08 }
  end;

implementation

end.
