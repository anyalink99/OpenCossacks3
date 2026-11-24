unit GB007A2AC0;
interface
type
TV007A2AC0 = class;
TW007A2AC0_1 = class;
TV007A2AC0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  procedure dep_007A27E0(P0: TObject);
  procedure sub_007A2AC0(A: TW007A2AC0_1; B: Integer);
end;
TW007A2AC0_1 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
end;
implementation
procedure TV007A2AC0.dep_007A27E0(P0: TObject);
begin end;
function TW007A2AC0_1.dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
begin Result := ''; end;
procedure TV007A2AC0.sub_007A2AC0(A: TW007A2AC0_1; B: Integer);
begin
  dep_007A27E0(A);
  F18 := A.dep_00896BAC('CameraTrackName', 0);
end;
end.
