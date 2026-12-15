unit XRenderPool;

interface

type
  TXShaderPoolItem = class(TObject)
  public
    Pools: TObject;
    ShaderID: Integer;
    InUse: Boolean;
    Active: Boolean;
  end;

implementation

end.
