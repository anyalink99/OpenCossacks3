library ReaderProbe64;
uses SeasonalTextures64,CameraConfiguration64,NamedSpatialProfiles64,MovementAnimation64,CompactProfiles64;
var Keep:array[0..7]of Pointer;
 V0:TSeasonalTextureProfileView;
 V1:TCameraConfigurationView;
 V2:TNamedSpatialProfileView;
 V3:TMovementAnimationProfileView;
 V4:TShaderDistanceProfileView;
 V5:TParticleTraceProfileView;
 V6:TJointLimitProfileView;
 V7:TNamedExtentProfileView;
begin
 Keep[0]:=Pointer(TSeasonalTextureProfileView);if ParamCount=-1 then V0.LoadFromValues(nil);
 Keep[1]:=Pointer(TCameraConfigurationView);if ParamCount=-1 then V1.LoadFromValues(nil);
 Keep[2]:=Pointer(TNamedSpatialProfileView);if ParamCount=-1 then V2.LoadFromValues(nil);
 Keep[3]:=Pointer(TMovementAnimationProfileView);if ParamCount=-1 then V3.LoadFromValues(nil);
 Keep[4]:=Pointer(TShaderDistanceProfileView);if ParamCount=-1 then V4.LoadFromValues(nil);
 Keep[5]:=Pointer(TParticleTraceProfileView);if ParamCount=-1 then V5.LoadFromValues(nil);
 Keep[6]:=Pointer(TJointLimitProfileView);if ParamCount=-1 then V6.LoadFromValues(nil);
 Keep[7]:=Pointer(TNamedExtentProfileView);if ParamCount=-1 then V7.LoadFromValues(nil);
end.
