unit XScenario;
{$I oc3.inc}

{ Scenario actions of the native unit XScenario (IDR segment _Unit319), declared by the sixteenth class witness route
  (class-metadata-witness-16). The game links TXAction, TXActionCamera, TXActionCameraTrack, TXActionGroup,
  TXScenario and TXScenarioList without RTTI ($M-); the sibling builds of the same unit (Cossacks 3 editor.exe, Real
  Warfare editor.exe, XIII Century editor.exe) carry TXAction's class TypeInfo with unit name XScenario, the same
  InstanceSize $18 and parent TObject (coordinator decision 2026-12-04, extension of Q-ANONE-1); TXActionCamera and
  TXActionCameraTrack lie in the same game segment (Q-META12-3). Only the layout is described: the methods stay
  native. Fields: installed code of the game and its InitTables (declarations.json); TXAction's field names are the
  sibling builds' published property names, the camera actions' names the XML attributes their save routines write.
  FScenario holds the owning TXScenario, typed as the nearest declarable ancestor TObject (owner decision B2). }

interface

type
  TXAction = class(TObject)
  private
    FCanPlayImmediately: Boolean;            { 04 }
    FDeltaTime: Double;                      { 08 }
    FScenario: TObject;                      { 10 TXScenario }
    FScenarioStateName: String;              { 14 }
  end;

  TXActionCamera = class(TXAction)
  private
    FCameraName: String;                     { 18 }
  end;

  TXActionCameraTrack = class(TXAction)
  private
    FCameraTrackName: String;                { 18 }
  end;

implementation

end.
