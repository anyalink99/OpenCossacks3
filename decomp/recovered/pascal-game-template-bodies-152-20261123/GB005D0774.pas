unit GB005D0774;
interface
type
TV2 = record X, Y: Single; end;
TV3 = record X, Y, Z: Single; end;
TV4 = record X, Y, Z, W: Single; end;
TSh = class
  procedure dep_004C0F5C;
  procedure dep_004C0FB8(const N: AnsiString; V: Integer);
  procedure dep_004C0F90(const N: AnsiString; V: Single);
  procedure dep_004C102C(const N: AnsiString; const V: TV4);
  procedure dep_004C1004(const N: AnsiString; const V: TV3);
  procedure dep_004C0FDC(const N: AnsiString; const V: TV2);
end;
TCam = class
  function dep_004CE9D0: Single;
  function dep_004CE9B4: Single;
end;
TOw = class
  Pad0: array[0..$4C-5] of Byte;
  F4C: TCam;
end;
TPar = record
  F0: TOw;
  Pad0: array[0..$3C-5] of Byte;
  F3C: Integer;
  F40: Integer;
  Pad1: array[0..$8C-$44-1] of Byte;
  F8C: Single;
end;
PPar = ^TPar;
TPostFX = class
  Pad0: array[0..$1DC-5] of Byte;
  F1DC: Single;
  F1E0: Single;
  F1E4: TV4;
  F1F4, F1F8, F1FC, F200, F204, F208, F20C, F210, F214, F218, F21C, F220, F224, F228, F22C, F230: Single;
  F234, F238, F23C, F240, F244, F248: Single;
  F24C: TV3;
  F258: Byte;
  F259: set of 0..7;
  function dep_005D0634: Boolean;
  function dep_005D031C: TSh;
  function dep_005D06FC: Boolean;
  function dep_005D0738: Boolean;
  procedure sub_005D0774(P1: PPar);
end;
function dep_004A211C(X, Y: Single): TV2;
implementation
procedure TSh.dep_004C0F5C; begin end;
procedure TSh.dep_004C0FB8(const N: AnsiString; V: Integer); begin end;
procedure TSh.dep_004C0F90(const N: AnsiString; V: Single); begin end;
procedure TSh.dep_004C102C(const N: AnsiString; const V: TV4); begin end;
procedure TSh.dep_004C1004(const N: AnsiString; const V: TV3); begin end;
procedure TSh.dep_004C0FDC(const N: AnsiString; const V: TV2); begin end;
function TCam.dep_004CE9D0: Single; begin Result := 0; end;
function TCam.dep_004CE9B4: Single; begin Result := 0; end;
function TPostFX.dep_005D0634: Boolean; begin Result := False; end;
function TPostFX.dep_005D031C: TSh; begin Result := nil; end;
function TPostFX.dep_005D06FC: Boolean; begin Result := False; end;
function TPostFX.dep_005D0738: Boolean; begin Result := False; end;
function dep_004A211C(X, Y: Single): TV2; begin end;
procedure TPostFX.sub_005D0774(P1: PPar);
var
  Sh: TSh;
begin
  if not dep_005D0634 then
    Exit;
  Sh := dep_005D031C;
  Sh.dep_004C0F5C;
  Sh.dep_004C0FB8('texUnit0', 0);
  Sh.dep_004C0FB8('texUnit1', 1);
  Sh.dep_004C0FB8('texUnit2', 2);
  Sh.dep_004C0F90('blurOpacity', F1DC);
  Sh.dep_004C0F90('hdrIntencity', F1E0);
  Sh.dep_004C102C('mulColor', F1E4);
  Sh.dep_004C0F90('brightMax', F1F4);
  if 0 in F259 then
  begin
    Sh.dep_004C0F90('bright', F204);
    Sh.dep_004C0F90('saturate', F208);
    Sh.dep_004C0F90('contrast', F20C);
    Sh.dep_004C0F90('avgLumR', F210);
    Sh.dep_004C0F90('avgLumG', F214);
    Sh.dep_004C0F90('avgLumB', F218);
    Sh.dep_004C0F90('afterBlur', F21C);
    Sh.dep_004C0F90('vignetteInner', F220);
    Sh.dep_004C0F90('vignetteOuter', F224);
    Sh.dep_004C0F90('vignetteAdjust', F228);
  end;
  if F258 = 1 then
  begin
    Sh.dep_004C0FB8('texUnit3', 3);
    Sh.dep_004C0F90('focalLength', F1F8);
    Sh.dep_004C0F90('focalDNear', F1FC);
    Sh.dep_004C0F90('focalDFar', F200);
    if dep_005D06FC then
    begin
      if (P1.F0 <> nil) and (P1.F0.F4C <> nil) then
        Sh.dep_004C0FDC('ssaoNearFar', dep_004A211C(P1.F0.F4C.dep_004CE9D0, P1.F0.F4C.dep_004CE9B4 * F234))
      else
        Sh.dep_004C0FDC('ssaoNearFar', dep_004A211C(0, P1.F8C * F234));
      Sh.dep_004C0F90('ssaoCap', F23C);
      Sh.dep_004C0F90('ssaoMultiplier', F240);
      Sh.dep_004C0F90('ssaoRange', F244);
      Sh.dep_004C0F90('ssaoDepthTolerance', F238);
      Sh.dep_004C1004('ssaoColor', F24C);
      Sh.dep_004C0F90('hdrIntencity', F1E0 * F248);
    end;
    if dep_005D0738 or dep_005D06FC then
      Sh.dep_004C0FDC('viewPort', dep_004A211C(P1.F3C, P1.F40));
  end;
  if 1 in F259 then
  begin
    Sh.dep_004C0FB8('colorCurveSampler', 4);
    Sh.dep_004C0F90('fade', F22C);
  end;
end;

end.
