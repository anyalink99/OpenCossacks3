unit GB0076A030;
interface
type
TV0076A030 = class;
TW0076A030_1 = class;
TV0076A030 = class(TObject) Pad0: array[0..3] of Byte; F8: Integer; FC: Integer; procedure sub_0076A030(A: TW0076A030_1); end;
TW0076A030_1 = class(TObject)  function dep_00896A8C(const P0: AnsiString; P1: Integer): Integer; end;
implementation
function TW0076A030_1.dep_00896A8C(const P0: AnsiString; P1: Integer): Integer;
begin Result := 0; end;
procedure TV0076A030.sub_0076A030(A: TW0076A030_1);
begin F8 := A.dep_00896A8C('min', 0); FC := A.dep_00896A8C('max', 0); end;
end.
