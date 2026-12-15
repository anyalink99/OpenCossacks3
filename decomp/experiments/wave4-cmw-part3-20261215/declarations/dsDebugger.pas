unit dsDebugger;

interface

uses dsProgram;

type
  TDSWatcher = class(TObject)
  public
    StackDepth: Integer;                         { $04 }
    CurrentBlock: TDSProgramBlock;               { $08 }
    Line: Integer;                               { $0C }
    Column: Integer;                             { $10 }
  end;

implementation

end.
