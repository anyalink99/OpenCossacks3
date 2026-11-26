unit GB00848180;
//sym TX.sub_00848180
//size 125
interface
type
TX = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(I: Integer; const S: AnsiString); virtual;
  procedure sub_00848180(A, B: Integer; const S: AnsiString);
end;
implementation
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
function TX.V3(I: Integer): AnsiString; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8(I: Integer; const S: AnsiString); begin end;
procedure TX.sub_00848180(A, B: Integer; const S: AnsiString);
var I: Integer;
begin
  for I := A to B do
    V8(I, S + V3(I));
end;
end.
