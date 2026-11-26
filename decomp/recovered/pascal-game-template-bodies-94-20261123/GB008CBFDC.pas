unit GB008CBFDC;
interface
type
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
  procedure v14; virtual;
  procedure AddObject(const S: AnsiString; O: TObject); virtual;
  procedure w0; virtual;
  procedure w1; virtual;
  procedure w2; virtual;
  procedure w3; virtual;
  procedure w4; virtual;
  function IndexOf(const S: AnsiString): Integer; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$3B4-5] of Byte;
  F3B4: TS;
  function dep_008CB514: Boolean;
  procedure dep_008CAA5C;
  procedure sub_008CBFDC(Sender: TObject);
end;
function dep_00440ED0(const C, P, D: AnsiString): AnsiString;
implementation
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
procedure TS.v14; begin end;
procedure TS.w0; begin end;
procedure TS.w1; begin end;
procedure TS.w2; begin end;
procedure TS.w3; begin end;
procedure TS.w4; begin end;
procedure TS.AddObject(const S: AnsiString; O: TObject); begin end;
function TS.IndexOf(const S: AnsiString): Integer; begin Result := 0; end;
function TX.dep_008CB514: Boolean; begin Result := False; end;
procedure TX.dep_008CAA5C; begin end;
function dep_00440ED0(const C, P, D: AnsiString): AnsiString; begin end;
procedure TX.sub_008CBFDC(Sender: TObject);
var S: AnsiString;
begin
  if not dep_008CB514 then begin
    S := dep_00440ED0('Add new watch variable', 'Name', S);
    if F3B4.IndexOf(S) = -1 then F3B4.AddObject(S, nil);
    dep_008CAA5C;
  end;
end;
end.
