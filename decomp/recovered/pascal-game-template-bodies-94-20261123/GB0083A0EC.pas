unit GB0083A0EC;
interface
type
TC004229D8 = class(TObject)
  procedure v0; virtual;
  procedure v4; virtual;
  procedure v8; virtual;
  procedure vC; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  function v1C: AnsiString; virtual;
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
  procedure v38; virtual;
  procedure v3C; virtual;
  procedure v40; virtual;
  procedure Clear; virtual;
end;
TS = class(TObject)
  procedure dep_008960F4(O: TObject; const N: AnsiString; X: Integer);
  function dep_00895F6C(var S: AnsiString; const N: AnsiString): Boolean;
  function dep_00896A8C(const N: AnsiString; X: Integer): Integer;
end;
TX = class(TObject)
  F4, F8: Integer;
  FC: AnsiString;
  F10: AnsiString;
  F14: TL;
  F18: Integer;
  function dep_0083959C(P: TS): Boolean;
  function sub_0083A0EC(P: TS): Boolean;
end;
implementation
procedure TC004229D8.v0; begin end;
procedure TC004229D8.v4; begin end;
procedure TC004229D8.v8; begin end;
procedure TC004229D8.vC; begin end;
procedure TC004229D8.v10; begin end;
procedure TC004229D8.v14; begin end;
procedure TC004229D8.v18; begin end;
function TC004229D8.v1C: AnsiString; begin end;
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
procedure TL.v38; begin end;
procedure TL.v3C; begin end;
procedure TL.v40; begin end;
procedure TL.Clear; begin end;
procedure TS.dep_008960F4(O: TObject; const N: AnsiString; X: Integer); begin end;
function TS.dep_00895F6C(var S: AnsiString; const N: AnsiString): Boolean; begin Result := False; end;
function TS.dep_00896A8C(const N: AnsiString; X: Integer): Integer; begin Result := 0; end;
function TX.dep_0083959C(P: TS): Boolean; begin Result := False; end;
function TX.sub_0083A0EC(P: TS): Boolean;
var RA: Boolean absolute Result; S: AnsiString; L: TC004229D8;
begin
  Result := False;
  if dep_0083959C(P) then begin
    F10 := '';
    F14.Clear;
    P.dep_008960F4(F14, 'Classification', 0);
    if P.dep_00895F6C(S, 'CategorieName') then FC := S;
    F18 := P.dep_00896A8C('StringTag', 0);
    L := TC004229D8.Create;
    P.dep_008960F4(L, 'Description', 0);
    F10 := L.v1C;
    L.Free;
    Result := True;
  end;
end;
end.
