library MetafileWmf;

uses
  Classes, Graphics;

procedure KeepMetafileWriter(Metafile: TMetafile; Stream: TStream);
begin
  Metafile.SaveToStream(Stream);
end;

function KeepMetafileClass: TClass;
begin
  Result := TMetafile;
end;

exports
  KeepMetafileWriter,
  KeepMetafileClass;

begin
end.
