unit GB004A1340;
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buffer; Count: Longint): Longint; virtual;
  function dep_00427C64: Int64;
  procedure dep_00427C84(const P: Int64);
end;
TX = class(TObject)
  function sub_004A1340(S: TS): Boolean;
end;
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
function TS.Read(var Buffer; Count: Longint): Longint; begin Result := 0; end;
function TS.dep_00427C64: Int64; begin Result := 0; end;
procedure TS.dep_00427C84(const P: Int64); begin end;
function TX.sub_004A1340(S: TS): Boolean;
var P: Int64; Sig: Integer;
begin
  if S <> nil then begin
    P := S.dep_00427C64;
    S.Read(Sig, 4);
    Result := Sig = $04034B50;
    S.dep_00427C84(P);
  end else
    Result := False;
end;
end.
