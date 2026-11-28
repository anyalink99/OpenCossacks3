unit GB00542D94;
interface
type
TTGAHeader = packed record
  IDLength: Byte;
  ColorMapType: Byte;
  ImageType: Byte;
  ColorMapOrigin: Word;
  ColorMapLength: Word;
  ColorMapEntrySize: Byte;
  XOrigin: Word;
  YOrigin: Word;
  ImageWidth: Word;
  ImageHeight: Word;
  PixelSize: Byte;
  ImageDescriptor: Byte;
end;
TPixelFormat = (pfDevice, pf1bit, pf4bit, pf8bit, pf15bit, pf16bit, pf24bit, pf32bit, pfCustom);
TStream = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buffer; Count: Longint): Longint; virtual;
  procedure V4; virtual;
  function Seek(Offset: Longint; Origin: Word): Longint; virtual;
end;
TGraphic = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  function GetHeight: Integer; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  function GetWidth: Integer; virtual;
  procedure V12; virtual;
  procedure SetHeight(Value: Integer); virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure SetWidth(Value: Integer); virtual;
end;
TBitmap = class(TGraphic)
  procedure dep_004386F4(Value: TPixelFormat);
  function dep_00437770(Row: Integer): Pointer;
end;
ETGAException = class(TObject)
  constructor dep_00410DD4(const Msg: AnsiString);
end;
ETGAClass = class of ETGAException;
TTGAImage = class(TBitmap)
  procedure LoadFromStream(Stream: TStream);
end;
var dep_00542B48: ETGAClass;
procedure dep_00542BA4(Stream: TStream; Dest: PChar; BufSize: Integer);
procedure dep_00542C3C(Stream: TStream; Dest: PChar; BufSize: Integer);
function dep_0040C758(Value: Integer): AnsiString;
implementation
procedure TStream.V0; begin end; procedure TStream.V1; begin end; procedure TStream.V2; begin end;
procedure TStream.V4; begin end;
function TStream.Read(var Buffer; Count: Longint): Longint; begin Result := 0; end;
function TStream.Seek(Offset: Longint; Origin: Word): Longint; begin Result := 0; end;
procedure TGraphic.V0; begin end; procedure TGraphic.V1; begin end; procedure TGraphic.V2; begin end;
procedure TGraphic.V3; begin end; procedure TGraphic.V4; begin end; procedure TGraphic.V5; begin end;
procedure TGraphic.V6; begin end; procedure TGraphic.V7; begin end; procedure TGraphic.V9; begin end;
procedure TGraphic.V10; begin end; procedure TGraphic.V12; begin end; procedure TGraphic.V14; begin end;
procedure TGraphic.V15; begin end;
function TGraphic.GetHeight: Integer; begin Result := 0; end;
function TGraphic.GetWidth: Integer; begin Result := 0; end;
procedure TGraphic.SetHeight(Value: Integer); begin end;
procedure TGraphic.SetWidth(Value: Integer); begin end;
procedure TBitmap.dep_004386F4(Value: TPixelFormat); begin end;
function TBitmap.dep_00437770(Row: Integer): Pointer; begin Result := nil; end;
constructor ETGAException.dep_00410DD4(const Msg: AnsiString); begin end;
procedure dep_00542BA4(Stream: TStream; Dest: PChar; BufSize: Integer); begin end;
procedure dep_00542C3C(Stream: TStream; Dest: PChar; BufSize: Integer); begin end;
function dep_0040C758(Value: Integer): AnsiString; begin Result := ''; end;
procedure TTGAImage.LoadFromStream(Stream: TStream);
var
  UnpackBuf: PChar;
  RowSize: Integer;
  Header: TTGAHeader;
  Y, BufSize: Integer;
  VerticalFlip: Boolean;

  function dep_00542D7C(Y: Integer): Pointer;
  begin
    Result := dep_00437770(Y);
  end;

begin
  Stream.Read(Header, SizeOf(TTGAHeader));
  if Header.ColorMapType <> 0 then
    raise dep_00542B48.dep_00410DD4('ColorMapped TGA unsupported');
  case Header.PixelSize of
    24: dep_004386F4(pf24bit);
    32: dep_004386F4(pf32bit);
  else
    raise dep_00542B48.dep_00410DD4('Unsupported TGA ImageType');
  end;
  SetWidth(Header.ImageWidth);
  SetHeight(Header.ImageHeight);
  RowSize := (GetWidth * Header.PixelSize) div 8;
  VerticalFlip := (Header.ImageDescriptor and $20) = 0;
  if Header.IDLength > 0 then
    Stream.Seek(Header.IDLength, 1);
  try
    case Header.ImageType of
      0:
      begin
        SetWidth(0);
        SetHeight(0);
        Exit;
      end;
      2:
      begin
        if VerticalFlip then
        begin
          for Y := 0 to GetHeight - 1 do
            Stream.Read(dep_00542D7C(GetHeight - Y - 1)^, RowSize);
        end
        else
        begin
          for Y := 0 to GetHeight - 1 do
            Stream.Read(dep_00542D7C(Y)^, RowSize);
        end;
      end;
      10:
      begin
        BufSize := GetHeight * RowSize;
        GetMem(UnpackBuf, BufSize);
        try
          if Header.PixelSize = 24 then
            dep_00542BA4(Stream, UnpackBuf, BufSize)
          else
            dep_00542C3C(Stream, UnpackBuf, BufSize);
          if VerticalFlip then
          begin
            for Y := 0 to GetHeight - 1 do
              Move(UnpackBuf[Y * RowSize], dep_00542D7C(GetHeight - Y - 1)^, RowSize);
          end
          else
          begin
            for Y := 0 to GetHeight - 1 do
              Move(UnpackBuf[Y * RowSize], dep_00542D7C(Y)^, RowSize);
          end;
        finally
          FreeMem(UnpackBuf);
        end;
      end;
    else
      raise dep_00542B48.dep_00410DD4('Unsupported TGA ImageType ' + dep_0040C758(Header.ImageType));
    end;
  finally
  end;
end;
end.
