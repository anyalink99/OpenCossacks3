library TextureNotificationProbe;
uses GLFireFX, GLParticleFX, GLSpaceText,
  TextureNotificationViews in 'TextureNotificationViews.pas';
function Keep0:TClass; begin Result:=TGLFireFXManager; end;
function Keep1:TClass; begin Result:=TGLBFireFX; end;
function Keep2:TClass; begin Result:=TGLParticle; end;
function Keep3:TClass; begin Result:=TGLParticleList; end;
function Keep4:TClass; begin Result:=TGLParticleFXManager; end;
function Keep5:TClass; begin Result:=TGLParticleFXEffect; end;
function Keep6:TClass; begin Result:=TGLParticleFXRenderer; end;
function Keep7:TClass; begin Result:=TGLSourcePFXEffect; end;
function Keep8:TClass; begin Result:=TGLDynamicPFXManager; end;
function Keep9:TClass; begin Result:=TGLLifeColoredPFXManager; end;
function Keep10:TClass; begin Result:=TGLCustomPFXManager; end;
function Keep11:TClass; begin Result:=TGLPolygonPFXManager; end;
function Keep12:TClass; begin Result:=TGLBaseSpritePFXManager; end;
function Keep13:TClass; begin Result:=TGLCustomSpritePFXManager; end;
function Keep14:TClass; begin Result:=TGLPointLightPFXManager; end;
function Keep15:TClass; begin Result:=TGLTextAdjust; end;
function Keep16:TClass; begin Result:=TGLSpaceText; end;
procedure ProbeNotification(Material: TMaterialNotificationView;
  LibMaterial: TLibMaterialNotificationView);
begin
  Material.NotifyTexMapChange(LibMaterial);
  LibMaterial.NotifyUsersOfTexMapChange;
end;

function ProbeViewClass(Index: Integer): TClass;
begin
  case Index of
    0: Result := TMaterialNotificationView;
    1: Result := TLibMaterialNotificationView;
  else
    Result := TStructureNotificationView;
  end;
end;

exports ProbeNotification, ProbeViewClass, Keep0, Keep1, Keep2, Keep3, Keep4, Keep5, Keep6, Keep7, Keep8, Keep9, Keep10, Keep11, Keep12, Keep13, Keep14, Keep15, Keep16;
begin end.
