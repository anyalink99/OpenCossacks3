library Carrier;

uses
  XCameraTrack;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXCameraTrackPoint;
    1: Result := TXCameraTrack;
    2: Result := TXCameraTrackList;
    3: Result := @TXCameraTrack.GetNextTrackPoint;
    4: Result := @TXCameraTrack.JumpCameraToTrackPoint;
    5: Result := @TXCameraTrackList.LoadFromBinFile;
    6: Result := @TXCameraTrackList.SaveToBinFile;
    7: Result := TypeInfo(TXCameraTrackPoint);
    8: Result := TypeInfo(TXCameraTrack);
  end;
end;

exports
  Keep;

begin
end.
