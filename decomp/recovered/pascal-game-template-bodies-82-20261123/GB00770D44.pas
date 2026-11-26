unit GB00770D44;
interface
type
TV = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; procedure v0C; virtual; abstract; procedure v10; virtual; abstract; procedure v14; virtual; abstract; procedure v18; virtual; abstract; procedure v1C; virtual; abstract; procedure v20; virtual; abstract; procedure v24; virtual; abstract; procedure v28; virtual; abstract; procedure v2C; virtual; abstract; procedure v30; virtual; abstract; procedure v34; virtual; abstract;
  procedure v38(P: Pointer); virtual; abstract;
  procedure v3C; virtual; abstract; procedure v40; virtual; abstract; procedure v44; virtual; abstract;
  procedure v48; virtual; abstract; procedure v4C; virtual; abstract; procedure v50; virtual; abstract;
  function v54(P: Pointer): Integer; virtual; abstract;
  procedure v58; virtual; abstract; procedure v5C; virtual; abstract;
  procedure v60(A: Integer; P: Pointer); virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$388-5] of Byte;
  F388: TV;
  procedure sub_00770D44(P: Pointer; B: Boolean; C: Boolean);
end;
implementation
procedure TX.sub_00770D44(P: Pointer; B: Boolean; C: Boolean);
begin
  if (B and (F388.v54(P) < 0)) or not B then
    if C then
      F388.v60(0, P)
    else
      F388.v38(P);
end;
end.
