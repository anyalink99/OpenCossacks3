unit GB006D41E0;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TN = class(TObject)
  function dep_00896BAC(const N, D: AnsiString): AnsiString;
  function dep_00896A8C(const N: AnsiString; D: Integer): Integer;
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
  function dep_00896CD4(const N: AnsiString; const D: TV4; K: Integer): TV4;
  function dep_00896B1C(const N: AnsiString; D: Single): Single;
  function dep_0089847C(const N: AnsiString): Boolean;
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Boolean;
  Pad0D: array[0..2] of Byte;
  F10: Boolean;
  F11: Byte;
  Pad12: Word;
  F14: AnsiString;
  F18: Integer;
  F1C, F2C, F3C, F4C: TV4;
  F5C: Single;
  F60: Integer;
  F64: TV4;
  F74, F75: Byte;
  F76, F77, F78, F79, F7A, F7B, F7C, F7D, F7E, F7F, F80, F81, F82, F83: Boolean;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure vSetName(const S: AnsiString); virtual; abstract;
  procedure dep_006D2BE8(const S: AnsiString);
  procedure dep_004CC92C(B: Boolean);
  function sub_006D41E0(P: TN): Boolean;
end;
var
  dep_008FC114: ^TV4;
  dep_008FC658: ^TV4;
  dep_008FC26C: ^TV4;
function dep_00895358(const T: TV4; K: Integer; const S: AnsiString; D: Integer): Byte;
implementation
function TN.dep_00896BAC(const N, D: AnsiString): AnsiString; begin end;
function TN.dep_00896A8C(const N: AnsiString; D: Integer): Integer; begin Result := 0; end;
function TN.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TN.dep_00896CD4(const N: AnsiString; const D: TV4; K: Integer): TV4; begin end;
function TN.dep_00896B1C(const N: AnsiString; D: Single): Single; begin Result := 0; end;
function TN.dep_0089847C(const N: AnsiString): Boolean; begin Result := False; end;
procedure TX.dep_006D2BE8(const S: AnsiString); begin end;
procedure TX.dep_004CC92C(B: Boolean); begin end;
function dep_00895358(const T: TV4; K: Integer; const S: AnsiString; D: Integer): Byte; begin Result := 0; end;
function TX.sub_006D41E0(P: TN): Boolean;
begin
  if P <> nil then
  begin
    vSetName(P.dep_00896BAC('Name', F8));
    F10 := P.dep_008967B4('Multitexture', F10);
    F11 := dep_00895358(dep_008FC114^, 5, P.dep_00896BAC('MapTexCoordMode', ''), F11);
    dep_006D2BE8(P.dep_00896BAC('LibMaterialName', F14));
    F1C := P.dep_00896CD4('Ambient', F1C, 4);
    F2C := P.dep_00896CD4('Diffuse', F2C, 4);
    F3C := P.dep_00896CD4('Emission', F3C, 4);
    F4C := P.dep_00896CD4('Specular', F4C, 4);
    F5C := P.dep_00896B1C('AlphaChannel', F5C);
    F60 := P.dep_00896A8C('Shininess', F60);
    F64 := P.dep_00896CD4('Color', F64, 4);
    F74 := dep_00895358(dep_008FC658^, 5, P.dep_00896BAC('BlendingMode', ''), F74);
    F75 := dep_00895358(dep_008FC26C^, 2, P.dep_00896BAC('FaceCulling', ''), F75);
    F76 := P.dep_008967B4('UseAmbient', F76);
    F77 := P.dep_008967B4('UseDiffuse', F77);
    F78 := P.dep_008967B4('UseEmission', F78);
    F79 := P.dep_008967B4('UseSpecular', F79);
    F7A := P.dep_008967B4('UseAlphaChannel', F7A);
    F7B := P.dep_008967B4('UseShininess', F7B);
    F7C := P.dep_008967B4('UseBlendMode', F7C);
    F7D := P.dep_008967B4('UseColor', F7D);
    F7E := P.dep_008967B4('UseJustColorIfNoLight', F7E);
    F7F := P.dep_008967B4('UseFrontFace', F7F);
    F80 := P.dep_008967B4('UseBackFace', F80);
    F81 := P.dep_008967B4('UseIgnoreFog', F81);
    F82 := P.dep_008967B4('UseNoLighting', F82);
    F83 := P.dep_008967B4('UseCullFace', F83);
    if P.dep_0089847C('RenderDeferred') then
      dep_004CC92C(P.dep_008967B4('RenderDeferred', FC))
    else
      dep_004CC92C(P.dep_008967B4('Deferred', FC));
    Result := True;
  end
  else
    Result := False;
end;
end.
