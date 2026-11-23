unit GB008E8960;
interface
type
TV008E8960 = class;
TW008E8960_1 = class;
TV008E8960 = class(TObject)
  F4: TW008E8960_1;
  procedure sub_008E8960;
end;
TW008E8960_1 = class(TObject)
  function dep_008990A4(P0: Integer): Integer;
end;
procedure dep_00896A8C(P0: Integer; const P1: AnsiString; P2: Integer);
implementation
function TW008E8960_1.dep_008990A4(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00896A8C(P0: Integer; const P1: AnsiString; P2: Integer);
begin end;
procedure TV008E8960.sub_008E8960;
begin
  dep_00896A8C(F4.dep_008990A4(0), 'resource.benchmark.medium.minvideopointsm20', 2000);
end;
end.
