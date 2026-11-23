unit GB008E8910;
interface
type
TV008E8910 = class;
TW008E8910_1 = class;
TV008E8910 = class(TObject)
  F4: TW008E8910_1;
  procedure sub_008E8910;
end;
TW008E8910_1 = class(TObject)
  function dep_008990A4(P0: Integer): Integer;
end;
procedure dep_00896A8C(P0: Integer; const P1: AnsiString; P2: Integer);
implementation
function TW008E8910_1.dep_008990A4(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00896A8C(P0: Integer; const P1: AnsiString; P2: Integer);
begin end;
procedure TV008E8910.sub_008E8910;
begin
  dep_00896A8C(F4.dep_008990A4(0), 'resource.benchmark.medium.minvideopoint', 6000);
end;
end.
