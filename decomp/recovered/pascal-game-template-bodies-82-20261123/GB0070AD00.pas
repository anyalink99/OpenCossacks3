unit GB0070AD00;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13, e14, e15, e16, e17, e18, e19, e20, e21, e22, e23, e24, e25, e26, e27, e28, e29, e30, e31);
TS = set of TE;
TD007058D0 = class(TObject)
  constructor dep_007058D0(P: TObject);
end;
TD007058D0C = class of TD007058D0;
TX = class(TObject)
  procedure dep_00705C14;
  function dep_0070653C(P: TObject; S: TS): TObject;
  function sub_0070AD00(P: TObject): Boolean;
end;
var
  dep_00705854: TD007058D0C;
implementation
constructor TD007058D0.dep_007058D0(P: TObject); begin end;
procedure TX.dep_00705C14; begin end;
function TX.dep_0070653C(P: TObject; S: TS): TObject; begin Result := nil; end;
function TX.sub_0070AD00(P: TObject): Boolean;
var T, R: TObject;
begin
  dep_00705C14;
  T := dep_0070653C(P, [e7]);
  if T <> nil then R := dep_00705854.dep_007058D0(T)
  else R := nil;
  Result := R <> nil;
end;
end.
