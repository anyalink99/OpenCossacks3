unit GB008E8780;
interface
type
TV008E8780 = class;
TW008E8780_1 = class;
TV008E8780 = class(TObject)
  F4: TW008E8780_1;
  procedure sub_008E8780;
end;
TW008E8780_1 = class(TObject)
  function dep_008990A4(P0: Integer): Integer;
end;
procedure dep_00896A8C(P0: Integer; const P1: AnsiString; P2: Integer);
implementation
function TW008E8780_1.dep_008990A4(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00896A8C(P0: Integer; const P1: AnsiString; P2: Integer);
begin end;
procedure TV008E8780.sub_008E8780;
begin
  dep_00896A8C(F4.dep_008990A4(0), 'resource.benchmark.ultra.minvideopointsm20', 6000);
end;
end.
