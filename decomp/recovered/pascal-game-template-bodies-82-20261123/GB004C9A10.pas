unit GB004C9A10;
interface
type
TX = class;
TXArr = array[0..1023] of TX;
TL = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: ^TXArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TL;
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; procedure v0C; virtual; abstract; procedure v10; virtual; abstract; procedure v14; virtual; abstract; procedure v18; virtual; abstract; procedure v1C; virtual; abstract; procedure v20; virtual; abstract; procedure v24; virtual; abstract; procedure v28; virtual; abstract; procedure v2C; virtual; abstract; procedure v30; virtual; abstract; procedure v34; virtual; abstract; procedure v38; virtual; abstract; procedure v3C; virtual; abstract; procedure v40; virtual; abstract; procedure v44; virtual; abstract; procedure v48; virtual; abstract; procedure v4C; virtual; abstract; procedure v50; virtual; abstract; procedure v54; virtual; abstract; procedure v58; virtual; abstract; procedure v5C; virtual; abstract; procedure v60; virtual; abstract; procedure v64; virtual; abstract; procedure v68; virtual; abstract; procedure v6C; virtual; abstract; procedure v70; virtual; abstract; procedure v74; virtual; abstract; procedure v78; virtual; abstract; procedure v7C; virtual; abstract;
  procedure v80(E: TX; B: Boolean); virtual; abstract;
  procedure sub_004C9A10;
end;
TC004C8384 = class(TX)
end;
implementation
procedure TX.sub_004C9A10;
var I: Integer; E: TX;
begin
  I := 0;
  if F60 <> nil then
    while I < F60.FC do begin
      E := F60.F8^[I];
      E.sub_004C9A10;
      if E is TC004C8384 then begin
        v80(E, True);
        E.Free;
      end else
        Inc(I);
    end;
end;
end.
