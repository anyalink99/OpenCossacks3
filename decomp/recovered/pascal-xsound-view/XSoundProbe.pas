unit XSoundProbe;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
 TSourceView=class(TObject)
  Gap:array[0..71] of Byte;
  Radius,MaxRadius:Single;
 end;
 TEmitterView=class(TObject)
  Gap:array[0..19] of Byte;
  Source:TSourceView;
 end;
 TVolumeView=class(TObject)
  function GetEmitter:TEmitterView;
  function GetSource:TSourceView;
  function GetRadius:Single;
  function GetMaxRadius:Single;
 end;
implementation
function TVolumeView.GetEmitter:TEmitterView;
begin Result:=nil; end;
function TVolumeView.GetSource:TSourceView;
begin Result:=GetEmitter.Source; end;
function TVolumeView.GetRadius:Single;
begin Result:=GetSource.Radius; end;
function TVolumeView.GetMaxRadius:Single;
begin Result:=GetSource.MaxRadius; end;
end.
