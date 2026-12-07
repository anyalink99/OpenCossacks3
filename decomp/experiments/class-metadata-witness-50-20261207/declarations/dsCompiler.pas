unit dsCompiler;

{ Classes of the native unit dsCompiler declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18): data classes whose fields only the installed code of their unit (or
  of the class that owns them) touches; names from the property / XML attribute literals that code uses with each
  field, else descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest
  declarable ancestor (B2, the real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses dsBase, dsCommon;

type
  TDSCompileLoopInfo = class(TObject)
  private
    FContinueLabel: TDSBaseObject;               { 04 TDSLabel }
    FBreakLabel: TDSBaseObject;                  { 08 TDSLabel }
    FName: string;                               { 0C }
  end;

  { Fiftieth route: the DelphiScript compiler (descriptive names). }
  TDSCompiler = class(TDSBaseObject)
  private
    FLinker: TObject;                            { 18 TX64_Linker }
    FCurrentBlock: TObject;                      { 1C }
    FActiveBlock: TObject;                       { 20 }
    FLabels: TDSList;                            { 24 }
    FResult: Pointer;                            { 28 }
  end;

implementation

end.
