unit C3GLContextState;
{ Borrowed68-byte context view. Original engine VMT, lifetime and opaque fields
  remain native. The source class can only own its synthetic CPU fixtures. }
{$C-}{$R-}
interface
uses SysUtils;
type
 TContextOption=(coDoubleBuffered,coGDI,coStereo);
 TContextOptions=set of TContextOption;
 EOSWContext=class(Exception);
 TContextState=class(TObject)
 public
  FColorBits,FAlphaBits,FDepthBits,FStencilBits,FAccumBits,FAuxBuffers:Integer;
  FAntiAliasing:Byte;FOptions:TContextOptions;
  Reserved1:array[0..13]of Byte;
  FActivationCount:Integer;Reserved2:array[0..3]of Byte;
  FCap0,FCap1,FCap2,FCap3,FAcceleration:Byte;
  Reserved3:array[0..10]of Byte;
  function GetActive:Boolean;
  procedure SetCapability0(const Value:Byte);
  procedure SetCapability1(const Value:Byte);
  procedure SetCapability2(const Value:Byte);
  procedure SetCapability3(const Value:Byte);
  procedure SetAcceleration(const Value:Byte);
  procedure SetColorBits(const Value:Integer);
  procedure SetAlphaBits(const Value:Integer);
  procedure SetDepthBits(const Value:Integer);
  procedure SetStencilBits(const Value:Integer);
  procedure SetAccumBits(const Value:Integer);
  procedure SetAuxBuffers(const Value:Integer);
  procedure SetOptions(const Value:TContextOptions);
  procedure SetAntiAliasing(const Value:Byte);
 end;
resourcestring sCannotAlterActive='Cannot alter an active context';
implementation
function TContextState.GetActive:Boolean;
begin Result:=FActivationCount>0;end;
procedure TContextState.SetCapability0(const Value:Byte);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FCap0:=Value;end;
procedure TContextState.SetCapability1(const Value:Byte);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FCap1:=Value;end;
procedure TContextState.SetCapability2(const Value:Byte);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FCap2:=Value;end;
procedure TContextState.SetCapability3(const Value:Byte);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FCap3:=Value;end;
procedure TContextState.SetAcceleration(const Value:Byte);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FAcceleration:=Value;end;
procedure TContextState.SetColorBits(const Value:Integer);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FColorBits:=Value;end;
procedure TContextState.SetAlphaBits(const Value:Integer);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FAlphaBits:=Value;end;
procedure TContextState.SetDepthBits(const Value:Integer);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FDepthBits:=Value;end;
procedure TContextState.SetStencilBits(const Value:Integer);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FStencilBits:=Value;end;
procedure TContextState.SetAccumBits(const Value:Integer);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FAccumBits:=Value;end;
procedure TContextState.SetAuxBuffers(const Value:Integer);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FAuxBuffers:=Value;end;
procedure TContextState.SetOptions(const Value:TContextOptions);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FOptions:=Value;end;
procedure TContextState.SetAntiAliasing(const Value:Byte);
begin if GetActive then raise EOSWContext.Create(sCannotAlterActive)else FAntiAliasing:=Value;end;
end.
