unit GB00848FEC;
interface
type
TSt = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buffer; Count: Integer): Integer; virtual;
end;
TSL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  function Add(const S: AnsiString): Integer; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure Clear; virtual;
end;
TV = class(TObject)
  F4, F8: Integer;
  FC: AnsiString;
  F10: Integer;
  F14: AnsiString;
  F18, F19, F1A, F1B, F1C, F1D, F1E, F1F, F20, F21, F22: Byte;
  F24, F28, F2C: TSL;
  F30, F34: Integer;
  F38: Byte;
  F3C, F40, F44, F48: AnsiString;
  F4C: Byte;
  procedure sub_00848FEC(St: TSt);
end;
function dep_00846A44(St: TSt): AnsiString;
implementation
procedure TSt.V0; begin end;
procedure TSt.V1; begin end;
procedure TSt.V2; begin end;
function TSt.Read(var Buffer; Count: Integer): Integer; begin Result := 0; end;
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
procedure TSL.V3; begin end;
procedure TSL.V4; begin end;
procedure TSL.V5; begin end;
procedure TSL.V6; begin end;
procedure TSL.V7; begin end;
procedure TSL.V8; begin end;
procedure TSL.V9; begin end;
procedure TSL.V10; begin end;
procedure TSL.V11; begin end;
procedure TSL.V12; begin end;
procedure TSL.V13; begin end;
function TSL.Add(const S: AnsiString): Integer; begin Result := 0; end;
procedure TSL.V15; begin end;
procedure TSL.V16; begin end;
procedure TSL.Clear; begin end;
function dep_00846A44(St: TSt): AnsiString; begin end;
procedure TV.sub_00848FEC(St: TSt);
var N: Integer; S: AnsiString; I: Integer;
begin
  if St <> nil then begin
    FC := dep_00846A44(St);
    St.Read(F10, 4);
    F14 := dep_00846A44(St);
    St.Read(F18, 1);
    St.Read(F19, 1);
    St.Read(F1A, 1);
    St.Read(F1B, 1);
    St.Read(F1C, 1);
    St.Read(F1D, 1);
    St.Read(F1E, 1);
    St.Read(F1F, 1);
    St.Read(F20, 1);
    St.Read(F21, 1);
    St.Read(F22, 1);
    F24.Clear;
    St.Read(N, 4);
    for I := 0 to N - 1 do begin
      S := dep_00846A44(St);
      F24.Add(S);
    end;
    F28.Clear;
    St.Read(N, 4);
    for I := 0 to N - 1 do begin
      S := dep_00846A44(St);
      F28.Add(S);
    end;
    F2C.Clear;
    St.Read(N, 4);
    for I := 0 to N - 1 do begin
      S := dep_00846A44(St);
      F2C.Add(S);
    end;
    St.Read(F30, 4);
    St.Read(F34, 4);
    St.Read(F38, 1);
    F3C := dep_00846A44(St);
    F40 := dep_00846A44(St);
    F44 := dep_00846A44(St);
    F48 := dep_00846A44(St);
    St.Read(F4C, 1);
  end;
end;
end.
