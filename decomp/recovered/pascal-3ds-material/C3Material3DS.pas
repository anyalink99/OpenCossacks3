unit C3Material3DS;
{$C-}{$ALIGN ON}{$R-}
interface
uses Classes,SysUtils,C3ImportNative,C3File3DS,C3Types3DS,C3MaterialNative;
type
 TMaterialResolver=class(TImportVectorFile)
 public
  function Resolve(Materials:TMaterialList;const Name:AnsiString):AnsiString;
 end;
implementation
function TMaterialResolver.Resolve(Materials:TMaterialList;const Name:AnsiString):AnsiString;
 function GetOrAllocateMaterial(Materials:TMaterialList;const Name:AnsiString):AnsiString;
 var Material:PMaterial3DS;SpecColor:TVector;MatLib:TMaterialLibraryView;LibMat:TLibraryMaterial;
 begin
  Material:=Materials.GetMaterialByName(Name);
  Assert(Assigned(Material));
  if GetOwner is TMaterialMeshView then begin
   MatLib:=TMaterialLibraryView(TMaterialMeshView(GetOwner).MaterialLibrary);
   if Assigned(MatLib)then begin
    Result:=Name;
    LibMat:=MatLib.Materials.GetLibMaterialByName(Name);
    if not Assigned(LibMat)then begin
     LibMat:=MatLib.Materials.Add;LibMat.Name:=Name;
     with LibMat.Material.FrontProperties do begin
      Ambient.Color:=VectorMake(Material.Ambient.R,Material.Ambient.G,Material.Ambient.B,1);
      Diffuse.Color:=VectorMake(Material.Diffuse.R,Material.Diffuse.G,Material.Diffuse.B,1);
      SpecColor:=VectorMake(Material.Specular.R,Material.Specular.G,Material.Specular.B,1);
      ScaleVector(SpecColor,1-Material.Shininess);Specular.Color:=SpecColor;
      Shininess:=RoundSingle((1-Material.ShinStrength)*128);
     end;
     if Trim(Material.Texture.Map.Name)<>''then try
      with LibMat.Material.Texture do begin
       Image.LoadFromFile(Material.Texture.Map.Name);Disabled:=False;TextureMode:=tmModulate;
      end;
     except on E:ETexture do if not Owner.IgnoreMissingTextures then raise;end;
    end;
   end else Result:='';
  end else Result:='';
 end;
begin Result:=GetOrAllocateMaterial(Materials,Name);end;
end.
