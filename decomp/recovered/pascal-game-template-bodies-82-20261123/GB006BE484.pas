unit GB006BE484;
interface
type
TD0042861C = class(TObject)
  constructor dep_0042861C(AOwner: TObject);
  procedure dep_006BE3A8(P: Integer);
end;
TD0042861CC = class of TD0042861C;
TX = class(TObject)
  procedure sub_006BE484(P: Integer);
end;
var dep_00422D78: TD0042861CC;
implementation
constructor TD0042861C.dep_0042861C(AOwner: TObject); begin end;
procedure TD0042861C.dep_006BE3A8(P: Integer); begin end;
procedure TX.sub_006BE484(P: Integer);
var S: TD0042861C;
begin
  S := dep_00422D78.dep_0042861C(Self);
  try
    S.dep_006BE3A8(P);
  finally
    S.Free;
  end;
end;
end.
