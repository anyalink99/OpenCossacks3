unit XLightShader;
{$I oc3.inc}

{ Classes of the native unit XLightShader (IDR method prefix XLightShader) declared by the class witness routes. }

interface

uses OSWPersistentClasses, OSWTexture;

type
  { Eighth route (class-metadata-witness-8): own fields evidenced by the installed constructor of each class, which
    creates the persistent object list it stores. Methods are outside this description. }
  TXCustomShaderLibrary = class(TObject)
  private
    FItems: TPersistentObjectList;
  end;

  { Type reference for TXShadowMap.LightShader published PropType; TXLightShader itself is not declared in declarations.json. }
  TXLightShader = class(TOSWShader);

implementation

end.
