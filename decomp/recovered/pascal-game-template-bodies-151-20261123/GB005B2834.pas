unit GB005B2834;
interface
type
TX = class(TObject)
  procedure v000; virtual; abstract;
  procedure v004; virtual; abstract;
  procedure v008; virtual; abstract;
  procedure v00C; virtual; abstract;
  procedure v010; virtual; abstract;
  procedure v014; virtual; abstract;
  procedure v018; virtual; abstract;
  procedure v01C; virtual; abstract;
  procedure v020; virtual; abstract;
  procedure v024; virtual; abstract;
  procedure v028; virtual; abstract;
  procedure v02C; virtual; abstract;
  procedure v030; virtual; abstract;
  procedure v034; virtual; abstract;
  procedure v038; virtual; abstract;
  procedure v03C; virtual; abstract;
  procedure v040; virtual; abstract;
  function v044: Integer; virtual; abstract;
  procedure sub_005B2834(Value: Boolean; H: Integer);
end;
implementation
function dep_005B1974(S, Level, OptName: Integer; OptVal: PChar; OptLen: Integer): Integer; begin Result := 0; end;
procedure TX.sub_005B2834(Value: Boolean; H: Integer);
var
  V: LongBool;
begin
  V := Value;
  if H = 0 then H := v044;
  dep_005B1974(H, $FFFF, $20, PChar(@V), SizeOf(V));
end;
end.
