unit GB0055385C;
interface
type
T64 = record
  Pad0: array[0..$8E-1] of Byte;
  F8E: Byte;
end;
P64 = ^T64;
TP = class;
T18 = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: Byte;
end;
T48 = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: T18;
end;
TP = class(TObject)
  Pad0: array[0..$48-$4-1] of Byte;
  F48: T48;
  Pad1: array[0..$64-$4C-1] of Byte;
  F64: P64;
  Pad2: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TR = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  Pad1: array[0..$148-$10-1] of Byte;
  F148: Boolean;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v14; virtual;
  procedure v15; virtual;
  procedure v16; virtual;
  procedure v17; virtual;
  procedure v18; virtual;
  procedure v19; virtual;
  procedure v20; virtual;
  procedure v21; virtual;
  procedure v22; virtual;
  procedure v23; virtual;
  procedure v24; virtual;
  procedure v25; virtual;
  procedure v26; virtual;
  procedure v27; virtual;
  procedure v28; virtual;
  procedure v29; virtual;
  procedure v30; virtual;
  procedure v31; virtual;
  procedure v32; virtual;
  procedure v33; virtual;
  procedure v34; virtual;
  procedure v35; virtual;
  procedure v36; virtual;
  procedure v37; virtual;
  procedure v38; virtual;
  procedure v39; virtual;
  procedure v40; virtual;
  procedure v41; virtual;
  procedure v42; virtual;
  procedure v43; virtual;
  procedure v44; virtual;
  procedure v45; virtual;
  procedure v46; virtual;
  function vBC: TR; virtual;
  procedure dep_00553610(P: TP);
  procedure sub_0055385C(P: TP);
end;
procedure dep_0088F148(var G: T64; A: Byte);
procedure dep_0088F0F0(var G: T64; A: Byte);
procedure dep_004EF468(R: T18; P: TP);
implementation
procedure TX.v0; begin end;
procedure TX.v1; begin end;
procedure TX.v2; begin end;
procedure TX.v3; begin end;
procedure TX.v4; begin end;
procedure TX.v5; begin end;
procedure TX.v6; begin end;
procedure TX.v7; begin end;
procedure TX.v8; begin end;
procedure TX.v9; begin end;
procedure TX.v10; begin end;
procedure TX.v11; begin end;
procedure TX.v12; begin end;
procedure TX.v13; begin end;
procedure TX.v14; begin end;
procedure TX.v15; begin end;
procedure TX.v16; begin end;
procedure TX.v17; begin end;
procedure TX.v18; begin end;
procedure TX.v19; begin end;
procedure TX.v20; begin end;
procedure TX.v21; begin end;
procedure TX.v22; begin end;
procedure TX.v23; begin end;
procedure TX.v24; begin end;
procedure TX.v25; begin end;
procedure TX.v26; begin end;
procedure TX.v27; begin end;
procedure TX.v28; begin end;
procedure TX.v29; begin end;
procedure TX.v30; begin end;
procedure TX.v31; begin end;
procedure TX.v32; begin end;
procedure TX.v33; begin end;
procedure TX.v34; begin end;
procedure TX.v35; begin end;
procedure TX.v36; begin end;
procedure TX.v37; begin end;
procedure TX.v38; begin end;
procedure TX.v39; begin end;
procedure TX.v40; begin end;
procedure TX.v41; begin end;
procedure TX.v42; begin end;
procedure TX.v43; begin end;
procedure TX.v44; begin end;
procedure TX.v45; begin end;
procedure TX.v46; begin end;
function TX.vBC: TR; begin Result := nil; end;
procedure TX.dep_00553610(P: TP); begin end;
procedure dep_0088F148(var G: T64; A: Byte); begin end;
procedure dep_0088F0F0(var G: T64; A: Byte); begin end;
procedure dep_004EF468(R: T18; P: TP); begin end;
procedure TX.sub_0055385C(P: TP);
var B: Boolean; L: T48;
begin
  L := P.F48;
  if L <> nil then
    if not P.F102 then
    begin
      if F148 then dep_004EF468(L.F18, P);
      dep_00553610(P);
    end
    else if FC <> 100 then
      if (P.F48.F18.F20 = 3) or (P.F48.F18.F20 = 4) then
      begin
        if ((FC = 200) or (FC = 300)) and (vBC.F20 = 2) then
        begin
          B := (P.F64^.F8E and $10) <> 0;
          dep_0088F148(P.F64^, $14);
          dep_00553610(P);
          if B then dep_0088F0F0(P.F64^, $14);
        end
        else
        begin
          P.F102 := False;
          dep_00553610(P);
          P.F102 := True;
        end;
      end
      else
        dep_00553610(P);
end;
end.
