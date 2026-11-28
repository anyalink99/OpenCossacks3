unit GB007D5D24;
interface
type
TY = class(TObject)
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
  procedure v17(P: Pointer); virtual; abstract;
end;
TX = class(TObject)
  Pad4: array[0..$4-1] of Byte;
  F: TY;
  procedure M(P: Pointer);
end;
implementation
procedure TX.M(P: Pointer);
begin
  repeat
  F.v17(P);
  until True;
end;
end.
