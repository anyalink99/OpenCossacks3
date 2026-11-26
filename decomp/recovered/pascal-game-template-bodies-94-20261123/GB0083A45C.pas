unit GB0083A45C;
interface
type
TRd = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  function Read(var Buf; Count: Integer): Integer; virtual;
  function dep_00846A44: AnsiString;
end;
TS = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  function Add(const S: AnsiString): Integer; virtual;
  procedure w0; virtual;
  procedure w1; virtual;
  procedure Clear; virtual;
end;
TX = class(TObject)
  F4: Integer; F8: Integer;
  FC: AnsiString;
  F10: AnsiString;
  F14: TS;
  F18: Integer;
  procedure dep_008394B8(P: TRd);
  procedure sub_0083A45C(P: TRd);
end;
implementation
procedure TRd.v0; begin end;
procedure TRd.v1; begin end;
procedure TRd.v2; begin end;
function TRd.Read(var Buf; Count: Integer): Integer; begin Result := 0; end;
function TRd.dep_00846A44: AnsiString; begin end;
procedure TS.v0; begin end;
procedure TS.v1; begin end;
procedure TS.v2; begin end;
procedure TS.v3; begin end;
procedure TS.v4; begin end;
procedure TS.v5; begin end;
procedure TS.v6; begin end;
procedure TS.v7; begin end;
procedure TS.v8; begin end;
procedure TS.v9; begin end;
procedure TS.v10; begin end;
procedure TS.v11; begin end;
procedure TS.v12; begin end;
procedure TS.v13; begin end;
procedure TS.w0; begin end;
procedure TS.w1; begin end;
function TS.Add(const S: AnsiString): Integer; begin Result := 0; end;
procedure TS.Clear; begin end;
procedure TX.dep_008394B8(P: TRd); begin end;
procedure TX.sub_0083A45C(P: TRd);
var N: Integer; L: AnsiString; I: Integer;
begin
  if P <> nil then begin
    dep_008394B8(P);
    FC := P.dep_00846A44;
    F10 := P.dep_00846A44;
    P.Read(F18, 4);
    F14.Clear;
    P.Read(N, 4);
    for I := 0 to N - 1 do begin
      L := P.dep_00846A44;
      F14.Add(L);
    end;
  end;
end;
end.
