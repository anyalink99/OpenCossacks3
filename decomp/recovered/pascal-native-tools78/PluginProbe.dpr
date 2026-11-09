library PluginProbe;
uses NativePairMappings78,LiveManagerReaders78;
var Keep:array[0..7]of Pointer;
begin
 Keep[0]:=@PopulateDefaultMappings;
 Keep[1]:=@TFireEffectView.ReadState;
 Keep[2]:=@TFountainEffectView.ReadState;
 Keep[3]:=Pointer(TPostEffectView);
 Keep[4]:=Pointer(TFireEffectView);
 Keep[5]:=Pointer(TFountainEffectView);
 Keep[6]:=Pointer(TLibraryEntryView);
 Keep[7]:=Pointer(TRegistryView);
end.
