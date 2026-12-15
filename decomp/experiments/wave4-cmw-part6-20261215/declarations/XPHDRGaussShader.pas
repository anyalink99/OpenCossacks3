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
    FVertexFile: AnsiString;
    FFragmentFile: AnsiString;
    FVertexSource: AnsiString;
    FFragmentSource: AnsiString;
  end;

implementation

end.
