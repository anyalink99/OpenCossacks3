unit XTrackPointPreset;

{ TXTrackPointPreset (class TypeInfo 0x871A08, unit XTrackPointPreset, parent TObject, no published properties): a
  named track point preset; TXTrackPointLibrary (VMT 0x871A8C): the preset library, whose lookup by name (0x872708)
  is a native boundary (dep_<VA>). Their members are not used here. }

interface

type
  TXTrackPointPreset = class(TObject)
  end;

  TXTrackPointLibrary = class(TObject)
  public
    function dep_00872708(const Name: string): TXTrackPointPreset;
  end;

implementation

function TXTrackPointLibrary.dep_00872708(const Name: string): TXTrackPointPreset;
begin
  Result := nil;
end;

end.
