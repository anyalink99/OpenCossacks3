unit GB0060FAA0_P12;
//VA 0060FAA0
//SYM CopyFileStream
//BIND Classes.TFileStream.Create=0042817C
//BIND Classes.TStream.CopyFrom=00427F00
//NOTE hand-written Pascal (from P5's draft): script binding CopyFileStream (stdcall) copying one file stream into a new one; the TFileStream class reference is its VMT-76 slot variable as in accepted round 189

interface

uses Classes;

type
  TFileStreamClass = class of TFileStream;

var
  dep_00422C0C: TFileStreamClass;

procedure CopyFileStream(const srcfilename, dstfilename: string); stdcall;

implementation

uses SysUtils;

function dep_004A17E8(const FileName: string): string;
begin
  Result := '';
end;

procedure CopyFileStream(const srcfilename, dstfilename: string); stdcall;
var
  Src, Dst: TFileStream;
begin
  Src := dep_00422C0C.Create(dep_004A17E8(srcfilename), fmOpenRead);
  Dst := dep_00422C0C.Create(dep_004A17E8(dstfilename), fmCreate);
  Dst.CopyFrom(Src, Src.Size);
  Src.Free;
  Dst.Free;
end;

end.
