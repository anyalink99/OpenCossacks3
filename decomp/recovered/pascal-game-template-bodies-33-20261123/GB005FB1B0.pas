unit GB005FB1B0;
interface
type
TV005FB1B0 = class(TObject) procedure sub_005FB1B0(A: Integer; B: Integer; S0: Integer); end;
function dep_005FACE0: Integer;
procedure dep_005FA69C(P0: Integer);
procedure dep_0048BB64(P0: Integer; P1: Integer);
procedure dep_005FB1FC(const P0: AnsiString; const P1: AnsiString); stdcall;
implementation
function dep_005FACE0: Integer;
begin Result := 0; end;
procedure dep_005FA69C(P0: Integer);
begin end;
procedure dep_0048BB64(P0: Integer; P1: Integer);
begin end;
procedure dep_005FB1FC(const P0: AnsiString; const P1: AnsiString); stdcall;
begin end;
procedure TV005FB1B0.sub_005FB1B0(A: Integer; B: Integer; S0: Integer);
begin
  dep_005FA69C(dep_005FACE0);
  dep_0048BB64(dep_005FACE0, S0);
  dep_005FB1FC('Ok', 'Cancel');
end;
end.
