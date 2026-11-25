unit GB00544548;
interface
type
TN = class(TObject)
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_00896844(const Name: AnsiString; Def: Byte): Byte;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_0089917C(X: TN): Boolean;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TD00544210 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC, FD: Byte;
  Pad1: array[0..1] of Byte;
  F10: Integer;
  F14, F18: AnsiString;
  F1C, F20: Single;
  F24, F25: Byte;
  Pad2: array[0..1] of Byte;
  F28: Integer;
  F2C, F2D: Byte;
  Pad3: array[0..1] of Byte;
  F30: Integer;
  F34, F38: Single;
  constructor dep_00544210;
end;
TD00544210C = class of TD00544210;
TW = class(TObject)
  F4: Integer;
end;
TV = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TD00544210;
  F20: TW;
  procedure dep_005443FC;
  function dep_0054449C(const S: AnsiString): Integer;
  function dep_005444F8(const S: AnsiString): TD00544210;
  function dep_00544470(T: TD00544210): Integer;
  function sub_00544548(X: TN; Merge: Boolean): Boolean;
end;
function dep_00544030(const S: AnsiString; D: Byte): Byte;
function dep_0054416C(const S: AnsiString; D: Byte): Byte;
var dep_00894E68: TD008986C0C;
var dep_00543B74: TD00544210C;
implementation
function TN.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TN.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TN.dep_00896844(const Name: AnsiString; Def: Byte): Byte; begin Result := 0; end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_0089917C(X: TN): Boolean; begin Result := False; end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
constructor TD00544210.dep_00544210; begin end;
procedure TV.dep_005443FC; begin end;
function TV.dep_0054449C(const S: AnsiString): Integer; begin Result := 0; end;
function TV.dep_005444F8(const S: AnsiString): TD00544210; begin Result := nil; end;
function TV.dep_00544470(T: TD00544210): Integer; begin Result := 0; end;
function dep_00544030(const S: AnsiString; D: Byte): Byte; begin Result := 0; end;
function dep_0054416C(const S: AnsiString; D: Byte): Byte; begin Result := 0; end;
function TV.sub_00544548(X: TN; Merge: Boolean): Boolean;
var L: TD008986C0; I, A, B: Integer; S1, S2: AnsiString; N: TN; Ok: Boolean; T: TD00544210; Idx: Integer;
begin
  if not Merge then dep_005443FC;
  L := dep_00894E68.dep_008986C0;
  L.dep_0089917C(X);
  for I := 0 to L.dep_0089909C - 1 do begin
    N := L.dep_008990A4(I);
    Ok := N.dep_00895F6C(S1, 'TileBlockName');
    Idx := dep_0054449C(S1);
    if not Merge then
      if not Ok or (Idx > -1) then Continue;
    if not Merge then
      T := dep_00543B74.dep_00544210
    else
      T := dep_005444F8(S1);
    if (T <> nil) and (T <> F1C) then begin
      T.F10 := F20.F4;
      T.F18 := S1;
      if N.dep_00895F6C(S2, 'TileBlockPath') then T.F14 := S2;
      if N.dep_00895F6C(S2, 'TileScheme') then T.FC := dep_00544030(S2, 0);
      if N.dep_00895F6C(S2, 'TileType') then T.FD := dep_0054416C(S2, 0);
      if T.FD = 0 then begin
        T.F1C := 0.001953125;
        T.F20 := 0.00390625;
      end else begin
        T.F1C := 0.00390625;
        T.F20 := 0.00390625;
      end;
      T.F1C := N.dep_00896B1C('TileXOffset', T.F1C);
      T.F20 := N.dep_00896B1C('TileYOffset', T.F20);
      T.F28 := N.dep_00896A8C('TileSize', 64);
      case T.FC of
        0: case T.FD of
             0: begin A := 4; B := 4; end;
             1: begin A := 8; B := 4; end;
           end;
        1: begin A := 8; B := 8; end;
      end;
      T.F24 := N.dep_00896844('Rows', A);
      T.F25 := N.dep_00896844('Cols', B);
      T.F2C := N.dep_00896844('AlphaRows', 8);
      T.F2D := N.dep_00896844('AlphaCols', 4);
      T.F30 := N.dep_00896A8C('AlphaTileSize', 64);
      T.F34 := N.dep_00896B1C('AngleX', T.F34);
      T.F38 := N.dep_00896B1C('AngleZ', T.F38);
      if not Merge then
        if dep_00544470(T) = -1 then T.Free;
    end;
  end;
  L.Free;
end;

end.
