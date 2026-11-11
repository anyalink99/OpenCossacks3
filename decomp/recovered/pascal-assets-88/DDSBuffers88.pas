unit DDSBuffers88;
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes,SysUtils;
type
 TDdsPixelFormat=packed record
  Size,Flags,FourCC,RGBBitCount,RedMask,GreenMask,BlueMask,AlphaMask:Cardinal;
 end;
 TDdsSurface=packed record
  Size,Flags,Height,Width,PitchOrLinearSize,Depth,MipMapCount:Cardinal;
  Reserved:array[0..10]of Cardinal;
  PixelFormat:TDdsPixelFormat;
  Caps,Caps2,Caps3,Caps4,Reserved2:Cardinal;
 end;
 TDdsFileHeader=packed record
  Magic:array[0..3]of AnsiChar;Surface:TDdsSurface;
 end;
 { Borrowed native object. Buffer ownership remains with the native DDS policy.
   Do not allocate/copy/free this view as an owning Delphi object. }
 TDdsImageView=class(TObject)
 public
  Owner:Pointer;
  Compression:Integer;
  Header:TDdsFileHeader;
  Components,Height,Width,MipMapCount:Integer;
  LocalData:Pointer;
  procedure ReleaseLocalData;
  function Data:Pointer;
  function AllocateData(Size:Integer):Pointer;
  procedure LoadFromStream(Stream:TStream;IgnoreQualityReduction:Boolean);
  procedure LoadFromFile(const Name:AnsiString;IgnoreQualityReduction:Boolean);
 end;
var SharedData:Pointer;SharedCapacity:Integer;UseSharedBuffer:Boolean;
function IsDDSFile(const Name:AnsiString):Boolean;
function SharedBufferEnabled:Boolean;
procedure SetSharedBufferEnabled(Value:Boolean);
procedure ReleaseSharedData;
function SharedBuffer:Pointer;
function ResizeSharedData(Size:Integer):Pointer;
implementation
function ExtractExtension(const Name:AnsiString):AnsiString;begin raise Exception.Create('Retained native filename boundary');end;
function OpenNativeStream(const Name:AnsiString;Mode:Word;Special:Boolean):TStream;begin raise Exception.Create('Retained native stream factory boundary');end;
function TDdsImageView.AllocateData(Size:Integer):Pointer;begin raise Exception.Create('Retained native DDS buffer policy boundary');end;
function SharedBufferEnabled:Boolean;begin Result:=UseSharedBuffer;end;
procedure SetSharedBufferEnabled(Value:Boolean);begin UseSharedBuffer:=Value;end;
procedure ReleaseSharedData;
begin
 if SharedData<>nil then begin FreeMem(SharedData);SharedData:=nil;SharedCapacity:=0;end;
end;
function SharedBuffer:Pointer;begin Result:=SharedData;end;
function ResizeSharedData(Size:Integer):Pointer;
begin
 if(SharedData=nil)and(Size>0)then begin GetMem(SharedData,Size);SharedCapacity:=Size;end
 else if Size>SharedCapacity then begin ReallocMem(SharedData,Size);SharedCapacity:=Size;end
 else if Size=0 then ReleaseSharedData;
 Result:=SharedData;
end;
procedure TDdsImageView.ReleaseLocalData;
begin if LocalData<>nil then begin FreeMem(LocalData);LocalData:=nil;end;end;
function TDdsImageView.Data:Pointer;
begin if UseSharedBuffer then Result:=SharedBuffer else Result:=LocalData;end;
function IsDDSFile(const Name:AnsiString):Boolean;
begin if SameText(ExtractExtension(Name),'DDS')then Result:=True else Result:=False;end;
procedure TDdsImageView.LoadFromFile(const Name:AnsiString;IgnoreQualityReduction:Boolean);
var Stream:TStream;
begin Stream:=OpenNativeStream(Name,0,False);try LoadFromStream(Stream,IgnoreQualityReduction);finally Stream.Free;end;end;
procedure TDdsImageView.LoadFromStream(Stream:TStream;IgnoreQualityReduction:Boolean);
begin raise Exception.Create('Retained native compressed DDS reader boundary');end;

end.
