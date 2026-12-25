unit OSWTexture;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

const
  tfNone = EngineDecl.tfNone;
  tfIsotropic = EngineDecl.tfIsotropic;
  tfAnisotropic = EngineDecl.tfAnisotropic;
  tfAnisotropic4x = EngineDecl.tfAnisotropic4x;
  tfAnisotropic8x = EngineDecl.tfAnisotropic8x;
  tfAnisotropic16x = EngineDecl.tfAnisotropic16x;

type
  TOSWColor = EngineDecl.TOSWColor;
  TOSWLibMaterial = EngineDecl.TOSWLibMaterial;
  TOSWMaterialLibrary = EngineDecl.TOSWMaterialLibrary;
  TOSWShader = EngineDecl.TOSWShader;
  TOSWTextureFilteringQuality = EngineDecl.TOSWTextureFilteringQuality;

var
  clrWhite: TVector4f; // @00A29A6C


implementation

end.
