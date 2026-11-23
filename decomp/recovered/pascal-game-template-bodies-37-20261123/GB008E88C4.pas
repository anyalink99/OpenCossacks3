unit GB008E88C4;
interface
type
TV008E88C4 = class;
TW008E88C4_1 = class;
TV008E88C4 = class(TObject)
  F4: TW008E88C4_1;
  procedure sub_008E88C4;
end;
TW008E88C4_1 = class(TObject)
  function dep_008990A4(P0: Integer): Integer;
end;
procedure dep_00896A8C(P0: Integer; const P1: AnsiString; P2: Integer);
implementation
function TW008E88C4_1.dep_008990A4(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00896A8C(P0: Integer; const P1: AnsiString; P2: Integer);
begin end;
procedure TV008E88C4.sub_008E88C4;
begin
  dep_00896A8C(F4.dep_008990A4(0), 'resource.benchmark.medium.minlevel', 1);
end;
end.
