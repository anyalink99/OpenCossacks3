unit GB00558104;
interface
type
  TFileCap = (fcRead, fcWrite, fcSeek, fcSize);
  TFileCaps = set of TFileCap;
  TX = class(TObject)
    function GetCaps: TFileCaps; virtual;
  end;
implementation
function TX.GetCaps: TFileCaps;
begin
  Result := [fcRead];
end;
end.
