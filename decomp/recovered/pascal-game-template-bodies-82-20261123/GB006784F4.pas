unit GB006784F4;
interface
type
TQ = class;
TL = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; procedure v0C; virtual; abstract; procedure v10; virtual; abstract; procedure v14; virtual; abstract; procedure v18; virtual; abstract; procedure v1C; virtual; abstract; procedure v20; virtual; abstract; procedure v24; virtual; abstract; procedure v28; virtual; abstract; procedure v2C; virtual; abstract; procedure v30; virtual; abstract; procedure v34; virtual; abstract; procedure v38; virtual; abstract; procedure v3C; virtual; abstract; procedure v40; virtual; abstract; procedure v44; virtual; abstract; procedure v48; virtual; abstract; procedure v4C; virtual; abstract; procedure v50; virtual; abstract; procedure v54; virtual; abstract; procedure v58; virtual; abstract; procedure v5C; virtual; abstract; procedure v60; virtual; abstract; procedure v64; virtual; abstract; procedure v68; virtual; abstract; procedure v6C; virtual; abstract; procedure v70; virtual; abstract; procedure v74; virtual; abstract; procedure v78; virtual; abstract;
  procedure v7C(I: Integer; O: TQ); virtual; abstract;
  function dep_004C9D90: Integer;
end;
TQ = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TL;
end;
TG = class(TObject)
  function dep_007061C8(A: Integer): TQ;
end;
function dep_00705944: TG;
procedure sub_006784F4(A, B: Integer); stdcall;
implementation
function TL.dep_004C9D90: Integer; begin Result := 0; end;
function TG.dep_007061C8(A: Integer): TQ; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_006784F4(A, B: Integer); stdcall;
var O: TQ; I: Integer;
begin
  O := dep_00705944.dep_007061C8(A);
  if (O <> nil) and (O.F58 <> nil) then begin
    I := B;
    if I < 0 then I := 0;
    if I >= O.F58.dep_004C9D90 then I := O.F58.dep_004C9D90 - 1;
    O.F58.v7C(I, O);
  end;
end;
end.
