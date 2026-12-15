unit XPHDRFilterShader;

interface

uses OSWParents;

type
  TXPHDRFilterShader = class(TOSWShader)
  public
    FProgram: TObject;
    FEnabled: Boolean;
    FFilterColor: TVector4f;
    FFilterStart: Single;
    FFilterEnd: Single;
    FSmoothStart: Single;
    FSmoothEnd: Single;
    FVertexFile: AnsiString;
    FFragmentFile: AnsiString;
    FVertexSource: AnsiString;
    FFragmentSource: AnsiString;
  end;

implementation

end.
