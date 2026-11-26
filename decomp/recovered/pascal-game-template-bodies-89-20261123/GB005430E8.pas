unit GB005430E8;
interface
type
TPF = (pfDevice, pf1bit, pf4bit, pf8bit, pf15bit, pf16bit, pf24bit, pf32bit, pfCustom);
TH = packed record
  IDLength, ColorMapType, ImageType: Byte;
  CMapStart, CMapLength: Word;
  CMapDepth: Byte;
  XOrigin, YOrigin, Width, Height: Word;
  PixelSize, Descriptor: Byte;
end;
TSt = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  function Write(const Buf; Count: Integer): Integer; virtual;
end;
TD00410DD4 = class(TObject)
  constructor dep_00410DD4(const Msg: AnsiString);
end;
TD00410DD4C = class of TD00410DD4;
TX = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  function GetHeight: Integer; virtual;
  procedure V9; virtual; procedure V10; virtual;
  function GetWidth: Integer; virtual;
  function dep_004376EC: TPF;
  function dep_00437770(Row: Integer): Pointer;
  procedure sub_005430E8(Stream: TSt);
end;
var dep_00542B48: TD00410DD4C;
implementation
procedure TSt.V0; begin end; procedure TSt.V1; begin end; procedure TSt.V2; begin end; procedure TSt.V3; begin end;
function TSt.Write(const Buf; Count: Integer): Integer; begin Result := 0; end;
constructor TD00410DD4.dep_00410DD4(const Msg: AnsiString); begin end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end; procedure TX.V3; begin end;
procedure TX.V4; begin end; procedure TX.V5; begin end; procedure TX.V6; begin end; procedure TX.V7; begin end;
function TX.GetHeight: Integer; begin Result := 0; end;
procedure TX.V9; begin end; procedure TX.V10; begin end;
function TX.GetWidth: Integer; begin Result := 0; end;
function TX.dep_004376EC: TPF; begin Result := pfDevice; end;
function TX.dep_00437770(Row: Integer): Pointer; begin Result := nil; end;
procedure TX.sub_005430E8(Stream: TSt);
var LineSize: Integer; H: TH; I: Integer;
begin
  FillChar(H, SizeOf(H), 0);
  H.ImageType := 2;
  H.Width := GetWidth;
  H.Height := GetHeight;
  case dep_004376EC of
    pf24bit: H.PixelSize := 24;
    pf32bit: H.PixelSize := 32;
  else
    raise dep_00542B48.dep_00410DD4('Unsupported TGA format');
  end;
  Stream.Write(H, SizeOf(H));
  LineSize := GetWidth * H.PixelSize div 8;
  for I := 0 to GetHeight - 1 do
    Stream.Write(dep_00437770(GetHeight - I - 1)^, LineSize);
end;
end.