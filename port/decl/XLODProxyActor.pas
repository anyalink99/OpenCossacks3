unit XLODProxyActor;
{$I oc3.inc}

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses Classes, OSWScene, OSWVectorFileObjects;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): RTTI unit name. }
  TXLODProxyActor = class(TOSWBaseSceneObject)
  private
    FMasterObject: TOSWBaseMesh; { A0 }
    FLOD: Integer; { A4 }
    FField0627: Integer; { A8 }
    Member0012: Integer; { AC }
    Member0011: Integer; { B0 }
    FCurrentFrame: Integer; { B4 }
    FFrameDelta: Single; { B8 }
    FField0959: Integer; { BC }
    FMaxFrameBlend: Integer; { C0 }
    FMinFrameBlend: Integer; { C4 }
    FStartFrame: Integer; { C8 }
    FEndFrame: Integer; { CC }
    FAnimationMode: Byte; { D0 }
    FOnFrameChanged: TNotifyEvent; { D8 }
    FOnEndFrameReached: TNotifyEvent; { E0 }
    FOnStartFrameReached: TNotifyEvent; { E8 }
    Member0060: Integer; { F0 }
    FMaterialIndex: Integer; { F4 }
    FIntervalFactor: Single; { F8 }
    FOnMaterialChanged: TNotifyEvent; { 100 }
    FProgressTimes: array[0..3] of Integer; { 108 }
    FLastProgressTime: Double; { 118 }
    FField0545: TNotifyEvent; { 120 }
    FField0211: Boolean; { 128 }
    FLastFrame: Integer; { 12C }
    FField0597: Integer; { 130 }
    FField0589: Integer; { 134 }
  end;


implementation

end.
