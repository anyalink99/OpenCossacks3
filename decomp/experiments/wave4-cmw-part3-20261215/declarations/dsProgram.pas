unit dsProgram;

interface

uses dsBase;

type
  TDSProgram = class;

  TDSProgramBlock = class(TDSTypeCompileBase)
  public
    Blocks: TDSBaseObjectList;                   { $60 }
    Member1098: TDSProgram;                   { $64 }
  end;

  TDSProgram = class(TDSTypeCompileBase)
  public
    Member0066: TObject;                         { $60 }
    MainBlock: TDSProgramBlock;                  { $64 }
    CurrentBlock: TDSProgramBlock;               { $68 }
    Member0086: TDSProgram;                { $6C }
    Depth: Integer;                              { $70 }
    ResultVariable: TDSVariable;                 { $74 }
    Member1248: Integer;                      { $78 }
    ArgumentsSize: Integer;                      { $7C }
  end;

implementation

end.
