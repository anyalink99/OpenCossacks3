unit XTrackPointPreset;
{$I oc3.inc}

{ Classes of the native unit XTrackPointPreset declared by the twenty-second class witness route (class-metadata-witness-22, META16).
  Track point presets: the move infos, presets and preset library of the unit, with the fields that the XML
  attributes of their installed load routines name and the fields whose role their installed item, sort, find and
  file routines establish (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses OSWPersistentClasses;

type
  TXTrackPointPreset = class;

  TXTrackPointMoveInfo = class(TObject)
  private
    FOwner: TXTrackPointPreset;                  { 04 }
    FIndex: Integer;                             { 08 }
    FMoveStep: Single;                           { 0C }
    FTurnRadius: Single;                         { 10 }
    FIntervalMin: Single;                        { 14 }
    FIntervalMax: Single;                        { 18 }
    FAccelStart: Single;                         { 1C }
    FAccelStop: Single;                          { 20 }
    FMaxTurnAngle: Single;                       { 24 }
    FNextMoveStep: Single;                       { 28 }
    FAnimCycle: String;                          { 2C }
    FAnimCycleIndex: Integer;                    { 30 }
    FAnimStart: String;                          { 34 }
    FAnimStartIndex: Integer;                    { 38 }
    FAnimStop: String;                           { 3C }
    FAnimStopIndex: Integer;                     { 40 }
    FAnimInc: String;                            { 44 }
    FAnimIncIndex: Integer;                      { 48 }
    FAnimDec: String;                            { 4C }
    FAnimDecIndex: Integer;                      { 50 }
    FAnimTLeft: String;                          { 54 }
    FAnimTLeftIndex: Integer;                    { 58 }
    FAnimTRight: String;                         { 5C }
    FAnimTRightIndex: Integer;                   { 60 }
  end;

  TXTrackPointPreset = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FName: String;                               { 08 }
    FMaxTurnAngle: Single;                       { 0C }
    FMaxStrafeDist: Single;                      { 10 }
    FStrafeMoveStep: Single;                     { 14 }
    FMinMoveStep: Single;                        { 18 }
    FMaxMoveStep: Single;                        { 1C }
    FZeroStart: Boolean;                         { 20 }
    FSlowSpeedDist: Single;                      { 24 }
    FAnimIdleTurnLeft: String;                   { 28 }
    FAnimIdleTurnLeftIndex: Integer;             { 2C }
    FAnimIdleTurnRight: String;                  { 30 }
    FAnimIdleTurnRightIndex: Integer;            { 34 }
    FAnimIdle: String;                           { 38 }
    FAnimIdleIndex: Integer;                     { 3C }
    FAnimIdleStop: String;                       { 40 }
    FAnimIdleStopIndex: Integer;                 { 44 }
    FAnimForward: String;                        { 48 }
    FAnimForwardIndex: Integer;                  { 4C }
    FAnimBackward: String;                       { 50 }
    FAnimBackwardIndex: Integer;                 { 54 }
    FAnimLeft: String;                           { 58 }
    FAnimLeftIndex: Integer;                     { 5C }
    FAnimRight: String;                          { 60 }
    FAnimRightIndex: Integer;                    { 64 }
  end;

  TXTrackPointLibrary = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FFileName: String;                           { 08 }
  end;

implementation

end.
