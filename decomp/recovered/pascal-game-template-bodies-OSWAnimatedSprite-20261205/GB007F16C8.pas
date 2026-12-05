unit GB007F16C8;

{ Round 120's views of the native targets that TOSWBAnimatedSpriteFX.sub_007F16C8 calls
  (game-template-bodies-120-20261123, GB007F16C8), unchanged except: TX (the effect) is now the real
  OSWAnimatedSprite.TOSWBAnimatedSpriteFX. }

interface

type
TRF = set of (rfA, rfB);
function dep_0089AF80(const S: string; C: Char): Boolean;
function dep_0089AFC0(const S: string; C, Q: Char): Integer;
function dep_0089B0B8(const S: string; C, Q: Char; N: Integer): string;
function dep_00412404(const S, O, N: string; F: TRF): string;
function dep_0040C138(const S: string): string;
function dep_0040C9B4(const S: string; D: Integer): Integer;
function dep_0040C758(V: Integer): string;

implementation

function dep_0089AF80(const S: string; C: Char): Boolean; begin Result := False; end;
function dep_0089AFC0(const S: string; C, Q: Char): Integer; begin Result := 0; end;
function dep_0089B0B8(const S: string; C, Q: Char; N: Integer): string; begin Result := ''; end;
function dep_00412404(const S, O, N: string; F: TRF): string; begin Result := ''; end;
function dep_0040C138(const S: string): string; begin Result := ''; end;
function dep_0040C9B4(const S: string; D: Integer): Integer; begin Result := 0; end;
function dep_0040C758(V: Integer): string; begin Result := ''; end;

end.
