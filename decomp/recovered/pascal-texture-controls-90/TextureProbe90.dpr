library TextureProbe90;
uses TextureControl90;
const Entries:array[0..13]of Pointer=(
@TextureControl90.TShaderView.Allocate,
@TextureControl90.TShaderView.Initialize,
@TextureControl90.TShaderView.Apply,
@TextureControl90.TShaderView.Unapply,
@TextureControl90.TShaderView.SetEnabled,
@TextureControl90.TMipmapView.SetBaseLevel,
@TextureControl90.TMipmapView.SetMaxLevel,
@TextureControl90.TMipmapView.SetMinLOD,
@TextureControl90.TMipmapView.SetMaxLOD,
@TextureControl90.TMipmapView.Reset,
@TextureControl90.TMipmapView.DefaultMinLOD,
@TextureControl90.TMipmapView.DefaultMaxLOD,
@TextureControl90.TMipmapView.Apply,
@TextureControl90.TMipmapView.Assign
);
procedure Keep;begin if Entries[0]=nil then Halt;end;
exports Keep;
begin end.
