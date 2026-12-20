unit XClouds;
{$I oc3.inc}

{ Classes of the native unit XClouds (RTTI unit name) declared by the tenth class witness route
  (class-metadata-witness-10): the cloud billboard scene object. Its published properties are the PropInfo of the
  game (static setters are dep_<VA> boundaries of installed bodies; Visible is TOSWBaseSceneObject's, re-published);
  the two last Singles are the billboard extents the render method scales the two billboard axes with (descriptive
  names, no name reaches the image). Methods are outside this description. }

interface

uses Classes, OSWScene;

type
  { Thirty-eighth route: the collection of the cloud items of a clouds block. }
  TXCloudsCollection = class(TCollection)
  private
    FFileName: String;                           { 18 }
  published
    property FileName: String read FFileName;
  end;

  TXCloud = class(TOSWCustomSceneObject)
  private
    FActive: Boolean;
    FHDispersion: Single;
    FBillboardFactor: Single;
    FAlphaLerpDistance: Single;
    FSpeedFactor: Single;
    FWidth: Single;
    FDepth: Single;
    procedure dep_005909D4(Value: Boolean);
    procedure dep_005909DC(Value: Single);
    procedure dep_005909EC(Value: Single);
    procedure dep_005909FC(Value: Single);
    procedure dep_00590A0C(Value: Single);
  published
    property Visible;
    property Active: Boolean read FActive write dep_005909D4;
    property HDispersion: Single read FHDispersion write dep_005909DC;
    property BillboardFactor: Single read FBillboardFactor write dep_005909EC;
    property AlphaLerpDistance: Single read FAlphaLerpDistance write dep_005909FC;
    property SpeedFactor: Single read FSpeedFactor write dep_00590A0C;
  end;

implementation

procedure TXCloud.dep_005909D4(Value: Boolean); begin end;
procedure TXCloud.dep_005909DC(Value: Single); begin end;
procedure TXCloud.dep_005909EC(Value: Single); begin end;
procedure TXCloud.dep_005909FC(Value: Single); begin end;
procedure TXCloud.dep_00590A0C(Value: Single); begin end;

end.
