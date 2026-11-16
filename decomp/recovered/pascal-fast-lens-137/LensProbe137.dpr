library LensProbe137;
uses GLLensFlare;
function KeepGradient: TClass; begin Result := TGLFlareGradient; end;
function KeepFlare: TClass; begin Result := TGLLensFlare; end;
exports KeepGradient, KeepFlare;
begin end.
