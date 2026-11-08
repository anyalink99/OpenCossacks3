unit SeasonalTextures64;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ReaderNative64;
type TSeasonalTextureProfileView=class(TObject)
 TexName:AnsiString;
 Summer:AnsiString;
 Autumn:AnsiString;
 Winter:AnsiString;
 Spring:AnsiString;
 function LoadFromValues(Values:TOpaqueValueMap):Boolean;
end;
implementation
function TSeasonalTextureProfileView.LoadFromValues(Values:TOpaqueValueMap):Boolean;
begin
 if Values<>nil then begin
 TexName:=ReadText(Values,'TexName','');
 Summer:=ReadText(Values,'Summer','');
 Autumn:=ReadText(Values,'Autumn','');
 Winter:=ReadText(Values,'Winter','');
 Spring:=ReadText(Values,'Spring','');
 end else Result:=False;
end;
end.
