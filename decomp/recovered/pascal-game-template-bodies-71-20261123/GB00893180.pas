//sym TV00893180.sub_00893180
unit GB00893180;
interface
type
TSL = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
  procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual;
  procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual;
  function V14(const S: AnsiString): Integer; virtual;
  procedure V15; virtual; procedure V16; virtual; procedure V17; virtual; procedure V18; virtual;
  procedure V19; virtual; procedure V20; virtual;
  function V21(const S: AnsiString): Integer; virtual;
end;
TV00893180 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TSL;
  procedure sub_00893180(const Path: AnsiString; List: TSL);
end;
function dep_0040D0A4(const S: AnsiString): AnsiString;
function dep_0040BD3C(const S: AnsiString): AnsiString;
function dep_0040D1F8(const S: AnsiString): AnsiString;
function dep_004C3128(const S: AnsiString): AnsiString;
function dep_0040D1C0(const S: AnsiString): AnsiString;
function dep_00405A04(const Sub, S: AnsiString): Integer;
implementation
procedure TSL.V0; begin end; procedure TSL.V1; begin end; procedure TSL.V2; begin end;
function TSL.V3(I: Integer): AnsiString; begin Result := ''; end;
procedure TSL.V4; begin end;
function TSL.V5: Integer; begin Result := 0; end;
procedure TSL.V6; begin end; procedure TSL.V7; begin end; procedure TSL.V8; begin end; procedure TSL.V9; begin end;
procedure TSL.V10; begin end; procedure TSL.V11; begin end; procedure TSL.V12; begin end; procedure TSL.V13; begin end;
function TSL.V14(const S: AnsiString): Integer; begin Result := 0; end;
procedure TSL.V15; begin end; procedure TSL.V16; begin end; procedure TSL.V17; begin end; procedure TSL.V18; begin end;
procedure TSL.V19; begin end; procedure TSL.V20; begin end;
function TSL.V21(const S: AnsiString): Integer; begin Result := 0; end;
function dep_0040D0A4(const S: AnsiString): AnsiString; begin Result := ''; end;
function dep_0040BD3C(const S: AnsiString): AnsiString; begin Result := ''; end;
function dep_0040D1F8(const S: AnsiString): AnsiString; begin Result := ''; end;
function dep_004C3128(const S: AnsiString): AnsiString; begin Result := ''; end;
function dep_0040D1C0(const S: AnsiString): AnsiString; begin Result := ''; end;
function dep_00405A04(const Sub, S: AnsiString): Integer; begin Result := 0; end;
procedure TV00893180.sub_00893180(const Path: AnsiString; List: TSL);
var D, N, E, S, SN, SE, X: AnsiString; I: Integer;
begin
  D := dep_0040BD3C(dep_0040D0A4(Path));
  N := dep_0040BD3C(dep_0040D1F8(Path));
  E := dep_0040BD3C(dep_004C3128(Path));
  for I := 0 to F18.V5 - 1 do begin
    S := dep_0040BD3C(F18.V3(I));
    if dep_00405A04(D, S) = 1 then begin
      SN := dep_0040D1F8(S);
      SE := dep_004C3128(S);
      if ((N = '.*') or (N = SN)) and ((E = '*') or (E = SE)) then begin
        X := dep_0040D1C0(F18.V3(I));
        if List.V21(X) = -1 then List.V14(X);
      end;
    end;
  end;
end;
end.
