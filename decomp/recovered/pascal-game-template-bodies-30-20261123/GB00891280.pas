unit GB00891280;
{$G+}
interface
uses GC00891280;
type
TV00891280 = class;
TW00891280_1 = class;
TW00891280_2 = class;
TV00891280 = class(TObject)
  function dep_004058C0: Integer;
  procedure sub_00891280(A: TW00891280_1);
end;
TW00891280_1 = class(TObject)
  function dep_004058C0(P0: Single): Integer;
end;
TW00891280_2 = class(TObject)

end;
procedure dep_0047CA14(P0: TObject; P1: Integer; P2: Integer);
implementation
var
  dep_00900034: TW00891280_2 absolute GC00891280.dep_00900034;
function TV00891280.dep_004058C0: Integer;
begin Result := 0; end;
function TW00891280_1.dep_004058C0(P0: Single): Integer;
begin Result := 0; end;
procedure dep_0047CA14(P0: TObject; P1: Integer; P2: Integer);
begin end;
procedure TV00891280.sub_00891280(A: TW00891280_1);
begin
  dep_0047CA14(dep_00900034, dep_004058C0, A.dep_004058C0(0.0));
end;
end.
