unit GB0088F040;
interface
type
TS = set of 0..31;
TO1 = class(TObject)
  procedure v00; virtual; abstract;
  procedure v04; virtual; abstract;
  procedure v08; virtual; abstract;
  procedure v0C; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v1C; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v28; virtual; abstract;
  procedure v2C; virtual; abstract;
  procedure v30; virtual; abstract;
  procedure v34; virtual; abstract;
  procedure v38; virtual; abstract;
  procedure v3C; virtual; abstract;
  procedure v40; virtual; abstract;
  procedure v44; virtual; abstract;
  procedure v48; virtual; abstract;
  procedure v4C; virtual; abstract;
  procedure v50; virtual; abstract;
  procedure v54(P: Byte); virtual; abstract;
  procedure v58(P: Byte); virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: TS;
  Pad1: array[0..$E4-$90-1] of Byte;
  FE4: Integer;
  FE8: array[1..8] of TO1;
  procedure sub_0088F040(P: Byte);
end;
procedure dep_004AFB8C(Cap: Cardinal); stdcall;
var dep_008FB0DC: array[Byte] of Cardinal;
implementation
procedure dep_004AFB8C(Cap: Cardinal); stdcall; begin end;
procedure TX.sub_0088F040(P: Byte);
var N: Integer;
begin
  repeat
  Include(F8C, P);
  until True;
  N := FE4;
  repeat
    if N > 0 then FE8[N].v54(P)
    else dep_004AFB8C(dep_008FB0DC[P]);
  until True;
end;
end.
