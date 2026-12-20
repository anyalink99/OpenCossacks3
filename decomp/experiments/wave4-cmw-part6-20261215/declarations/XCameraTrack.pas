unit XCameraTrack;

interface

uses Classes, OSWParents;

type
  TXCameraTrackList = class(TOSWUpdateAbleComponent)
  public
    FTracks: TList;
    FCurrentIndex: Integer;
    FActive: Boolean;
    FCamera: TObject;
    FField0859: TObject;
    FCadencer: TObject;
  end;

implementation

end.
