unit GB004A1974;
interface
type
TX = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; procedure v0C; virtual; abstract; procedure v10; virtual; abstract; procedure v14; virtual; abstract; procedure v18; virtual; abstract; procedure v1C; virtual; abstract; procedure v20; virtual; abstract;
  procedure v24(A, B, C: Integer); virtual; abstract;
  constructor Create;
end;
implementation
constructor TX.Create;
begin
  v24(0, 0, 0);
end;
end.
