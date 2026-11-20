unit XSoundMore;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
 TSourceView=class(TObject)
  Gap4:array[0..19] of Byte;
  Priority:Integer;
  Volume,MinDistance,MaxDistance,InsideConeAngle,OutsideConeAngle,ConeOutsideVolume:Single;
  Gap34:array[0..15] of Byte;
  NbLoops,Frequency:Integer;
 end;
 TVolumeView=class(TObject)
  function GetSource:TSourceView;
  function GetPriority:Integer;
  function GetVolume:Single;
  function GetMinDistance:Single;
  function GetMaxDistance:Single;
  function GetInsideConeAngle:Single;
  function GetOutsideConeAngle:Single;
  function GetConeOutsideVolume:Single;
  function GetNbLoops:Integer;
  function GetFrequency:Integer;
 end;
implementation
function TVolumeView.GetSource:TSourceView;
begin Result:=nil; end;
function TVolumeView.GetPriority:Integer;
begin Result:=GetSource.Priority; end;
function TVolumeView.GetVolume:Single;
begin Result:=GetSource.Volume; end;
function TVolumeView.GetMinDistance:Single;
begin Result:=GetSource.MinDistance; end;
function TVolumeView.GetMaxDistance:Single;
begin Result:=GetSource.MaxDistance; end;
function TVolumeView.GetInsideConeAngle:Single;
begin Result:=GetSource.InsideConeAngle; end;
function TVolumeView.GetOutsideConeAngle:Single;
begin Result:=GetSource.OutsideConeAngle; end;
function TVolumeView.GetConeOutsideVolume:Single;
begin Result:=GetSource.OutsideConeAngle; end;
function TVolumeView.GetNbLoops:Integer;
begin Result:=GetSource.NbLoops; end;
function TVolumeView.GetFrequency:Integer;
begin Result:=GetSource.Frequency; end;
end.
