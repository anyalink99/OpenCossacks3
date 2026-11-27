unit GB0089FCA8;
interface
type
TSub = class(TObject)
  F4: string;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  function V1C: string; virtual; abstract;
end;
TItem = class(TObject)
  F4: string;
  function dep_005200B4: Integer;
  function dep_0052008C(J: Integer): TSub;
  function dep_005200F0: Integer;
  function dep_005200C8(J: Integer): TSub;
  function dep_0051944C: Integer;
  function dep_00519424(J: Integer): TSub;
  function dep_0052012C: Integer;
  function dep_00520104(J: Integer): TSub;
end;
TL304 = class(TObject)
  F4, F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TItem;
end;
TEv = procedure(Sender: TObject) of object;
TStr = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  function V14: Integer; virtual; abstract;
  procedure w6; virtual; abstract;
  procedure w7; virtual; abstract;
  procedure w8; virtual; abstract;
  procedure w9; virtual; abstract;
  procedure V28(N: Integer); virtual; abstract;
  procedure dep_00426354;
  procedure dep_00426410;
end;
TEd = class(TObject)
  Pad0: array[0..$218-4-1] of Byte;
  F218: TEv;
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
  procedure v50; virtual; abstract;
  function Vcc: Integer; virtual; abstract;
  function Vd0: Integer; virtual; abstract;
  procedure u1; virtual; abstract;
  procedure Vd8(V: Integer); virtual; abstract;
  procedure Vdc(V: Integer); virtual; abstract;
  function dep_0048BB34: string;
  procedure dep_0048BB64(const S: string);
end;
TLB = class(TObject)
  Pad0: array[0..$218-4-1] of Byte;
  F218: TStr;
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
  procedure v50; virtual; abstract;
  procedure v51; virtual; abstract;
  procedure Vd0(I: Integer); virtual; abstract;
  procedure Vd4(const S: string; O: TObject); virtual; abstract;
  procedure Vd8; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$2F8-4-1] of Byte;
  F2F8: TLB;
  F2FC: Integer;
  F300: TEd;
  F304: TL304;
  procedure dep_0089FA6C(Sender: TObject);
  procedure sub_0089FCA8;
end;
function dep_0040C138(const S: string): string;
function dep_0040BD3C(const S: string): string;
implementation
function TItem.dep_005200B4: Integer; begin Result := 0; end;
function TItem.dep_0052008C(J: Integer): TSub; begin Result := nil; end;
function TItem.dep_005200F0: Integer; begin Result := 0; end;
function TItem.dep_005200C8(J: Integer): TSub; begin Result := nil; end;
function TItem.dep_0051944C: Integer; begin Result := 0; end;
function TItem.dep_00519424(J: Integer): TSub; begin Result := nil; end;
function TItem.dep_0052012C: Integer; begin Result := 0; end;
function TItem.dep_00520104(J: Integer): TSub; begin Result := nil; end;
function TL304.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure TStr.dep_00426354; begin end;
procedure TStr.dep_00426410; begin end;
function TEd.dep_0048BB34: string; begin end;
procedure TEd.dep_0048BB64(const S: string); begin end;
procedure TX.dep_0089FA6C(Sender: TObject); begin end;
function dep_0040C138(const S: string): string; begin end;
function dep_0040BD3C(const S: string): string; begin end;
procedure TX.sub_0089FCA8;
var SA: Pointer absolute Self; S: string; Idx: Integer; I: Integer; T: string; SS, SL: Integer; W, J: Integer; It: TItem;
begin
  F300.F218 := nil;
  W := 0;
  for I := 0 to F304.FC - 1 do
  begin
    W := W + F304.dep_0089DF30(I).dep_005200B4;
    W := W + F304.dep_0089DF30(I).dep_005200F0;
    W := W + F304.dep_0089DF30(I).dep_0051944C;
  end;
  T := F300.dep_0048BB34;
  SS := F300.Vcc;
  SL := F300.Vd0;
  F2F8.F218.V28(W);
  F2F8.F218.dep_00426354;
  F2F8.Vd8;
  Idx := -1;
  S := dep_0040BD3C(dep_0040C138(T));
  for I := 0 to F304.FC - 1 do
  begin
    It := F304.dep_0089DF30(I);
    F2F8.Vd4('---- ' + It.F4 + ' ----', nil);
    F2F8.Vd4('---- Function ----', nil);
    for J := 0 to It.dep_005200B4 - 1 do
    begin
      if S <> '' then
      begin
        if Pos(S, dep_0040BD3C(It.dep_0052008C(J).F4)) <= 0 then Continue;
        if Idx = -1 then Idx := F2F8.F218.V14;
      end;
      F2F8.Vd4(It.dep_0052008C(J).V1C, It.dep_0052008C(J));
    end;
    F2F8.Vd4('---- Constants ----', nil);
    for J := 0 to It.dep_005200F0 - 1 do
    begin
      if S <> '' then
      begin
        if Pos(S, dep_0040BD3C(It.dep_005200C8(J).F4)) <= 0 then Continue;
        if Idx = -1 then Idx := F2F8.F218.V14;
      end;
      F2F8.Vd4(It.dep_005200C8(J).V1C, It.dep_005200C8(J));
    end;
    F2F8.Vd4('---- Variables ----', nil);
    for J := 0 to It.dep_0051944C - 1 do
    begin
      if S <> '' then
      begin
        if Pos(S, dep_0040BD3C(It.dep_00519424(J).F4)) <= 0 then Continue;
        if Idx = -1 then Idx := F2F8.F218.V14;
      end;
      F2F8.Vd4(It.dep_00519424(J).V1C, It.dep_00519424(J));
    end;
    F2F8.Vd4('---- Types ----', nil);
    for J := 0 to It.dep_0052012C - 1 do
    begin
      if S <> '' then
      begin
        if Pos(S, dep_0040BD3C(It.dep_00520104(J).F4)) <= 0 then Continue;
        if Idx = -1 then Idx := F2F8.F218.V14;
      end;
      F2F8.Vd4(It.dep_00520104(J).V1C, It.dep_00520104(J));
    end;
  end;
  F2F8.Vd0(Idx);
  F300.dep_0048BB64(T);
  F300.Vdc(SL);
  F300.Vd8(SS);
  F2F8.F218.dep_00426410;
  F300.F218 := dep_0089FA6C;
end;
end.
