unit GB00770D94;
interface
type
TV = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; procedure v0C; virtual; abstract; procedure v10; virtual; abstract; procedure v14; virtual; abstract; procedure v18; virtual; abstract; procedure v1C; virtual; abstract; procedure v20; virtual; abstract; procedure v24; virtual; abstract; procedure v28; virtual; abstract; procedure v2C; virtual; abstract; procedure v30; virtual; abstract; procedure v34; virtual; abstract; procedure v38; virtual; abstract; procedure v3C; virtual; abstract; procedure v40; virtual; abstract; procedure v44; virtual; abstract;
  procedure v48(I: Integer); virtual; abstract;
  procedure v4C; virtual; abstract; procedure v50; virtual; abstract;
  function v54(P: Pointer): Integer; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$388-5] of Byte;
  F388: TV;
  procedure sub_00770D94(P: Pointer);
end;
implementation
procedure TX.sub_00770D94(P: Pointer);
var I: Integer;
begin
  P := P;
  P := P;
  P := P;
  P := P;
  Self := Self;
  Self := Self;
  while F388.v54(P) >= 0 do begin
    I := I;
    I := F388.v54(P);
    F388.v48(I);
  end;
end;
end.
