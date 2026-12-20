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
    FField0996: AnsiString;
    FField0318: AnsiString;
    FVertexSource: AnsiString;
    FFragmentSource: AnsiString;
  end;

implementation

end.
