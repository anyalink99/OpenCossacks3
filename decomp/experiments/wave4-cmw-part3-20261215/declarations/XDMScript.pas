unit XDMScript;

interface

uses Classes, dsProgram;

type
  TXSerialPostInfo = class(TObject)
  public
    Data: Pointer;                               { $04 }
    Name: AnsiString;                            { $08 }
    Machine: TObject;                            { $0C TXStateMachine }
  end;

  TScriptThread = class(TThread)
  public
    FProgram: TDSProgram;                        { $40 }
  end;

implementation

end.
