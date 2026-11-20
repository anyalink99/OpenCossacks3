library ZlibProbe;

uses Classes, ZLib;

function KeepStreams(Stream: TStream; Buffer: Pointer; Count: Integer): Integer;
var
  Writer: TCompressionStream;
  Reader: TDecompressionStream;
begin
  Writer := TCompressionStream.Create(clDefault, Stream);
  try
    Writer.Write(Buffer^, Count);
  finally
    Writer.Free;
  end;
  Reader := TDecompressionStream.Create(Stream);
  try
    Result := Reader.Read(Buffer^, Count);
  finally
    Reader.Free;
  end;
end;

exports KeepStreams;

begin
end.
