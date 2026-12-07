unit x64_Linker;

{ Classes of the native unit x64_Linker declared by the forty-fourth class witness route (class-metadata-witness-44,
  META15W). TX64_Linker: the PACKAGEINFO unit x64_Linker of its name (IDR segment _Unit374); TX64_LinkerProg: its
  segment mate. }

interface

uses dsBase, dsCommon, x64_Command;

type
  TX64_Linker = class;

  { Forty-fourth route (META15W): a linked program of the x64 linker; descriptive names. }
  TX64_LinkerProg = class(TX64_Commands)
  private
    FProgram: TDSBaseObject;                     { 10 TDSTypeCompileBase }
    FLinker: TX64_Linker;                        { 14 }
    FParent: TX64_LinkerProg;                    { 18 }
  end;

  { Forty-fourth route (META15W): the x64 linker; descriptive names. }
  TX64_Linker = class(TObject)
  private
    FPrograms: TDSList;                          { 04 }
    FCurrentProgram: TX64_LinkerProg;            { 08 }
    FRootProgram: TDSBaseObject;                 { 0C TDSTypeCompileBase }
  end;

implementation

end.
