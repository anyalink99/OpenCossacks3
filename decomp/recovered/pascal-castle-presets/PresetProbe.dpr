library PresetProbe;
uses Classes,C3MapNative in '..\pascal-map-io\C3MapNative.pas',
 C3CastleImport in '..\pascal-castle-import\C3CastleImport.pas',C3CastlePresets;
procedure Retain(C:TCastleCollectionMethods;S:TStream);
begin C.ReadCastlePresets(S);end;
exports Retain;
begin end.
