unit GB004C39CC;
interface
type
TW004C39CC_0 = class;
TW004C39CC_1 = class;
TW004C39CC_2 = class;
TW004C39CC_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(P0: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
end;
TW004C39CC_1 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TW004C39CC_2;
end;
TW004C39CC_2 = class(TObject)
  procedure dep_0089CDF4(const P0: AnsiString);
end;
procedure sub_004C39CC(A: TW004C39CC_1; B: TW004C39CC_0);
implementation
procedure TW004C39CC_0.V0;
begin end;
procedure TW004C39CC_0.V1;
begin end;
procedure TW004C39CC_0.V2;
begin end;
function TW004C39CC_0.V3(P0: Integer): AnsiString;
begin Result := ''; end;
procedure TW004C39CC_0.V4;
begin end;
function TW004C39CC_0.V5: Integer;
begin Result := 0; end;
procedure TW004C39CC_2.dep_0089CDF4(const P0: AnsiString);
begin end;
procedure sub_004C39CC(A: TW004C39CC_1; B: TW004C39CC_0);
var L0: Integer; I1: Integer;
begin
  if B = nil then Exit;
  L0 := B.V5;
  for I1 := 0 to (L0 - 1) do begin
A.F38.dep_0089CDF4(B.V3(I1));
end;
end;
end.
