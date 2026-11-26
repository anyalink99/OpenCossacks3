unit GB004D2768;
interface
type
TX = class;
TS = class(TObject)
  procedure dep_004CFE34(X: TX);
end;
TV = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TS;
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; procedure v0C; virtual; abstract; procedure v10; virtual; abstract; procedure v14; virtual; abstract; procedure v18; virtual; abstract; procedure v1C; virtual; abstract; procedure v20; virtual; abstract; procedure v24; virtual; abstract; procedure v28; virtual; abstract; procedure v2C; virtual; abstract; procedure v30; virtual; abstract; procedure v34; virtual; abstract; procedure v38; virtual; abstract; procedure v3C; virtual; abstract; procedure v40; virtual; abstract; procedure v44; virtual; abstract; procedure v48; virtual; abstract; procedure v4C; virtual; abstract; procedure v50; virtual; abstract; procedure v54; virtual; abstract; procedure v58; virtual; abstract; procedure v5C; virtual; abstract; procedure v60; virtual; abstract; procedure v64; virtual; abstract; procedure v68; virtual; abstract; procedure v6C; virtual; abstract; procedure v70; virtual; abstract; procedure v74; virtual; abstract; procedure v78; virtual; abstract; procedure v7C; virtual; abstract; procedure v80; virtual; abstract; procedure v84; virtual; abstract; procedure v88; virtual; abstract; procedure v8C; virtual; abstract; procedure v90; virtual; abstract; procedure v94; virtual; abstract; procedure v98; virtual; abstract; procedure v9C; virtual; abstract; procedure vA0; virtual; abstract; procedure vA4; virtual; abstract;
  procedure vA8; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$13C-5] of Byte;
  F13C: TV;
  procedure sub_004D2768(V: TV);
end;
implementation
procedure TS.dep_004CFE34(X: TX); begin end;
procedure TX.sub_004D2768(V: TV);
var
  T: TV;
begin T := T; T := T; T := T; T := T;
  if V <> F13C then begin
    if F13C <> nil then begin
      if F13C.F5C <> nil then
        F13C.F5C.dep_004CFE34(Self);
      F13C := nil;
    end;
    if (V <> nil) and (V.F5C <> nil) then begin
      T := V;
      F13C := T;
      T.vA8;
    end;
  end;
end;
end.
