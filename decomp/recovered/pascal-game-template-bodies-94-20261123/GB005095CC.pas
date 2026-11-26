unit GB005095CC;
interface
type
TQ = class(TObject)
  F4: Integer;
  F8: AnsiString;
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; 
  constructor Create(AOwner: TObject); virtual; abstract;
  procedure w10; virtual; abstract; procedure w14; virtual; abstract; procedure w18; virtual; abstract; procedure w1C; virtual; abstract; procedure w20; virtual; abstract; procedure w24; virtual; abstract; 
  procedure v28(X: Integer); virtual; abstract;
end;
TQC = class of TQ;
TF = class(TObject)
  function dep_004F722C(const P: AnsiString): TQC;
end;
TX = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; procedure v0C; virtual; abstract; procedure v10; virtual; abstract; procedure v14; virtual; abstract; procedure v18; virtual; abstract; procedure v1C; virtual; abstract; procedure v20; virtual; abstract; procedure v24; virtual; abstract; procedure v28; virtual; abstract; procedure v2C; virtual; abstract; procedure v30; virtual; abstract; procedure v34; virtual; abstract; procedure v38; virtual; abstract; procedure v3C; virtual; abstract; procedure v40; virtual; abstract; procedure v44; virtual; abstract; procedure v48; virtual; abstract; procedure v4C; virtual; abstract; procedure v50; virtual; abstract; procedure v54; virtual; abstract; procedure v58; virtual; abstract; procedure v5C; virtual; abstract; procedure v60; virtual; abstract; procedure v64; virtual; abstract; procedure v68; virtual; abstract; procedure v6C; virtual; abstract; procedure v70; virtual; abstract; procedure v74; virtual; abstract; procedure v78; virtual; abstract; procedure v7C; virtual; abstract; procedure v80; virtual; abstract; procedure v84; virtual; abstract; procedure v88; virtual; abstract; procedure v8C; virtual; abstract; procedure v90; virtual; abstract; procedure v94; virtual; abstract; procedure v98; virtual; abstract; procedure v9C; virtual; abstract; procedure vA0; virtual; abstract; procedure vA4; virtual; abstract; procedure vA8; virtual; abstract; procedure vAC; virtual; abstract; 
  procedure vB0(L: TQ); virtual; abstract;
  procedure sub_005095CC(const P: AnsiString; X: Integer);
end;
function dep_004F7094: TF;
implementation
function dep_004F7094: TF; begin Result := nil; end;
function TF.dep_004F722C(const P: AnsiString): TQC; begin Result := nil; end;
procedure TX.sub_005095CC(const P: AnsiString; X: Integer);
var L: TQ;
begin
  if P <> '' then begin
    L := dep_004F7094.dep_004F722C(P).Create(Self);
    try
      L.F8 := P;
      vB0(L);
      L.v28(X);
    finally
      L.Free;
    end;
  end;
end;
end.
