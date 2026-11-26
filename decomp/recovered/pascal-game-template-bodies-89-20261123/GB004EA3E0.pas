unit GB004EA3E0;
//SYM TX.SetWidth
interface
type
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Integer;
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
  procedure v34; virtual; abstract;
  procedure SetWidth(V: Integer);
end;
implementation
procedure TX.SetWidth(V: Integer);
begin
  if V <> F2C then begin
    F2C := V;
    if F2C < 1 then F2C := 1;
    v34;
  end;
end;
end.
