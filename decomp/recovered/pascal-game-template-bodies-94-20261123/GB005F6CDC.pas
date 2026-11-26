unit GB005F6CDC;
interface
type
TS = set of 0..7;
TQ = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; procedure v0C; virtual; abstract; procedure v10; virtual; abstract; procedure v14; virtual; abstract; procedure v18; virtual; abstract; procedure v1C; virtual; abstract; procedure v20; virtual; abstract; procedure v24; virtual; abstract; procedure v28; virtual; abstract; procedure v2C; virtual; abstract; procedure v30; virtual; abstract; procedure v34; virtual; abstract; procedure v38; virtual; abstract; procedure v3C; virtual; abstract; procedure v40; virtual; abstract; procedure v44; virtual; abstract; procedure v48; virtual; abstract; procedure v4C; virtual; abstract; procedure v50; virtual; abstract; procedure v54; virtual; abstract; procedure v58; virtual; abstract; procedure v5C; virtual; abstract; procedure v60; virtual; abstract; procedure v64; virtual; abstract; procedure v68; virtual; abstract; procedure v6C; virtual; abstract; procedure v70; virtual; abstract; procedure v74; virtual; abstract; procedure v78; virtual; abstract; procedure v7C; virtual; abstract; procedure v80; virtual; abstract; procedure v84; virtual; abstract; procedure v88; virtual; abstract; procedure v8C; virtual; abstract; procedure v90; virtual; abstract; procedure v94; virtual; abstract; procedure v98; virtual; abstract; procedure v9C; virtual; abstract; procedure vA0; virtual; abstract; procedure vA4; virtual; abstract; procedure vA8; virtual; abstract; procedure vAC; virtual; abstract; procedure vB0; virtual; abstract; procedure vB4; virtual; abstract; procedure vB8; virtual; abstract; procedure vBC; virtual; abstract; procedure vC0; virtual; abstract; procedure vC4; virtual; abstract; procedure vC8; virtual; abstract; procedure vCC; virtual; abstract; procedure vD0; virtual; abstract; procedure vD4; virtual; abstract; procedure vD8; virtual; abstract; 
  function vDC(P: Pointer; B: TS): Integer; virtual; abstract;
end;
TX = class(TObject)
  function dep_005F6D94: TQ;
  function sub_005F6CDC(P: Pointer; B: TS): Integer;
end;
implementation
function TX.dep_005F6D94: TQ; begin Result := nil; end;
function TX.sub_005F6CDC(P: Pointer; B: TS): Integer;
begin
  P := P;
  Result := dep_005F6D94.vDC(P, B);
end;
end.
