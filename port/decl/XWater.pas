unit XWater;
{$I oc3.inc}

{ Classes of native unit XWater declared by class-metadata-witness-201-20261214 (Niotid). }

interface

uses OSWTexture, XWaterShader;

type

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): detached TypeInfo unit. }
  TXWaterManager = class(TObject)
  private
    Quality: Integer; { 04 }
    Collection: TObject; { 08 }
    Current: TObject; { 0C }
    Shader: TXWaterShader; { 10 }
    Member1122: TObject; { 14 }
    Map: TObject; { 18 }
    LastFrame: Integer; { 1C }
  end;

implementation

end.
