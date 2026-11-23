unit GB008E86E4;
interface
type
TV008E86E4 = class;
TW008E86E4_1 = class;
TV008E86E4 = class(TObject)
  F4: TW008E86E4_1;
  procedure sub_008E86E4;
end;
TW008E86E4_1 = class(TObject)
  function dep_008990A4(P0: Integer): Integer;
end;
procedure dep_00896A8C(P0: Integer; const P1: AnsiString; P2: Integer);
implementation
function TW008E86E4_1.dep_008990A4(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00896A8C(P0: Integer; const P1: AnsiString; P2: Integer);
begin end;
procedure TV008E86E4.sub_008E86E4;
begin
  dep_00896A8C(F4.dep_008990A4(0), 'resource.benchmark.ultra.minlevel', 1);
end;
end.
