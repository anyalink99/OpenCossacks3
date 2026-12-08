unit dsProgram;

{ Classes of the native unit dsProgram (IDR segment TypeInfo unit) declared by the fifty-second class witness route
  (class-metadata-witness-52, CLS19). Only the layout is described: the methods stay native. }

interface

uses dsBase;

type
  { Fifty-second route: a block of a compiled script program (descriptive names). }
  TDSProgramBlock = class(TDSTypeCompileBase)
  private
    FBlocks: TDSBaseObjectList;                  { 60 }
    FProgram: TDSTypeCompileBase;                { 64 TDSProgram }
  end;

implementation

end.
