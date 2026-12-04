unit C3WinColors;
interface
uses Graphics,C3ColorSlots;
type TColorResolver=function(Color:Integer;Alpha:Single):TColorVector;
var ColorResolver:TColorResolver;
function ConvertWinColor(Color:Integer;Alpha:Single=1):TColorVector;
procedure InitWinColors;
implementation
const
clScrollBar=Integer($FF000000);
clBackground=Integer($FF000001);
clActiveCaption=Integer($FF000002);
clInactiveCaption=Integer($FF000003);
clMenu=Integer($FF000004);
clWindow=Integer($FF000005);
clWindowFrame=Integer($FF000006);
clMenuText=Integer($FF000007);
clWindowText=Integer($FF000008);
clCaptionText=Integer($FF000009);
clActiveBorder=Integer($FF00000A);
clInactiveBorder=Integer($FF00000B);
clAppWorkSpace=Integer($FF00000C);
clHighlight=Integer($FF00000D);
clHighlightText=Integer($FF00000E);
clBtnFace=Integer($FF00000F);
clBtnShadow=Integer($FF000010);
clGrayText=Integer($FF000011);
clBtnText=Integer($FF000012);
clInactiveCaptionText=Integer($FF000013);
clBtnHighlight=Integer($FF000014);
cl3DDkShadow=Integer($FF000015);
cl3DLight=Integer($FF000016);
clInfoText=Integer($FF000017);
clInfoBk=Integer($FF000018);
function ConvertWinColor(Color:Integer;Alpha:Single):TColorVector;
begin if Assigned(ColorResolver)then begin Result:=ColorResolver(Color,Alpha);Exit;end;Color:=Graphics.ColorToRGB(Color);Result[0]:=(Color and 255)/255;Result[1]:=((Color shr 8)and 255)/255;Result[2]:=((Color shr 16)and 255)/255;Result[3]:=Alpha;end;
procedure InitWinColors;
begin
   
   clrScrollBar:=ConvertWinColor(clScrollBar);
   clrBackground:=ConvertWinColor(clBackground);
   clrActiveCaption:=ConvertWinColor(clActiveCaption);
   clrInactiveCaption:=ConvertWinColor(clInactiveCaption);
   clrMenu:=ConvertWinColor(clMenu);
   clrWindow:=ConvertWinColor(clWindow);
   clrWindowFrame:=ConvertWinColor(clWindowFrame);
   clrMenuText:=ConvertWinColor(clMenuText);
   clrWindowText:=ConvertWinColor(clWindowText);
   clrCaptionText:=ConvertWinColor(clCaptionText);
   clrActiveBorder:=ConvertWinColor(clActiveBorder);
   clrInactiveBorder:=ConvertWinColor(clInactiveBorder);
   clrAppWorkSpace:=ConvertWinColor(clAppWorkSpace);
   clrHighlight:=ConvertWinColor(clHighlight);
   clrHighlightText:=ConvertWinColor(clHighlightText);
   clrBtnFace:=ConvertWinColor(clBtnFace);
   clrBtnShadow:=ConvertWinColor(clBtnShadow);
   clrGrayText:=ConvertWinColor(clGrayText);
   clrBtnText:=ConvertWinColor(clBtnText);
   clrInactiveCaptionText:=ConvertWinColor(clInactiveCaptionText);
   clrBtnHighlight:=ConvertWinColor(clBtnHighlight);
   clr3DDkShadow:=ConvertWinColor(cl3DDkShadow);
   clr3DLight:=ConvertWinColor(cl3DLight);
   clrInfoText:=ConvertWinColor(clInfoText);
   clrInfoBk:=ConvertWinColor(clInfoBk);
   
end;
end.
