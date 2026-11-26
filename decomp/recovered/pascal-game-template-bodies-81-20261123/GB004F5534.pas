unit GB004F5534;
interface
type
TB = class(TObject)
  procedure V0; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V8; virtual; abstract;
  constructor CreateB(B: Boolean); virtual; abstract;
end;
TX = class(TB)
  procedure dep_004F5594(P: TObject);
  constructor Create(P: TObject);
end;
var dep_008F20B8: TClass;
implementation
procedure TX.dep_004F5594(P: TObject); begin end;
constructor TX.Create(P: TObject);
begin
  CreateB(not (P is dep_008F20B8));
  dep_004F5594(P);
end;
end.
