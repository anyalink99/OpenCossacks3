unit GB004CA638e;
interface
type
TQ = record A, B, C, D: Single; end;
PQ = ^TQ;
TX = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
  procedure V50(var R: TQ); virtual;
  function sub_004CA638(P: Integer): Single;
end;
function dep_004A396C(const R: TQ; P: Integer): Single;
implementation
function dep_004A396C(const R: TQ; P: Integer): Single; begin Result := 0; end;
procedure TX.V00; begin end;
procedure TX.V04; begin end;
procedure TX.V08; begin end;
procedure TX.V0C; begin end;
procedure TX.V10; begin end;
procedure TX.V14; begin end;
procedure TX.V18; begin end;
procedure TX.V1C; begin end;
procedure TX.V20; begin end;
procedure TX.V24; begin end;
procedure TX.V28; begin end;
procedure TX.V2C; begin end;
procedure TX.V30; begin end;
procedure TX.V34; begin end;
procedure TX.V38; begin end;
procedure TX.V3C; begin end;
procedure TX.V40; begin end;
procedure TX.V44; begin end;
procedure TX.V48; begin end;
procedure TX.V4C; begin end;
procedure TX.V50(var R: TQ); begin end;
function TX.sub_004CA638(P: Integer): Single;
var R: TQ;
begin
  repeat
  V50(R);
  Result := dep_004A396C(R, P * 1);
  until True;
end;
end.
