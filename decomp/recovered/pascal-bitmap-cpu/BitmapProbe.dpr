library BitmapProbe;
uses C3BitmapCpu,C3WinColors;
var B:TBitmapCpu;C:TClass;
begin C:=TBitmapCpu;B:=TBitmapCpu.Create;B.SetWidth(0);B.SetHeight(0);B.GetScanLine(0);B.IsEmpty;B.SetAlphaFromIntensity;B.SqrtAlpha;B.BrightnessCorrection(1);B.GammaCorrection(1);GammaCorrectRGBAArray(nil,0,1);BrightenRGBAArray(nil,0,1);InitWinColors;B.Free;end.
