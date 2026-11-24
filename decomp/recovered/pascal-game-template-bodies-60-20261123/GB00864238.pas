unit GB00864238;
interface
type
TW00864238_0 = class;
TW00864238_1 = class;
TW00864238_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00864238_1;
end;
TW00864238_1 = class(TObject)
  function dep_008653AC(P0: Integer): AnsiString;
end;
function dep_0089A5D4(const P0: AnsiString; P1: Single; P2: Single; P3: Single): Single;
function sub_00864238(A: TW00864238_0; B: Integer): Single;
implementation
function TW00864238_1.dep_008653AC(P0: Integer): AnsiString;
begin Result := ''; end;
function dep_0089A5D4(const P0: AnsiString; P1: Single; P2: Single; P3: Single): Single;
begin Result := 0; end;
function sub_00864238(A: TW00864238_0; B: Integer): Single;
begin
  Result := dep_0089A5D4(A.F18.dep_008653AC(B), 0.0, 0.0, 0.0);
end;
end.
