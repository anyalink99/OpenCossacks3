program ZlibCoreSmoke;

{$APPTYPE CONSOLE}

uses Classes, SysUtils, ZLib;

procedure Check(Test: Boolean; const Message: string);
begin
  if not Test then
    raise Exception.Create(Message);
end;

procedure RoundTrip(Size: Integer; Level: TCompressionLevel);
var
  Input, Output: AnsiString;
  PackedStream: TMemoryStream;
  Writer: TCompressionStream;
  Reader: TDecompressionStream;
  I, Count: Integer;
  Extra: Char;
begin
  SetLength(Input, Size);
  SetLength(Output, Size);
  for I := 0 to Size - 1 do
    if I mod 113 < 102 then
      Input[I + 1] := Chr((I div 113) mod 17)
    else
      Input[I + 1] := Chr((I * 13 + I div 5) and $FF);

  PackedStream := TMemoryStream.Create;
  try
    Writer := TCompressionStream.Create(Level, PackedStream);
    try
      I := 0;
      while I < Size do
      begin
        Count := Size - I;
        if Count > 4093 then Count := 4093;
        Check(Writer.Write(Input[I + 1], Count) = Count, 'short write');
        Inc(I, Count);
      end;
      Check(Writer.Seek(0, soFromCurrent) = Size, 'writer position');
    finally
      Writer.Free;
    end;
    PackedStream.SaveToFile(Format('stream-%d-%d.bin', [Size, Ord(Level)]));

    PackedStream.Position := 0;
    Reader := TDecompressionStream.Create(PackedStream);
    try
      I := 0;
      while I < Size do
      begin
        Count := Size - I;
        if Count > 2573 then Count := 2573;
        Check(Reader.Read(Output[I + 1], Count) = Count, 'short read');
        Inc(I, Count);
      end;
      Check(Reader.Read(Extra, 1) = 0, 'trailing output');
      Check(Input = Output, 'data mismatch');
      if Size > 0 then
      begin
        Check(Reader.Seek(0, soFromBeginning) = 0, 'reader reset');
        Check((Reader.Read(Extra, 1) = 1) and (Extra = Input[1]), 'reset data mismatch');
      end;
    finally
      Reader.Free;
    end;
  finally
    PackedStream.Free;
  end;
end;

procedure Run;
var
  Level: TCompressionLevel;
begin
  for Level := Low(TCompressionLevel) to High(TCompressionLevel) do
  begin
    RoundTrip(0, Level);
    RoundTrip(1, Level);
    RoundTrip(65537, Level);
    RoundTrip(262177, Level);
  end;
end;

begin
  try
    Run;
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      Halt(1);
    end;
  end;
end.
