unit GB00743ED8;
interface
type
TV3 = record X, Y, Z: Single; end;
PV3 = ^TV3;
TV4 = record X, Y, Z, W: Single; end;
PV4 = ^TV4;
TM = array[0..7] of TV4;
TM16 = array[0..15] of Single;
TQ = record A: array[0..5] of Integer; end;
TF4C = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TV4;
  function dep_00890D28: TV3;
end;
TF98 = class(TObject)
  function dep_0081FFC4: Boolean;
  function dep_0081F95C: TM;
end;
TF4 = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TF4C;
  F4C: TF4C;
  Pad1: array[0..$98-$50-1] of Byte;
  F98: TF98;
  function dep_004CA7B8: TM;
  function dep_004CA134: TM16;
  function dep_004CA558: TV4;
  function dep_004CA428: TV4;
end;
TOb = class(TObject)
  F4: TF4;
end;
TA0 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA0;
  Pad1: array[0..$131-$A4-1] of Byte;
  F131: Boolean;
  F132: Boolean;
  Pad2: array[0..$211-$133-1] of Byte;
  F211: Boolean;
  function dep_00743E60: Integer;
  function dep_00743E24(I: Integer): TOb;
  function sub_00743ED8(var Cnt: Cardinal; var M: TM; var A, B, C, D: TV3): Boolean;
end;
var dep_008FBD00: Integer;
var dep_007C3160, dep_0081EC58: TClass;
var dep_008FC308, dep_008FC834, dep_008FC6BC, dep_008FC358: PV3;
procedure dep_004C4E40(var R: TM; G: Integer);
function dep_004A4814(const V: TV4; const M: TM16): TV4;
function dep_004C5304(const M: TM): TQ;
procedure dep_004C4DD8(var A: TQ; const B: TQ);
procedure dep_004C5390(const A: TQ; var B: TM);
procedure dep_004A2414(var A: TV3; const B: TV4);
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A215C(const V: TV4): TV3;
implementation
function TF4C.dep_00890D28: TV3; begin end;
function TF98.dep_0081FFC4: Boolean; begin Result := False; end;
function TF98.dep_0081F95C: TM; begin end;
function TF4.dep_004CA7B8: TM; begin end;
function TF4.dep_004CA134: TM16; begin end;
function TF4.dep_004CA558: TV4; begin end;
function TF4.dep_004CA428: TV4; begin end;
function TX.dep_00743E60: Integer; begin Result := 0; end;
function TX.dep_00743E24(I: Integer): TOb; begin Result := nil; end;
procedure dep_004C4E40(var R: TM; G: Integer); begin end;
function dep_004A4814(const V: TV4; const M: TM16): TV4; begin end;
function dep_004C5304(const M: TM): TQ; begin end;
procedure dep_004C4DD8(var A: TQ; const B: TQ); begin end;
procedure dep_004C5390(const A: TQ; var B: TM); begin end;
procedure dep_004A2414(var A: TV3; const B: TV4); begin end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
function dep_004A215C(const V: TV4): TV3; begin end;
function TX.sub_00743ED8(var Cnt: Cardinal; var M: TM; var A, B, C, D: TV3): Boolean;
var SA: Pointer absolute Self; I: Integer; L94: TM; LAC: TQ; O: TOb; K: Integer;
begin
  if F131 then begin
    Result := Cnt = 0;
    Inc(Cnt);
    if Result then begin
      dep_004C4E40(L94, dep_008FBD00 + 0);
      B := dep_008FC308^;
      C := dep_008FC308^;
      D := dep_008FC308^;
      A := dep_008FC308^;
      for I := dep_00743E60 - 1 downto 0 do begin
        O := dep_00743E24(I);
        if F211 and (TObject(O.F4) is dep_007C3160) and (TObject(O.F4.F98) is dep_0081EC58) and O.F4.F98.dep_0081FFC4 then
          M := O.F4.F98.dep_0081F95C
        else begin
          M := O.F4.dep_004CA7B8;
          for K := 0 to 7 do M[K] := dep_004A4814(M[K], O.F4.dep_004CA134);
        end;
        if FA0.FC - 1 = I then L94 := M
        else begin
          LAC := dep_004C5304(L94);
          dep_004C4DD8(LAC, dep_004C5304(M));
          dep_004C5390(LAC, L94);
        end;
        dep_004A2414(B, O.F4.F4C.F1C);
        dep_004A2414(C, O.F4.F48.F1C);
        dep_004A2414(D, O.F4.dep_004CA558);
        dep_004A2414(A, O.F4.dep_004CA428);
      end;
      A := dep_004A368C(A, 1 / FA0.FC);
      B := dep_004A368C(B, 1 / FA0.FC);
      C := dep_004A368C(C, 1 / FA0.FC);
      D := dep_004A368C(D, 1 / FA0.FC);
      if F132 or (FA0.FC <> 1) then begin
        B := dep_008FC834^;
        C := dep_008FC6BC^;
        D := dep_008FC358^;
      end;
      M := L94;
    end;
  end else begin
    Result := False;
    if Cnt >= FA0.FC then Exit;
    begin
      O := dep_00743E24(Cnt);
      M := O.F4.dep_004CA7B8;
      for K := 0 to 7 do M[K] := dep_004A4814(M[K], O.F4.dep_004CA134);
      if F132 then begin
        B := dep_008FC834^;
        C := dep_008FC6BC^;
        D := dep_008FC358^;
      end else begin
        B := O.F4.F4C.dep_00890D28;
        C := O.F4.F48.dep_00890D28;
        D := dep_004A215C(O.F4.dep_004CA558);
      end;
      A := dep_004A215C(O.F4.dep_004CA428);
      Inc(Cnt);
      Result := Cnt <= FA0.FC;
    end;
  end;
end;
end.
