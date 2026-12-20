unit XPHDRGaussShader;

interface

uses OSWParents;

type
  TXBaseGaussShader = class(TOSWShader)
  public
    FProgram: TObject;
    FEnabled: Boolean;
    FOffset: Single;
  end;

  TXPHDRGaussShader = class(TXBaseGaussShader)
  public
    FField0996: AnsiString;
    FField0318: AnsiString;
    FVertexSource: AnsiString;
    FFragmentSource: AnsiString;
  end;

implementation

end.
