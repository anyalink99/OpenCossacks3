unit GB00844E9C;
interface
type
TS = class(TObject)
  procedure v0; virtual;
  procedure v4; virtual;
  procedure v8; virtual;
  function Read(var Buf; Count: Integer): Integer; virtual;
end;
TL = class(TObject)
  procedure v0; virtual;
  procedure v4; virtual;
  procedure v8; virtual;
  procedure vC; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  procedure v1C; virtual;
  procedure v20; virtual;
  procedure v24; virtual;
  procedure v28; virtual;
  procedure v2C; virtual;
  procedure v30; virtual;
  procedure v34; virtual;
  function Add(const S: AnsiString): Integer; virtual;
  procedure v3C; virtual;
  procedure v40; virtual;
  procedure Clear; virtual;
end;
TX = class(TObject)
  F4, F8: Integer;
  FC: Byte;
  F10: AnsiString;
  F14: Byte;
  F18: TL;
  procedure dep_008394B8(P: TS);
  procedure sub_00844E9C(P: TS);
end;
function dep_00846A44(P: TS): AnsiString;
implementation
procedure TS.v0; begin end;
procedure TS.v4; begin end;
procedure TS.v8; begin end;
function TS.Read(var Buf; Count: Integer): Integer; begin Result := 0; end;
procedure TL.v0; begin end;
procedure TL.v4; begin end;
procedure TL.v8; begin end;
procedure TL.vC; begin end;
procedure TL.v10; begin end;
procedure TL.v14; begin end;
procedure TL.v18; begin end;
procedure TL.v1C; begin end;
procedure TL.v20; begin end;
procedure TL.v24; begin end;
procedure TL.v28; begin end;
procedure TL.v2C; begin end;
procedure TL.v30; begin end;
procedure TL.v34; begin end;
function TL.Add(const S: AnsiString): Integer; begin Result := 0; end;
procedure TL.v3C; begin end;
procedure TL.v40; begin end;
procedure TL.Clear; begin end;
procedure TX.dep_008394B8(P: TS); begin end;
function dep_00846A44(P: TS): AnsiString; begin end;
procedure TX.sub_00844E9C(P: TS);
var N: Integer; S: AnsiString; I: Integer;
begin
  if P <> nil then begin
    dep_008394B8(P);
    P.Read(FC, 1);
    F10 := dep_00846A44(P);
    P.Read(F14, 1);
    F18.Clear;
    P.Read(N, 4);
    for I := 0 to N - 1 do
    begin
      S := dep_00846A44(P);
      F18.Add(S);
    end;
  end;
end;
end.
