unit XRace;

interface

uses
  Classes, Wave4Base;

type
  TXRace = class(TCollectionItem)
  public
    FTag: Integer;
    FName: AnsiString;
    FDescription: AnsiString;
    FPriority: Integer;
    FEnabled: Boolean;
    FGlobalStateMachine: TXStateMachine;
    FGroupsStateMachine: TXStateMachine;
    FGlobalStateMachineEnabled: Boolean;
    FGroupsStateMachineEnabled: Boolean;
    FGlobalStateMachineInterval: Integer;
    FGroupsStateMachineInterval: Integer;
    FObjectCollection: TXObjectCollection;
  end;

  TXRaces = class(TCollection)
  public
    FLODActorLibrary: TXLODActorLibrary;
    FStateMachineLibrary: TXStateMachineLibrary;
  end;

implementation

end.
