unit GB00818690;
interface
type
TA = class(TObject)
  procedure dep_00789650;
end;
TC0080CB40 = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: TA;
end;
TXB = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TObject;
  Pad1: array[0..$150-$5C-1] of Byte;
  F150: Boolean;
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
  procedure v54; virtual; abstract;
  procedure v58; virtual; abstract;
  procedure v5C; virtual; abstract;
  procedure v60; virtual; abstract;
  procedure v64; virtual; abstract; procedure
  v68; virtual; abstract;
  procedure v6C; virtual; abstract;
  procedure v70; virtual; abstract;
  procedure v74; virtual; abstract;
  procedure v78; virtual; abstract;
  procedure v7C; virtual; abstract;
  procedure v80; virtual; abstract;
  procedure v84; virtual; abstract;
  procedure v88; virtual; abstract;
  procedure v8C; virtual; abstract;
  procedure v90; virtual; abstract;
  procedure v94; virtual; abstract;
  procedure v98; virtual; abstract;
  procedure v9C; virtual; abstract;
  procedure vA0; virtual; abstract;
end;
TX = class(TXB)
  procedure vA0; override;
  procedure dep_00817F70;
  procedure sub_00818690(V: Boolean);
end;
implementation
procedure TA.dep_00789650; begin end;
procedure TX.dep_00817F70; begin end;
procedure TX.vA0; begin end;
procedure TX.sub_00818690(V: Boolean);
var O: TObject;
begin
  if V <> F150 then begin
    F150 := V;
    O := F58;
    if (O <> nil) and (O is TC0080CB40) and (TC0080CB40(O).FE8 <> nil) then
      TC0080CB40(O).FE8.dep_00789650;
    dep_00817F70;
    vA0;
  end;
end;
end.