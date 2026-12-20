unit XCameraTrack;
{$I oc3.inc}

{ The camera track list of the native unit XCameraTrack (RTTI unit name), declared by the thirty-fourth
  class witness route (class-metadata-witness-34, CORE14) with the field names of the accepted XCameraTrack
  revision (pascal-game-template-bodies-XCameraTrack-20261204, whose own group does not publish the
  properties). Only the layout and the published properties are described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWScene, OSWCadencer, XDateTimeManager;

type
  { Thirty-fourth route (class-metadata-witness-34, CORE14): the camera track list with the field names of the
    accepted XCameraTrack revision. }
  TXCameraTrackList = class(TOSWUpdateAbleComponent)
  private
    FTracks: TList;                              { 30 }
    FCurrentTrackIndex: Integer;                 { 34 }
    FEnable: Boolean;                            { 38 }
    FCamera: TOSWCamera;                         { 3C }
    FDateTimeManager: TXDateTimeManager;         { 40 }
    FCadencer: TOSWCadencer;                     { 44 }
    procedure dep_00599888(Value: TOSWCamera);
    procedure dep_0059988C(Value: TXDateTimeManager);
    procedure dep_00599890(Value: Integer);
    function dep_005998AC: String;
    procedure dep_005998E4(Value: String);
    procedure dep_00599900(Value: Boolean);
    procedure dep_00599904(Value: TOSWCadencer);
  published
    property Camera: TOSWCamera read FCamera write dep_00599888;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write dep_0059988C;
    property CurrentTrackIndex: Integer read FCurrentTrackIndex write dep_00599890;
    property CurrentTrackName: String read dep_005998AC write dep_005998E4;
    property Enable: Boolean read FEnable write dep_00599900;
    property Cadencer: TOSWCadencer read FCadencer write dep_00599904;
  end;

implementation

procedure TXCameraTrackList.dep_00599888(Value: TOSWCamera); begin end;
procedure TXCameraTrackList.dep_0059988C(Value: TXDateTimeManager); begin end;
procedure TXCameraTrackList.dep_00599890(Value: Integer); begin end;
function TXCameraTrackList.dep_005998AC: String; begin end;
procedure TXCameraTrackList.dep_005998E4(Value: String); begin end;
procedure TXCameraTrackList.dep_00599900(Value: Boolean); begin end;
procedure TXCameraTrackList.dep_00599904(Value: TOSWCadencer); begin end;

end.
