unit TextureControl90;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses Classes,SysUtils;
type
 TRenderContext=record Reserved:array[0..103]of Byte;end;
 TContextView=class(TObject)
  function IsCurrent:Boolean;procedure Activate;procedure Deactivate;
 end;
 THandleView=class(TObject)
  Context:TContextView;Handle:Cardinal;Reserved00C:Integer;
  OnAllocate,OnDestroy:TNotifyEvent;
  procedure Allocate;procedure NotifyUpdated;
 end;
 TShaderView=class(TObject)
  Reserved004:array[0..43]of Byte;Enabled:Boolean;Reserved031:array[0..6]of Byte;
  Handle:THandleView;Reserved03C:array[0..7]of Byte;Applied,Dirty:Boolean;Reserved046:array[0..1]of Byte;
  procedure V00;virtual;abstract;
  procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;
  procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;
  procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;
  procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;
  procedure V24;virtual;abstract;
  procedure V28;virtual;abstract;
  procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;
  procedure V34;virtual;abstract;
  procedure DoAllocate;virtual;abstract;
  procedure DoApply(var A:TRenderContext;B:TObject);virtual;abstract;
  function DoUnapply(var A:TRenderContext):Boolean;virtual;abstract;
  procedure DoInitialize;virtual;abstract;
  procedure OnHandleAllocate(Sender:TObject);procedure OnHandleDestroy(Sender:TObject);
  procedure Allocate;procedure Initialize;procedure Apply(var A:TRenderContext;B:TObject);
  function Unapply(var A:TRenderContext):Boolean;procedure SetEnabled(Value:Boolean);
 end;
 TTextureView=class(TObject)
  Reserved004:array[0..219]of Byte;
  procedure NotifyChange;function MipmapEnabled:Boolean;
 end;
 TMipmapView=class(TObject)
  Owner:TTextureView;BaseLevel,MaxLevel:Integer;MinLOD,MaxLOD:Single;
  procedure SetBaseLevel(Value:Integer);procedure SetMaxLevel(Value:Integer);
  procedure SetMinLOD(Value:Single);procedure SetMaxLOD(Value:Single);
  class function DefaultBaseLevel:Integer;class function DefaultMaxLevel:Integer;
  class function DefaultMinLOD:Single;class function DefaultMaxLOD:Single;
  procedure Reset;procedure Apply(Target:Cardinal);procedure Assign(Source:TMipmapView);
 end;
procedure TextureParameteri(Target,ParamName:Cardinal;Value:Integer);stdcall;
procedure TextureParameterf(Target,ParamName:Cardinal;Value:Single);stdcall;
implementation
function TContextView.IsCurrent:Boolean;begin raise Exception.Create('Native context boundary');end;
procedure TContextView.Activate;begin raise Exception.Create('Native context boundary');end;
procedure TContextView.Deactivate;begin raise Exception.Create('Native context boundary');end;
procedure THandleView.Allocate;begin raise Exception.Create('Native handle boundary');end;
procedure THandleView.NotifyUpdated;begin raise Exception.Create('Native handle boundary');end;
procedure TShaderView.OnHandleAllocate(Sender:TObject);begin raise Exception.Create('Native callback boundary');end;
procedure TShaderView.OnHandleDestroy(Sender:TObject);begin raise Exception.Create('Native callback boundary');end;
procedure TTextureView.NotifyChange;begin raise Exception.Create('Native texture observer boundary');end;
function TTextureView.MipmapEnabled:Boolean;begin raise Exception.Create('Native texture capability boundary');end;
procedure TextureParameteri(Target,ParamName:Cardinal;Value:Integer);stdcall;begin raise Exception.Create('Native GL boundary');end;
procedure TextureParameterf(Target,ParamName:Cardinal;Value:Single);stdcall;begin raise Exception.Create('Native GL boundary');end;
class function TMipmapView.DefaultBaseLevel:Integer;begin raise Exception.Create('Existing native default');end;
class function TMipmapView.DefaultMaxLevel:Integer;begin raise Exception.Create('Existing native default');end;
class function TMipmapView.DefaultMinLOD:Single;begin Result:=-1000;end;
class function TMipmapView.DefaultMaxLOD:Single;begin Result:=1000;end;
procedure TShaderView.Allocate;
begin
 if Handle.Handle=0 then begin
  Handle.OnAllocate:=OnHandleAllocate;Handle.OnDestroy:=OnHandleDestroy;
  Handle.Allocate;DoAllocate;Dirty:=True;
 end;
end;
procedure TShaderView.Initialize;
var WasInactive:Boolean;
begin
 if(Handle.Handle<>0)and Dirty then begin
  WasInactive:=not Handle.Context.IsCurrent;
  if WasInactive then Handle.Context.Activate;
  try Dirty:=False;DoInitialize;
  finally if WasInactive then Handle.Context.Deactivate;end;
  Handle.NotifyUpdated;
 end;
end;
procedure TShaderView.Apply(var A:TRenderContext;B:TObject);
begin
 if Enabled then begin if Handle.Handle=0 then Allocate;DoApply(A,B);end;
 Applied:=True;
end;
function TShaderView.Unapply(var A:TRenderContext):Boolean;
begin
 if Enabled then begin Result:=DoUnapply(A);if not Result then Applied:=False;end
 else begin Applied:=False;Result:=False;end;
end;
procedure TShaderView.SetEnabled(Value:Boolean);begin if Value<>Enabled then Enabled:=Value;end;
procedure TMipmapView.SetBaseLevel(Value:Integer);begin if Value<>BaseLevel then begin BaseLevel:=Value;Owner.NotifyChange;end;end;
procedure TMipmapView.SetMaxLevel(Value:Integer);begin if Value<>MaxLevel then begin MaxLevel:=Value;Owner.NotifyChange;end;end;
procedure TMipmapView.SetMinLOD(Value:Single);begin if MinLOD<>Value then begin MinLOD:=Value;Owner.NotifyChange;end;end;
procedure TMipmapView.SetMaxLOD(Value:Single);begin if MaxLOD<>Value then begin MaxLOD:=Value;Owner.NotifyChange;end;end;
procedure TMipmapView.Reset;
begin BaseLevel:=DefaultBaseLevel;MaxLevel:=DefaultMaxLevel;MinLOD:=DefaultMinLOD;MaxLOD:=DefaultMaxLOD;end;
procedure TMipmapView.Apply(Target:Cardinal);
begin
 if Owner.MipmapEnabled then begin
  TextureParameteri(Target,$813C,BaseLevel);TextureParameteri(Target,$813D,MaxLevel);
  TextureParameterf(Target,$813A,MinLOD);TextureParameterf(Target,$813B,MaxLOD);
 end;
end;
procedure TMipmapView.Assign(Source:TMipmapView);
begin if Source<>nil then begin
 BaseLevel:=Source.BaseLevel;MaxLevel:=Source.MaxLevel;MinLOD:=Source.MinLOD;MaxLOD:=Source.MaxLOD;Owner.NotifyChange;
end;end;
end.
