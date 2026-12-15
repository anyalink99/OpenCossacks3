unit dsProgram;

interface

uses dsBase;

type
  TDSProgram = class;

  TDSProgramBlock = class(TDSTypeCompileBase)
  public
    Blocks: TDSBaseObjectList;                   { $60 }
    OwningProgram: TDSProgram;                   { $64 }
  end;

  TDSProgram = class(TDSTypeCompileBase)
  public
    DebugOwner: TObject;                         { $60 }
    MainBlock: TDSProgramBlock;                  { $64 }
    CurrentBlock: TDSProgramBlock;               { $68 }
    EnclosingProgram: TDSProgram;                { $6C }
    Depth: Integer;                              { $70 }
    ResultVariable: TDSVariable;                 { $74 }
    VariablesSize: Integer;                      { $78 }
    ArgumentsSize: Integer;                      { $7C }
  end;

implementation

end.
