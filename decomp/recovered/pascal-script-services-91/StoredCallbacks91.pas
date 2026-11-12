unit StoredCallbacks91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type
 {Storage-only compatible method pair. Its callback signature is intentionally
  not exposed: inspect/assign through TMethod, never invoke this type.}
 TStoredCallback91=procedure of object;
TCSTTimerOnTimerSet91=class(TObject)
Gap4:array[0..51]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWHeightFieldOnGetHeightSet91=class(TObject)
Gap4:array[0..163]of Byte;
Stored:TStoredCallback91;
procedure Slot0;virtual;abstract;
procedure Slot4;virtual;abstract;
procedure Slot8;virtual;abstract;
procedure SlotC;virtual;abstract;
procedure Slot10;virtual;abstract;
procedure Slot14;virtual;abstract;
procedure Slot18;virtual;abstract;
procedure Slot1C;virtual;abstract;
procedure Slot20;virtual;abstract;
procedure Slot24;virtual;abstract;
procedure Slot28;virtual;abstract;
procedure Slot2C;virtual;abstract;
procedure Slot30;virtual;abstract;
procedure Slot34;virtual;abstract;
procedure Slot38;virtual;abstract;
procedure Slot3C;virtual;abstract;
procedure Slot40;virtual;abstract;
procedure Slot44;virtual;abstract;
procedure Slot48;virtual;abstract;
procedure Slot4C;virtual;abstract;
procedure Slot50;virtual;abstract;
procedure Slot54;virtual;abstract;
procedure Slot58;virtual;abstract;
procedure Slot5C;virtual;abstract;
procedure Slot60;virtual;abstract;
procedure Slot64;virtual;abstract;
procedure Slot68;virtual;abstract;
procedure Slot6C;virtual;abstract;
procedure Slot70;virtual;abstract;
procedure Slot74;virtual;abstract;
procedure Slot78;virtual;abstract;
procedure Slot7C;virtual;abstract;
procedure Slot80;virtual;abstract;
procedure Slot84;virtual;abstract;
procedure Slot88;virtual;abstract;
procedure Slot8C;virtual;abstract;
procedure Slot90;virtual;abstract;
procedure Slot94;virtual;abstract;
procedure Slot98;virtual;abstract;
procedure Slot9C;virtual;abstract;
procedure Notify;virtual;abstract;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWSceneViewerBeforeRenderGet91Target=class(TObject)
Gap4:array[0..363]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWSceneViewerBeforeRenderGet91=class(TObject)
Gap4:array[0..515]of Byte;
Target:TCSTOSWSceneViewerBeforeRenderGet91Target;
function GetValue:TStoredCallback91;
end;
TCSTOSWSceneViewerBeforeRenderSet91Target=class(TObject)
Gap4:array[0..363]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWSceneViewerBeforeRenderSet91=class(TObject)
Gap4:array[0..515]of Byte;
Target:TCSTOSWSceneViewerBeforeRenderSet91Target;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWSceneViewerPostRenderGet91Target=class(TObject)
Gap4:array[0..379]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWSceneViewerPostRenderGet91=class(TObject)
Gap4:array[0..515]of Byte;
Target:TCSTOSWSceneViewerPostRenderGet91Target;
function GetValue:TStoredCallback91;
end;
TCSTOSWSceneViewerPostRenderSet91Target=class(TObject)
Gap4:array[0..379]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWSceneViewerPostRenderSet91=class(TObject)
Gap4:array[0..515]of Byte;
Target:TCSTOSWSceneViewerPostRenderSet91Target;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWSceneViewerAfterRenderGet91Target=class(TObject)
Gap4:array[0..387]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWSceneViewerAfterRenderGet91=class(TObject)
Gap4:array[0..515]of Byte;
Target:TCSTOSWSceneViewerAfterRenderGet91Target;
function GetValue:TStoredCallback91;
end;
TCSTOSWSceneViewerAfterRenderSet91Target=class(TObject)
Gap4:array[0..387]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWSceneViewerAfterRenderSet91=class(TObject)
Gap4:array[0..515]of Byte;
Target:TCSTOSWSceneViewerAfterRenderSet91Target;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWFullScreenViewerOnCloseSet91Target=class(TObject)
Gap4:array[0..651]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWFullScreenViewerOnCloseSet91=class(TObject)
Gap4:array[0..87]of Byte;
Target:TCSTOSWFullScreenViewerOnCloseSet91Target;
Gap60:array[0..103]of Byte;
Stored:TStoredCallback91;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWFullScreenViewerOnKeyUpSet91Target=class(TObject)
Gap4:array[0..483]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWFullScreenViewerOnKeyUpSet91=class(TObject)
Gap4:array[0..87]of Byte;
Target:TCSTOSWFullScreenViewerOnKeyUpSet91Target;
Gap60:array[0..87]of Byte;
Stored:TStoredCallback91;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWFullScreenViewerOnKeyDownSet91Target=class(TObject)
Gap4:array[0..467]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWFullScreenViewerOnKeyDownSet91=class(TObject)
Gap4:array[0..87]of Byte;
Target:TCSTOSWFullScreenViewerOnKeyDownSet91Target;
Gap60:array[0..79]of Byte;
Stored:TStoredCallback91;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWFullScreenViewerOnKeyPressSet91Target=class(TObject)
Gap4:array[0..475]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWFullScreenViewerOnKeyPressSet91=class(TObject)
Gap4:array[0..87]of Byte;
Target:TCSTOSWFullScreenViewerOnKeyPressSet91Target;
Gap60:array[0..95]of Byte;
Stored:TStoredCallback91;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWFullScreenViewerOnCloseQuerySet91Target=class(TObject)
Gap4:array[0..659]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWFullScreenViewerOnCloseQuerySet91=class(TObject)
Gap4:array[0..87]of Byte;
Target:TCSTOSWFullScreenViewerOnCloseQuerySet91Target;
Gap60:array[0..111]of Byte;
Stored:TStoredCallback91;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWFullScreenViewerOnClickSet91Target=class(TObject)
Gap4:array[0..283]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWFullScreenViewerOnClickSet91=class(TObject)
Gap4:array[0..87]of Byte;
Target:TCSTOSWFullScreenViewerOnClickSet91Target;
Gap60:array[0..63]of Byte;
Stored:TStoredCallback91;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWFullScreenViewerOnDblClickSet91Target=class(TObject)
Gap4:array[0..291]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWFullScreenViewerOnDblClickSet91=class(TObject)
Gap4:array[0..87]of Byte;
Target:TCSTOSWFullScreenViewerOnDblClickSet91Target;
Gap60:array[0..71]of Byte;
Stored:TStoredCallback91;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWFullScreenViewerOnMouseDownSet91Target=class(TObject)
Gap4:array[0..203]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWFullScreenViewerOnMouseDownSet91=class(TObject)
Gap4:array[0..87]of Byte;
Target:TCSTOSWFullScreenViewerOnMouseDownSet91Target;
Gap60:array[0..15]of Byte;
Stored:TStoredCallback91;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWFullScreenViewerOnMouseUpSet91Target=class(TObject)
Gap4:array[0..219]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWFullScreenViewerOnMouseUpSet91=class(TObject)
Gap4:array[0..87]of Byte;
Target:TCSTOSWFullScreenViewerOnMouseUpSet91Target;
Gap60:array[0..23]of Byte;
Stored:TStoredCallback91;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWFullScreenViewerOnMouseMoveSet91Target=class(TObject)
Gap4:array[0..211]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWFullScreenViewerOnMouseMoveSet91=class(TObject)
Gap4:array[0..87]of Byte;
Target:TCSTOSWFullScreenViewerOnMouseMoveSet91Target;
Gap60:array[0..31]of Byte;
Stored:TStoredCallback91;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTOSWFullScreenViewerOnMouseWheelSet91Target=class(TObject)
Gap4:array[0..307]of Byte;
Stored:TStoredCallback91;
end;
TCSTOSWFullScreenViewerOnMouseWheelSet91=class(TObject)
Gap4:array[0..87]of Byte;
Target:TCSTOSWFullScreenViewerOnMouseWheelSet91Target;
Gap60:array[0..39]of Byte;
Stored:TStoredCallback91;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerBeforeRenderSet91Target0=class(TObject)
procedure Apply(Value:TStoredCallback91);
end;
TCSTXViewerBeforeRenderSet91Target1=class(TObject)
procedure Apply(Value:TStoredCallback91);
end;
TCSTXViewerBeforeRenderSet91=class(TObject)
Gap4:array[0..43]of Byte;
Target1:TCSTXViewerBeforeRenderSet91Target1;
Target0:TCSTXViewerBeforeRenderSet91Target0;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerPostRenderSet91Target0=class(TObject)
procedure Apply(Value:TStoredCallback91);
end;
TCSTXViewerPostRenderSet91Target1=class(TObject)
procedure Apply(Value:TStoredCallback91);
end;
TCSTXViewerPostRenderSet91=class(TObject)
Gap4:array[0..43]of Byte;
Target1:TCSTXViewerPostRenderSet91Target1;
Target0:TCSTXViewerPostRenderSet91Target0;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerAfterRenderSet91Target0=class(TObject)
procedure Apply(Value:TStoredCallback91);
end;
TCSTXViewerAfterRenderSet91Target1=class(TObject)
procedure Apply(Value:TStoredCallback91);
end;
TCSTXViewerAfterRenderSet91=class(TObject)
Gap4:array[0..43]of Byte;
Target1:TCSTXViewerAfterRenderSet91Target1;
Target0:TCSTXViewerAfterRenderSet91Target0;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnCloseGet91=class(TObject)
Gap4:array[0..163]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnCloseSet91=class(TObject)
Gap4:array[0..163]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnKeyUpGet91=class(TObject)
Gap4:array[0..147]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnKeyUpSet91=class(TObject)
Gap4:array[0..147]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnKeyDownGet91=class(TObject)
Gap4:array[0..139]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnKeyDownSet91=class(TObject)
Gap4:array[0..139]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnKeyPressGet91=class(TObject)
Gap4:array[0..155]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnKeyPressSet91=class(TObject)
Gap4:array[0..155]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnCloseQueryGet91=class(TObject)
Gap4:array[0..171]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnCloseQuerySet91=class(TObject)
Gap4:array[0..171]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnClickGet91=class(TObject)
Gap4:array[0..123]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnClickSet91=class(TObject)
Gap4:array[0..123]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnDblClickGet91=class(TObject)
Gap4:array[0..131]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnDblClickSet91=class(TObject)
Gap4:array[0..131]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnMouseDownGet91=class(TObject)
Gap4:array[0..91]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnMouseDownSet91=class(TObject)
Gap4:array[0..91]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnMouseUpGet91=class(TObject)
Gap4:array[0..99]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnMouseUpSet91=class(TObject)
Gap4:array[0..99]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnMouseMoveGet91=class(TObject)
Gap4:array[0..107]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnMouseMoveSet91=class(TObject)
Gap4:array[0..107]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnMouseWheelGet91=class(TObject)
Gap4:array[0..115]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnMouseWheelSet91=class(TObject)
Gap4:array[0..115]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnMouseLeaveGet91=class(TObject)
Gap4:array[0..75]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnMouseLeaveSet91=class(TObject)
Gap4:array[0..75]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXViewerOnMouseEnterGet91=class(TObject)
Gap4:array[0..83]of Byte;
Stored:TStoredCallback91;
function GetValue:TStoredCallback91;
end;
TCSTXViewerOnMouseEnterSet91=class(TObject)
Gap4:array[0..83]of Byte;
Stored:TStoredCallback91;
procedure Notify;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTServerSocketOnGetThreadGet91Target=class(TObject)
Gap4:array[0..115]of Byte;
Stored:TStoredCallback91;
end;
TCSTServerSocketOnGetThreadGet91=class(TObject)
Gap4:array[0..139]of Byte;
Target:TCSTServerSocketOnGetThreadGet91Target;
function GetValue:TStoredCallback91;
end;
TCSTServerSocketOnGetThreadSet91Target=class(TObject)
Gap4:array[0..115]of Byte;
Stored:TStoredCallback91;
end;
TCSTServerSocketOnGetThreadSet91=class(TObject)
Gap4:array[0..139]of Byte;
Target:TCSTServerSocketOnGetThreadSet91Target;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTServerSocketOnGetSocketGet91Target=class(TObject)
Gap4:array[0..107]of Byte;
Stored:TStoredCallback91;
end;
TCSTServerSocketOnGetSocketGet91=class(TObject)
Gap4:array[0..139]of Byte;
Target:TCSTServerSocketOnGetSocketGet91Target;
function GetValue:TStoredCallback91;
end;
TCSTServerSocketOnGetSocketSet91Target=class(TObject)
Gap4:array[0..107]of Byte;
Stored:TStoredCallback91;
end;
TCSTServerSocketOnGetSocketSet91=class(TObject)
Gap4:array[0..139]of Byte;
Target:TCSTServerSocketOnGetSocketSet91Target;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTServerSocketOnThreadStartGet91Target=class(TObject)
Gap4:array[0..123]of Byte;
Stored:TStoredCallback91;
end;
TCSTServerSocketOnThreadStartGet91=class(TObject)
Gap4:array[0..139]of Byte;
Target:TCSTServerSocketOnThreadStartGet91Target;
function GetValue:TStoredCallback91;
end;
TCSTServerSocketOnThreadStartSet91Target=class(TObject)
Gap4:array[0..123]of Byte;
Stored:TStoredCallback91;
end;
TCSTServerSocketOnThreadStartSet91=class(TObject)
Gap4:array[0..139]of Byte;
Target:TCSTServerSocketOnThreadStartSet91Target;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTServerSocketOnThreadEndGet91Target=class(TObject)
Gap4:array[0..131]of Byte;
Stored:TStoredCallback91;
end;
TCSTServerSocketOnThreadEndGet91=class(TObject)
Gap4:array[0..139]of Byte;
Target:TCSTServerSocketOnThreadEndGet91Target;
function GetValue:TStoredCallback91;
end;
TCSTServerSocketOnThreadEndSet91Target=class(TObject)
Gap4:array[0..131]of Byte;
Stored:TStoredCallback91;
end;
TCSTServerSocketOnThreadEndSet91=class(TObject)
Gap4:array[0..139]of Byte;
Target:TCSTServerSocketOnThreadEndSet91Target;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTServerSocketOnClientErrorGet91Target=class(TObject)
Gap4:array[0..171]of Byte;
Stored:TStoredCallback91;
end;
TCSTServerSocketOnClientErrorGet91=class(TObject)
Gap4:array[0..139]of Byte;
Target:TCSTServerSocketOnClientErrorGet91Target;
function GetValue:TStoredCallback91;
end;
TCSTServerSocketOnClientErrorSet91Target=class(TObject)
Gap4:array[0..171]of Byte;
Stored:TStoredCallback91;
end;
TCSTServerSocketOnClientErrorSet91=class(TObject)
Gap4:array[0..139]of Byte;
Target:TCSTServerSocketOnClientErrorSet91Target;
procedure SetValue(Value:TStoredCallback91);
end;
TCSTXPFXItemRayCastFunctionGet91Target=class(TObject)
Gap4:array[0..67]of Byte;
Stored:TStoredCallback91;
end;
TCSTXPFXItemRayCastFunctionGet91=class(TObject)
Target:TCSTXPFXItemRayCastFunctionGet91Target;
function GetValue:TStoredCallback91;
end;
implementation
procedure TCSTTimerOnTimerSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTTimerOnTimerSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
procedure TCSTOSWHeightFieldOnGetHeightSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTOSWSceneViewerBeforeRenderGet91.GetValue:TStoredCallback91;
begin Result:=Target.Stored;end;
procedure TCSTOSWSceneViewerBeforeRenderSet91.SetValue(Value:TStoredCallback91);
begin Target.Stored:=Value;end;
function TCSTOSWSceneViewerPostRenderGet91.GetValue:TStoredCallback91;
begin Result:=Target.Stored;end;
procedure TCSTOSWSceneViewerPostRenderSet91.SetValue(Value:TStoredCallback91);
begin Target.Stored:=Value;end;
function TCSTOSWSceneViewerAfterRenderGet91.GetValue:TStoredCallback91;
begin Result:=Target.Stored;end;
procedure TCSTOSWSceneViewerAfterRenderSet91.SetValue(Value:TStoredCallback91);
begin Target.Stored:=Value;end;
procedure TCSTOSWFullScreenViewerOnCloseSet91.SetValue(Value:TStoredCallback91);
begin if Target<>nil then Target.Stored:=Value;Stored:=Value;end;
procedure TCSTOSWFullScreenViewerOnKeyUpSet91.SetValue(Value:TStoredCallback91);
begin if Target<>nil then Target.Stored:=Value;Stored:=Value;end;
procedure TCSTOSWFullScreenViewerOnKeyDownSet91.SetValue(Value:TStoredCallback91);
begin if Target<>nil then Target.Stored:=Value;Stored:=Value;end;
procedure TCSTOSWFullScreenViewerOnKeyPressSet91.SetValue(Value:TStoredCallback91);
begin if Target<>nil then Target.Stored:=Value;Stored:=Value;end;
procedure TCSTOSWFullScreenViewerOnCloseQuerySet91.SetValue(Value:TStoredCallback91);
begin if Target<>nil then Target.Stored:=Value;Stored:=Value;end;
procedure TCSTOSWFullScreenViewerOnClickSet91.SetValue(Value:TStoredCallback91);
begin if Target<>nil then Target.Stored:=Value;Stored:=Value;end;
procedure TCSTOSWFullScreenViewerOnDblClickSet91.SetValue(Value:TStoredCallback91);
begin if Target<>nil then Target.Stored:=Value;Stored:=Value;end;
procedure TCSTOSWFullScreenViewerOnMouseDownSet91.SetValue(Value:TStoredCallback91);
begin if Target<>nil then Target.Stored:=Value;Stored:=Value;end;
procedure TCSTOSWFullScreenViewerOnMouseUpSet91.SetValue(Value:TStoredCallback91);
begin if Target<>nil then Target.Stored:=Value;Stored:=Value;end;
procedure TCSTOSWFullScreenViewerOnMouseMoveSet91.SetValue(Value:TStoredCallback91);
begin if Target<>nil then Target.Stored:=Value;Stored:=Value;end;
procedure TCSTOSWFullScreenViewerOnMouseWheelSet91.SetValue(Value:TStoredCallback91);
begin if Target<>nil then Target.Stored:=Value;Stored:=Value;end;
procedure TCSTXViewerBeforeRenderSet91Target0.Apply(Value:TStoredCallback91);begin raise Exception.Create('Native callback target setter');end;
procedure TCSTXViewerBeforeRenderSet91Target1.Apply(Value:TStoredCallback91);begin raise Exception.Create('Native callback target setter');end;
procedure TCSTXViewerBeforeRenderSet91.SetValue(Value:TStoredCallback91);
begin Target0.Apply(Value);Target1.Apply(Value);end;
procedure TCSTXViewerPostRenderSet91Target0.Apply(Value:TStoredCallback91);begin raise Exception.Create('Native callback target setter');end;
procedure TCSTXViewerPostRenderSet91Target1.Apply(Value:TStoredCallback91);begin raise Exception.Create('Native callback target setter');end;
procedure TCSTXViewerPostRenderSet91.SetValue(Value:TStoredCallback91);
begin Target0.Apply(Value);Target1.Apply(Value);end;
procedure TCSTXViewerAfterRenderSet91Target0.Apply(Value:TStoredCallback91);begin raise Exception.Create('Native callback target setter');end;
procedure TCSTXViewerAfterRenderSet91Target1.Apply(Value:TStoredCallback91);begin raise Exception.Create('Native callback target setter');end;
procedure TCSTXViewerAfterRenderSet91.SetValue(Value:TStoredCallback91);
begin Target0.Apply(Value);Target1.Apply(Value);end;
function TCSTXViewerOnCloseGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnCloseSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnCloseSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTXViewerOnKeyUpGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnKeyUpSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnKeyUpSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTXViewerOnKeyDownGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnKeyDownSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnKeyDownSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTXViewerOnKeyPressGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnKeyPressSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnKeyPressSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTXViewerOnCloseQueryGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnCloseQuerySet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnCloseQuerySet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTXViewerOnClickGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnClickSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnClickSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTXViewerOnDblClickGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnDblClickSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnDblClickSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTXViewerOnMouseDownGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnMouseDownSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnMouseDownSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTXViewerOnMouseUpGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnMouseUpSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnMouseUpSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTXViewerOnMouseMoveGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnMouseMoveSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnMouseMoveSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTXViewerOnMouseWheelGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnMouseWheelSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnMouseWheelSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTXViewerOnMouseLeaveGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnMouseLeaveSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnMouseLeaveSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTXViewerOnMouseEnterGet91.GetValue:TStoredCallback91;
begin Result:=Stored;end;
procedure TCSTXViewerOnMouseEnterSet91.Notify;begin raise Exception.Create('Native callback-storage notification');end;
procedure TCSTXViewerOnMouseEnterSet91.SetValue(Value:TStoredCallback91);
begin Stored:=Value;Notify;end;
function TCSTServerSocketOnGetThreadGet91.GetValue:TStoredCallback91;
begin Result:=Target.Stored;end;
procedure TCSTServerSocketOnGetThreadSet91.SetValue(Value:TStoredCallback91);
begin Target.Stored:=Value;end;
function TCSTServerSocketOnGetSocketGet91.GetValue:TStoredCallback91;
begin Result:=Target.Stored;end;
procedure TCSTServerSocketOnGetSocketSet91.SetValue(Value:TStoredCallback91);
begin Target.Stored:=Value;end;
function TCSTServerSocketOnThreadStartGet91.GetValue:TStoredCallback91;
begin Result:=Target.Stored;end;
procedure TCSTServerSocketOnThreadStartSet91.SetValue(Value:TStoredCallback91);
begin Target.Stored:=Value;end;
function TCSTServerSocketOnThreadEndGet91.GetValue:TStoredCallback91;
begin Result:=Target.Stored;end;
procedure TCSTServerSocketOnThreadEndSet91.SetValue(Value:TStoredCallback91);
begin Target.Stored:=Value;end;
function TCSTServerSocketOnClientErrorGet91.GetValue:TStoredCallback91;
begin Result:=Target.Stored;end;
procedure TCSTServerSocketOnClientErrorSet91.SetValue(Value:TStoredCallback91);
begin Target.Stored:=Value;end;
function TCSTXPFXItemRayCastFunctionGet91.GetValue:TStoredCallback91;
begin Result:=Target.Stored;end;
end.
