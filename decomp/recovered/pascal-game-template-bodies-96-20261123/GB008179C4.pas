unit GB008179C4;
interface
type
TG = record
  Pad: array[0..$8D-1] of Byte; F8D: Byte;
end;
PG = ^TG;
TP = record Pad: array[0..$64-1] of Byte; F64: PG; end;
TB = class
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v21; virtual; abstract;
  procedure v22; virtual; abstract;
  procedure v23; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v25; virtual; abstract;
  procedure v26; virtual; abstract;
  procedure v27; virtual; abstract;
  procedure v28; virtual; abstract;
  procedure v29; virtual; abstract;
  procedure v30; virtual; abstract;
  procedure v31; virtual; abstract;
  procedure v32; virtual; abstract;
  procedure v33; virtual; abstract;
  procedure v34; virtual; abstract;
  procedure v35; virtual; abstract;  procedure V36(const P: TP); virtual; abstract;
  procedure sub_008179C4(const P: TP; B: Boolean; B2: Boolean); virtual;
end;
TX = class(TB)
  Pad: array[0..$14C-5] of Byte;
  F14C: Integer;
  Pad2: array[0..$183-$150-1] of Byte;
  F183: Boolean;
  function dep_0081364C: Boolean;
  procedure sub_008179C4(const P: TP; B: Boolean; B2: Boolean); override;
end;
procedure dep_0088F088(const G: TG; A: Byte);
procedure dep_0088F040(const G: TG; A: Byte);
var dep_008FC6B8: ^Boolean;
implementation
procedure dep_0088F088(const G: TG; A: Byte); begin end;
procedure dep_0088F040(const G: TG; A: Byte); begin end;
function TX.dep_0081364C: Boolean; begin Result := False; end;
procedure TB.sub_008179C4(const P: TP; B: Boolean; B2: Boolean); begin end;
procedure TX.sub_008179C4(const P: TP; B: Boolean; B2: Boolean);
var Flag: Boolean; 
begin
  F14C := 0;
  if dep_008FC6B8^ then begin
    if F183 then begin
      Flag := (P.F64.F8D and 1) <> 0;
      if Flag then dep_0088F088(P.F64^, 8);
    end;
    if not dep_0081364C then inherited sub_008179C4(P, B, B2)
    else if B then V36(P);
    if F183 and Flag then dep_0088F040(P.F64^, 8);
  end;
end;
end.
