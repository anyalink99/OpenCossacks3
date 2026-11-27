unit GB00593884;
interface
type
TX = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  function GetH: Integer; virtual;
  function GetW: Integer; virtual;
  function dep_00593EF4(U, V: Single): Single;
  procedure Outer;
end;
implementation
procedure TX.v0; begin end;
procedure TX.v1; begin end;
procedure TX.v2; begin end;
procedure TX.v3; begin end;
procedure TX.v4; begin end;
procedure TX.v5; begin end;
function TX.GetH: Integer; begin Result := 0; end;
function TX.GetW: Integer; begin Result := 0; end;
function TX.dep_00593EF4(U, V: Single): Single; begin Result := 0; end;
procedure TX.Outer;
var X, Y: Integer; Z: Single;
  function sub_00593884(S: Single): Single;
  begin
    Result := (dep_00593EF4(X / S, Y / S) * (GetW - X) * (GetH - Y)
      + dep_00593EF4((X - GetW) / S, Y / S) * X * (GetH - Y)
      + dep_00593EF4((X - GetW) / S, (Y - GetH) / S) * X * Y
      + dep_00593EF4(X / S, (Y - GetH) / S) * (GetW - X) * Y) / (GetW * GetH);
  end;
begin
  X := 1;
  Y := 2;
  Z := sub_00593884(1);
  X := Round(Z);
end;
end.
