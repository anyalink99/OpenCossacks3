unit GB007CAE88;
interface
uses GC007CAE88;
type
  TP78 = class;
  TVec = object X, Y, Z: Single;
  procedure dep_004A229C(P: TP78); end;
  PVec = ^TVec;
  T40 = record A: array[0..9] of Single; end;
  TFA0 = class(TObject)
    Pad0: array[0..$EC-4-1] of Byte;
    FEC: Byte;
    function dep_00553104(P: Integer): TVec4;
  end;
  TFA4 = class(TObject)
    Pad0: array[0..$A0-4-1] of Byte;
    FA0: TFA0;
    Pad1: array[0..$B4-$A4-1] of Byte;
    FB4: Integer;
    function dep_00569C0C: TVec;
  end;
  TItem = class(TObject)
    Pad0: array[0..$A4-4-1] of Byte;
    FA4: TFA4;
    function dep_007CCFF8: Boolean;
    function dep_007CD060: Boolean;
    function dep_007CD1C0(var A: TVec; var B: TVec4; var C, D: TVec4; var E: T40): Boolean;
    function dep_007CD094: string;
    function dep_004CA218: TVec4;
    function dep_004CA480: PVec;
    function dep_004CA154: Integer;
    procedure dep_007CA360(const S: string);
  end;
  PItem = ^TItem;
  PObject = ^TObject;
  TP78 = class(TObject)
    function dep_004A25C4(const V: TVec): TVec4;
  end;
  TEntry = class(TObject)
    Pad4: array[4..$B] of Byte;
    FC: TItem;
  end;
  TList2 = class(TObject)
    function dep_0081FBC4: Integer;
    function dep_0081FBCC(I: Integer): TEntry;
  end;
  TOb = class(TObject)
    Pad4: array[4..$97] of Byte;
    F98: TList2;
    function dep_007CA844: Single;
    function sub_007CAE88(var Best: Single; P78: TP78; var R1, R2: TVec4; var R3: T40): Boolean;
  end;
  TList = class(TItem)
    function dep_004C9D90: Integer;
    function dep_004C9D70(I: Integer): TItem;
  end;
procedure dep_004A21A0(var A: TVec; const B: TVec4);
procedure dep_004A3418(var V: TVec4);
function dep_004A3724(const A, B: TVec): TVec;
function dep_004A6D94(const A: TVec): Single;
function dep_004A4814(const A: TVec4; P: Integer): TVec4;
procedure dep_004A227C(var A: TVec4; const B: TVec4; C: Single);
implementation
function TFA0.dep_00553104(P: Integer): TVec4; begin Result.X := 0; end;
function TFA4.dep_00569C0C: TVec; begin Result.X := 0; end;
function TItem.dep_007CCFF8: Boolean; begin Result := False; end;
function TItem.dep_007CD060: Boolean; begin Result := False; end;
function TItem.dep_007CD1C0(var A: TVec; var B: TVec4; var C, D: TVec4; var E: T40): Boolean; begin Result := False; end;
function TItem.dep_007CD094: string; begin Result := ''; end;
function TItem.dep_004CA218: TVec4; begin Result.X := 0; end;
function TItem.dep_004CA480: PVec; begin Result := nil; end;
function TItem.dep_004CA154: Integer; begin Result := 0; end;
function TOb.dep_007CA844: Single; begin Result := 0; end;
function TList.dep_004C9D90: Integer; begin Result := 0; end;
function TList.dep_004C9D70(I: Integer): TItem; begin Result := nil; end;
procedure TItem.dep_007CA360(const S: string); begin end;
procedure TVec.dep_004A229C(P: TP78); begin end;
procedure dep_004A3418(var V: TVec4); begin end;
function TP78.dep_004A25C4(const V: TVec): TVec4; begin Result.X := 0; end;
function TList2.dep_0081FBC4: Integer; begin Result := 0; end;
function TList2.dep_0081FBCC(I: Integer): TEntry; begin Result := nil; end;
procedure dep_004A21A0(var A: TVec; const B: TVec4); begin end;
function dep_004A3724(const A, B: TVec): TVec; begin Result := A; end;
function dep_004A6D94(const A: TVec): Single; begin Result := 0; end;
function dep_004A4814(const A: TVec4; P: Integer): TVec4; begin Result := A; end;
procedure dep_004A227C(var A: TVec4; const B: TVec4; C: Single); begin end;
function TOb.sub_007CAE88(var Best: Single; P78: TP78; var R1, R2: TVec4; var R3: T40): Boolean;
var X4: Integer; PV, P1C: TVec; P2C, P3C, P4C: TVec4; P74: T40; P88: TVec4;
  A4: Pointer absolute X4; AV: Pointer absolute PV; A1C: Pointer absolute P1C; A2C: Pointer absolute P2C;
  A3C: Pointer absolute P3C; A4C: Pointer absolute P4C; A74: Pointer absolute P74; A78: Pointer absolute P78;
  A88: Pointer absolute P88;
  procedure dep_007CAB64(L: TList);
  var I: Integer;
  begin
    for I := 1 to L.dep_004C9D90 - 1 do
      if L.dep_004C9D70(I).dep_007CCFF8 then
      begin
        PV.dep_004A229C(P78);
        dep_004A21A0(P1C, L.dep_004C9D70(I).dep_004CA218);
        PV.Y := L.dep_004C9D70(I).dep_004CA480^.Y + PV.Y + dep_004A6D94(dep_004A3724(L.dep_004C9D70(I).FA4.dep_00569C0C, P1C));
        if L.dep_004C9D70(I).dep_007CD060 and (L.dep_004C9D70(I).FA4.FA0.FEC = 3) then
        begin
          P2C := L.dep_004C9D70(I).FA4.FA0.dep_00553104(L.dep_004C9D70(I).FA4.FB4);
          P2C := dep_004A4814(P2C, L.dep_004C9D70(I).dep_004CA154);
          PV.X := PV.X - P2C.X;
          PV.Z := PV.Z - P2C.Z;
        end
        else
          dep_004A227C(P2C, dep_008F4A98, 0);
        if L.dep_004C9D70(I).dep_007CD1C0(PV, P88, P3C, P4C, P74) then
        begin
          if P3C.Y + P2C.Y > Best then
          begin
            Result := True;
            Best := dep_007CA844 + P3C.Y + P2C.Y;
            R1 := P3C;
            R2 := P4C;
            R3 := P74;
          end;
          if Length(L.dep_004C9D70(I).dep_007CD094) > 0 then
          begin
            dep_00904464 := L.dep_004C9D70(I);
            dep_00904468 := Self;
            L.dep_007CA360(L.dep_004C9D70(I).dep_007CD094);
          end;
        end;
        dep_007CAB64(TList(L.dep_004C9D70(I)));
      end;
  end;
var I: Integer; V: TItem;
begin
  Result := False;
  PV.dep_004A229C(P78);
  PV.Y := 0.2 + PV.Y;
  P88 := P78.dep_004A25C4(PV);
  dep_004A3418(P88);
  for I := 0 to F98.dep_0081FBC4 - 1 do
    if F98.dep_0081FBCC(I).FC.dep_007CCFF8 then
    begin
      V := F98.dep_0081FBCC(I).FC;
      PV.dep_004A229C(P78);
      dep_004A21A0(P1C, V.dep_004CA218);
      PV.Y := V.dep_004CA480^.Y + PV.Y + dep_004A6D94(dep_004A3724(V.FA4.dep_00569C0C, P1C));
      if V.dep_007CD060 and (V.FA4.FA0.FEC = 3) then
      begin
        P2C := V.FA4.FA0.dep_00553104(V.FA4.FB4);
        P2C := dep_004A4814(P2C, V.dep_004CA154);
        PV.X := PV.X - P2C.X;
        PV.Z := PV.Z - P2C.Z;
      end
      else
        dep_004A227C(P2C, dep_008F4A98, 0);
      if V.dep_007CD1C0(PV, P88, P3C, P4C, P74) then
        if P3C.Y + P2C.Y > Best then
        begin
          Result := True;
          Best := dep_007CA844 + P3C.Y + P2C.Y;
          R1 := P3C;
          R2 := P4C;
          R3 := P74;
          if Length(V.dep_007CD094) > 0 then
          begin
            dep_00904464 := V;
            dep_00904468 := Self;
            V.dep_007CA360(V.dep_007CD094);
          end;
        end;
      dep_007CAB64(TList(F98.dep_0081FBCC(I).FC));
    end;
end;
end.
