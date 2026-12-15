unit XDScriptDebug;

interface

uses
  Classes, Wave4Base;

type
  TXDebugLines = class(TXTracerParticle)
  public
    Lines: TPersistentObjectList;
  end;

  TXDebugLinesManager = class(TXTracerFXManager)
  published
    FDebugLines: TXDebugLines;
  end;

implementation

end.
