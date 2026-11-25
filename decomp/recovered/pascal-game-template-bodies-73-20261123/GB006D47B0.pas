unit GB006D47B0;
{$G+}
interface
uses GC006D47B0;
type
TVec4 = record X, Y, Z, W: Single; end;
TW = class(TObject)
  procedure dep_008971C4(const Name, V: AnsiString);
  procedure dep_00896E90(const Name: AnsiString; V: Boolean);
  procedure dep_008972DC(const Name: AnsiString; const V: TVec4; N: Integer);
  procedure dep_0089713C(const Name: AnsiString; V: Single);
  procedure dep_008970B0(const Name: AnsiString; V: Integer);
end;
TV = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Boolean;
  Pad0: array[0..$10-$D-1] of Byte;
  F10: Boolean;
  F11: Byte;
  Pad1: array[0..$14-$12-1] of Byte;
  F14: AnsiString;
  F18: Integer;
  F1C, F2C, F3C, F4C: TVec4;
  F5C: Single;
  F60: Integer;
  F64: TVec4;
  F74, F75: Byte;
  F76: Boolean;
  F77: Boolean;
  F78: Boolean;
  F79: Boolean;
  F7A: Boolean;
  F7B: Boolean;
  F7C: Boolean;
  F7D: Boolean;
  F7E: Boolean;
  F7F: Boolean;
  F80: Boolean;
  F81: Boolean;
  F82: Boolean;
  F83: Boolean;
  function sub_006D47B0(W: TW): Boolean;
end;
implementation
procedure TW.dep_008971C4(const Name, V: AnsiString); begin end;
procedure TW.dep_00896E90(const Name: AnsiString; V: Boolean); begin end;
procedure TW.dep_008972DC(const Name: AnsiString; const V: TVec4; N: Integer); begin end;
procedure TW.dep_0089713C(const Name: AnsiString; V: Single); begin end;
procedure TW.dep_008970B0(const Name: AnsiString; V: Integer); begin end;
function TV.sub_006D47B0(W: TW): Boolean;
begin
  if W <> nil then begin
    W.dep_008971C4('ClassName', ClassName);
    W.dep_008971C4('Name', F8);
    W.dep_00896E90('Multitexture', F10);
    W.dep_008971C4('MapTexCoordMode', dep_008F4CE8[F11]);
    W.dep_008971C4('LibMaterialName', F14);
    W.dep_008972DC('Ambient', F1C, 4);
    W.dep_008972DC('Diffuse', F2C, 4);
    W.dep_008972DC('Emission', F3C, 4);
    W.dep_008972DC('Specular', F4C, 4);
    W.dep_0089713C('AlphaChannel', F5C);
    W.dep_008970B0('Shininess', F60);
    W.dep_008972DC('Color', F64, 4);
    W.dep_008971C4('BlendingMode', dep_008F5A78[F74]);
    W.dep_008971C4('FaceCulling', dep_008F5A90[F75]);
    W.dep_00896E90('UseAmbient', F76);
    W.dep_00896E90('UseDiffuse', F77);
    W.dep_00896E90('UseEmission', F78);
    W.dep_00896E90('UseSpecular', F79);
    W.dep_00896E90('UseAlphaChannel', F7A);
    W.dep_00896E90('UseShininess', F7B);
    W.dep_00896E90('UseBlendMode', F7C);
    W.dep_00896E90('UseColor', F7D);
    W.dep_00896E90('UseJustColorIfNoLight', F7E);
    W.dep_00896E90('UseFrontFace', F7F);
    W.dep_00896E90('UseBackFace', F80);
    W.dep_00896E90('UseIgnoreFog', F81);
    W.dep_00896E90('UseNoLighting', F82);
    W.dep_00896E90('UseCullFace', F83);
    W.dep_00896E90('Deferred', FC);
    Result := True;
  end else Result := False;
end;

end.
