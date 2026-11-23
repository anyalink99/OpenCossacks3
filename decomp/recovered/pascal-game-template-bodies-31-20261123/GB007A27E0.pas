unit GB007A27E0;
interface
type
TV007A27E0 = class;
TW007A27E0_1 = class;
TV007A27E0 = class(TObject)
  F4: Byte;
  Pad0: array[0..2] of Byte;
  F8: Double;
  Pad1: array[0..3] of Byte;
  F14: AnsiString;
  procedure sub_007A27E0(A: TW007A27E0_1; B: Integer);
end;
TW007A27E0_1 = class(TObject)
  function dep_008969F8(const P0: AnsiString; P1: Single; P2: Single): Single;
  function dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
  function dep_008967B4(const P0: AnsiString; P1: Integer): Integer;
end;
implementation
function TW007A27E0_1.dep_008969F8(const P0: AnsiString; P1: Single; P2: Single): Single;
begin Result := 0; end;
function TW007A27E0_1.dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
begin Result := ''; end;
function TW007A27E0_1.dep_008967B4(const P0: AnsiString; P1: Integer): Integer;
begin Result := 0; end;
procedure TV007A27E0.sub_007A27E0(A: TW007A27E0_1; B: Integer);
begin
  F8 := A.dep_008969F8('DeltaTime', 0.0, 0.0);
  F14 := A.dep_00896BAC('ScenarioStateName', 0);
  F4 := A.dep_008967B4('CanPlayImmediately', 0);
end;
end.
