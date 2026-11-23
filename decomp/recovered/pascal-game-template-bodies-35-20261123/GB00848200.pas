unit GB00848200;
interface
type
TV00848200 = class;
TV00848200 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(P0: Integer): AnsiString; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(P0: Integer; const P1: AnsiString); virtual;
  procedure sub_00848200(A: Integer; B: Integer);
end;
procedure dep_0040570C(var P0; P1: Integer; const P2: AnsiString);
implementation
procedure TV00848200.V0;
begin end;
procedure TV00848200.V1;
begin end;
procedure TV00848200.V2;
begin end;
function TV00848200.V3(P0: Integer): AnsiString;
begin Result := ''; end;
procedure TV00848200.V4;
begin end;
procedure TV00848200.V5;
begin end;
procedure TV00848200.V6;
begin end;
procedure TV00848200.V7;
begin end;
procedure TV00848200.V8(P0: Integer; const P1: AnsiString);
begin end;
procedure dep_0040570C(var P0; P1: Integer; const P2: AnsiString);
begin end;
procedure TV00848200.sub_00848200(A: Integer; B: Integer);
var L8: AnsiString;
begin
  dep_0040570C(L8, B, V3(A));
  V8(A, L8);
end;
end.
