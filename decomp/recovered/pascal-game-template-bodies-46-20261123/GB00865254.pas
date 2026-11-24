unit GB00865254;
interface
type
TW00865254_0 = class;
TV00865254 = class;
TW00865254_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  function V7: AnsiString; virtual;
end;
TV00865254 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW00865254_0;
  function sub_00865254(A: Integer; B: Integer): Integer;
end;
function dep_004056C0(const P0: AnsiString): Integer;
implementation
procedure TW00865254_0.V0;
begin end;
procedure TW00865254_0.V1;
begin end;
procedure TW00865254_0.V2;
begin end;
procedure TW00865254_0.V3;
begin end;
procedure TW00865254_0.V4;
begin end;
procedure TW00865254_0.V5;
begin end;
procedure TW00865254_0.V6;
begin end;
function TW00865254_0.V7: AnsiString;
begin Result := ''; end;
function dep_004056C0(const P0: AnsiString): Integer;
begin Result := 0; end;
function TV00865254.sub_00865254(A: Integer; B: Integer): Integer;
var L0: Integer;
begin
  L0 := dep_004056C0(F20.V7);
  Result := L0;
end;
end.
