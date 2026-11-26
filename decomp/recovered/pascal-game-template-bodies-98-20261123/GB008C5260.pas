unit GB008C5260;
interface
type
TS2 = class
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  function V7: AnsiString; virtual; abstract;
end;
TH = class
  Pad: array[0..$20-5] of Byte; F20: TS2;
  function dep_00864A80: Integer;
  function dep_00864A3C: Integer;
  procedure dep_00864AC4(A: Integer);
end;
TSL = class
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  function V3(I: Integer): AnsiString; virtual; abstract;
  procedure v4; virtual; abstract;
  function V5: Integer; virtual; abstract;
end;
TG = class
  Pad: array[0..$44-5] of Byte;
  F44: TSL;
  F48: Boolean;
  F49: Boolean;
  Pad2: array[0..$94-$4A-1] of Byte;
  F94: Integer;
  function dep_00705CA0: TH;
  procedure dep_00709724(const S: AnsiString);
  procedure dep_00709000(A, B, C, D: Integer);
end;
TI2 = class
  Pad4: Integer;
  F8: AnsiString;
  Pad: array[0..$24-$C-1] of Byte;
  F24: Integer;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure V8; virtual; abstract;
end;
TI = class F4: TI2; end;
TSO = class
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  function V6(I: Integer): TI; virtual; abstract;
end;
TLB = class
  Pad: array[0..$218-5] of Byte; Items: TSO;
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
  procedure v35; virtual; abstract;
  procedure v36; virtual; abstract;
  procedure v37; virtual; abstract;
  procedure v38; virtual; abstract;
  procedure v39; virtual; abstract;
  procedure v40; virtual; abstract;
  procedure v41; virtual; abstract;
  procedure v42; virtual; abstract;
  procedure v43; virtual; abstract;
  procedure v44; virtual; abstract;
  procedure v45; virtual; abstract;
  procedure v46; virtual; abstract;
  procedure v47; virtual; abstract;
  procedure v48; virtual; abstract;
  procedure v49; virtual; abstract;
  function V50: Integer; virtual; abstract;
end;
TM = class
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
  procedure v35; virtual; abstract;
  procedure v36; virtual; abstract;
  procedure v37; virtual; abstract;
  procedure v38; virtual; abstract;
  procedure v39; virtual; abstract;
  procedure v40; virtual; abstract;
  procedure v41; virtual; abstract;
  procedure v42; virtual; abstract;
  procedure v43; virtual; abstract;
  procedure v44; virtual; abstract;
  procedure v45; virtual; abstract;
  procedure v46; virtual; abstract;
  procedure v47; virtual; abstract;
  procedure v48; virtual; abstract;
  procedure v49; virtual; abstract;
  function V50: Integer; virtual; abstract;
  procedure v51; virtual; abstract;
  procedure V52(I: Integer); virtual; abstract;
  procedure V53(const S: AnsiString; B: Integer); virtual; abstract;
  procedure V54; virtual; abstract;
end;
TBB = class procedure dep_0048BB64(A: Integer); end;
TAIXEditor = class
  Pad: array[0..$80-5] of Byte;
  F80: Integer;
  Pad2: array[0..$3B4-$84-1] of Byte;
  F3B4: TM;
  Pad3: Integer;
  F3BC: TBB;
  Pad4: array[0..$3CC-$3C0-1] of Byte;
  F3CC: TLB;
  Pad5: array[0..$4EC-$3D0-1] of Byte;
  F4EC: Byte;
  procedure dep_008C5900(M: TM);
  procedure CompileScriptAllMenuItemClick(Sender: TObject);
end;
function dep_00705944: TG;
procedure dep_00440B90(const S: AnsiString);
implementation
function TH.dep_00864A80: Integer; begin Result := 0; end;
function TH.dep_00864A3C: Integer; begin Result := 0; end;
procedure TH.dep_00864AC4(A: Integer); begin end;
function TG.dep_00705CA0: TH; begin Result := nil; end;
procedure TG.dep_00709724(const S: AnsiString); begin end;
procedure TG.dep_00709000(A, B, C, D: Integer); begin end;
procedure TBB.dep_0048BB64(A: Integer); begin end;
procedure TAIXEditor.dep_008C5900(M: TM); begin end;
function dep_00705944: TG; begin Result := nil; end;
procedure dep_00440B90(const S: AnsiString); begin end;
procedure TAIXEditor.CompileScriptAllMenuItemClick(Sender: TObject);
var Save: Boolean; I, J: Integer; Item: TI;
begin
  F3B4.V54;
  F3BC.dep_0048BB64(F80);
  for I := 0 to F3CC.V50 - 1 do begin
    Item := F3CC.Items.V6(I);
    if F4EC = 1 then begin
      Save := dep_00705944.F49;
      dep_00705944.F49 := True;
    end;
    try
      Item.F4.V8;
    except
    end;
    if F4EC = 1 then dep_00705944.F49 := Save;
    if (Item.F4.F24 <> 0) and dep_00705944.F48 then
      for J := 0 to dep_00705944.F44.V5 - 1 do
        F3B4.V53('state : [' + Item.F4.F8 + '] ' + dep_00705944.F44.V3(J), 1);
  end;
  if F3B4.V50 = 0 then begin
    if (F4EC = 1) and (dep_00705944.dep_00705CA0 <> nil) then begin
      dep_00705944.dep_00709724(dep_00705944.dep_00705CA0.F20.V7);
      dep_00705944.dep_00709000(0, 0, dep_00705944.dep_00705CA0.dep_00864A80, dep_00705944.dep_00705CA0.dep_00864A3C);
      dep_00705944.dep_00705CA0.dep_00864AC4(dep_00705944.F94);
    end;
    dep_00440B90('Compiled.');
  end else begin
    F3B4.V52(0);
    dep_008C5900(F3B4);
  end;
end;
end.
