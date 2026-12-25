unit OSWScreen;

interface

type
  TResolution = 0..1024;
  TVideoMode = packed record
    Width: Word;
    Height: Word;
    ColorDepth: Byte;
    MaxFrequency: Byte;
    Description: string;
  end;

var
  vVideoModes: array of TVideoMode; // @00A38878

function GetIndexFromResolution(Width, Height, Depth, MatchFreq: Integer): TResolution; // @0058F0A0

implementation

function GetIndexFromResolution(Width, Height, Depth, MatchFreq: Integer): TResolution; {@0058F0A0}
begin
end;

end.
