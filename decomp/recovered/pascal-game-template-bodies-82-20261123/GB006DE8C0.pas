unit GB006DE8C0;
interface
type
TV = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v21; virtual; abstract;
  procedure v22; virtual; abstract;
  procedure v23; virtual; abstract;
  procedure V60(const S: AnsiString; var A, B, C, D: Integer); virtual; abstract;
end;
procedure dep_0062404C(O: TV);
procedure sub_006DE8C0(O: TV; var A, B, C: Integer); stdcall;
implementation
procedure dep_0062404C(O: TV); begin end;
procedure sub_006DE8C0(O: TV; var A, B, C: Integer); stdcall;
var L: Integer;
begin
  if O <> nil then begin
    dep_0062404C(O);
    O.V60('Direction', A, B, C, L);
  end else begin
    A := 0;
    B := 0;
    C := 0;
  end;
end;
end.
