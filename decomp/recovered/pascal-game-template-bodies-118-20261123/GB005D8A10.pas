unit GB005D8A10;
interface
type
TVec3 = record X, Y, Z: Single; end;
TColor4 = record R, G, B, A: Single; end;
TBox = record A: array[0..5] of Single; end;
TTex2f = procedure(S, T: Single); stdcall;
PTex2f = ^Integer;
TGL = class(TObject)
  procedure dep_0088F0F0(B: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088FC8C(A, B: Integer);
end;
TR = class(TObject)
  F4: Integer;
  F8: TVec3;
  Pad0: array[0..$64-$14-1] of Byte;
  F64: TGL;
end;
TC1C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TColor4;
end;
TA18 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TC1C;
end;
TL8 = class;
TB44 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TL8;
end;
TL8 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TA18;
  Pad1: array[0..$44-$1C-1] of Byte;
  F44: TB44;
  procedure dep_004EF810(P: TR);
  function dep_004EFAFC(P: TR): Boolean;
end;
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TL8;
end;
T34 = class(TObject)
  function dep_004F0BE4(I: Integer): TQ;
end;
T38 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: T34;
end;
TFB0 = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: T38;
  function dep_008712A8: Integer;
end;
TF18 = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: TFB0;
  Pad1: array[0..$FC-$B4-1] of Byte;
  FFC: TBox;
end;
TV44 = class(TObject)
  function dep_00890D28: TVec3;
end;
T50 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
end;
T54 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Boolean;
  Pad1: array[0..$10-$9-1] of Byte;
  F10: Single;
end;
TC8 = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: T54;
end;
TU = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TV44;
  Pad1: array[0..$50-$48-1] of Byte;
  F50: T50;
  Pad2: array[0..$C8-$54-1] of Byte;
  FC8: TC8;
  function dep_007CC45C: TVec3;
end;
TDepBase = class(TObject)
  function dep_007B1F4C: Integer;
  function dep_007B1D58(I: Integer): TU;
end;
TL7B = class(TDepBase)
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL7B;
  F10: Integer;
  F14: Boolean;
  Pad1: array[0..2] of Byte;
  F18: Integer;
  F1C: Single;
  Pad2: Byte;
  F21: Boolean;
  Pad3: array[0..1] of Byte;
  F24: Integer;
  F28: Single;
  Pad4: Integer;
  F30, F34: Single;
end;
TOb = class(TDepBase)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
  Pad1: array[0..$48-$31-1] of Byte;
  F48: TVec3;
  Pad2: array[0..$194-$54-1] of Byte;
  F194: Boolean;
end;
TL30 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_007C00F0(I: Integer): TOb;
end;
T8 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TL30;
end;
TL4 = class(TObject)
  function dep_0089DF38(O: TOb): Integer;
  procedure dep_0089E038(O: TOb);
end;
TS = class(TObject)
  F4: TL4;
  F8: T8;
  FC: TF18;
  F10: Boolean;
  Pad0: array[0..2] of Byte;
  F14: Integer;
  F18, F1C, F20, F24: Single;
  F28: Boolean;
  procedure sub_005D8A10(P1: TR);
end;
var dep_008FBB5C: PTex2f;
function dep_004A215C(const A: TVec3): TVec3;
function dep_004A3910(const A, B: TVec3): Single;
function dep_004A7F04(const A: TVec3; const B: TBox): Boolean;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A3C30(const A: TVec3; S: Single): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
procedure dep_004AFE9C(const V: TVec3); stdcall;
procedure dep_004AFCA4(const C: TColor4); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
function TDepBase.dep_007B1D58(I: Integer): TU; begin Result := nil; end;
function TDepBase.dep_007B1F4C: Integer; begin Result := 0; end;
procedure TGL.dep_0088F0F0(B: Byte); begin end;
procedure TGL.dep_0088FB78(A, B: Byte); begin end;
procedure TGL.dep_0088FC8C(A, B: Integer); begin end;
procedure TL8.dep_004EF810(P: TR); begin end;
function TL8.dep_004EFAFC(P: TR): Boolean; begin Result := False; end;
function T34.dep_004F0BE4(I: Integer): TQ; begin Result := nil; end;
function TFB0.dep_008712A8: Integer; begin Result := 0; end;
function TV44.dep_00890D28: TVec3; begin end;
function TU.dep_007CC45C: TVec3; begin end;
function dep_004A7F04(const A: TVec3; const B: TBox): Boolean; begin Result := False; end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A3C30(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure dep_004AFE9C(const V: TVec3); stdcall; begin end;
procedure dep_004AFCA4(const C: TColor4); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
function TL30.dep_00425DDC: Integer; begin Result := 0; end;
function TL30.dep_007C00F0(I: Integer): TOb; begin Result := nil; end;
function TL4.dep_0089DF38(O: TOb): Integer; begin Result := 0; end;
procedure TL4.dep_0089E038(O: TOb); begin end;
function dep_004A215C(const A: TVec3): TVec3; begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
procedure TS.sub_005D8A10(P1: TR);
var I: Integer; L8: TL8; B0c: Boolean; D, W: Single;
  V18, V24, V30, V3C, V48, V54, V60, V6C, V78: TVec3; Color, Color0: TColor4;
  O: TOb; B: Boolean; J: Integer;
begin
  if F10 and (FC.FB0 <> nil) and (F14 >= 0) and (FC.FB0.dep_008712A8 > F14) then begin
    L8 := FC.FB0.F38.F34.dep_004F0BE4(F14).F18;
    if L8.F44 <> nil then Color0 := L8.F44.F18.F18.F1C.F18
    else Color0 := L8.F18.F1C.F18;
    B0c := (F1C >= 0) and (F20 >= F1C) and (F24 > F20);
    for I := F8.F30.dep_00425DDC - 1 downto 0 do begin
      O := F8.F30.dep_007C00F0(I);
      B := F4.dep_0089DF38(O) >= 0;
      if (O.dep_007B1F4C = 0) or not O.F30 or not O.F194 then begin
        if B and F28 then F4.dep_0089E038(O);
      end else begin
        Color := Color0;
        if B0c and not B then begin
          D := dep_004A3910(dep_004A215C(P1.F8), O.F48);
          if (D < F1C) or (D > F24) then Continue;
          L8.dep_004EF810(P1);
          if D < F20 then begin
            P1.F64.dep_0088F0F0(2);
            P1.F64.dep_0088FB78(6, 7);
            P1.F64.dep_0088FC8C($408, $1602);
            Color.A := (1 - (F20 - D) / (F20 - F1C)) * Color.A;
          end;
        end else begin
          if not B then Continue;
          L8.dep_004EF810(P1);
        end;
        dep_004AFCA4(Color);
        repeat
          dep_004AFC6C(7);
          for J := 0 to O.dep_007B1F4C - 1 do begin
            V18 := O.dep_007B1D58(J).F44.dep_00890D28;
            if dep_004A7F04(V18, FC.FFC) then begin
              if (F18 > 0) or not O.dep_007B1D58(J).FC8.F54.F8 then W := F18
              else W := O.dep_007B1D58(J).FC8.F54.F10 * 2 * O.dep_007B1D58(J).F50.F1C;
              V24 := O.dep_007B1D58(J).dep_007CC45C;
              V30 := dep_004A368C(V24, 0.5 * W);
              V3C := dep_004A368C(dep_004A3C30(V24, Pi / 2), 0.5 * W);
              V48 := dep_004A368C(dep_004A3C30(V24, -Pi / 2), 0.5 * W);
              V54 := dep_004A2338(dep_004A2504(V18, V30), V3C);
              V60 := dep_004A2338(dep_004A2338(V18, V30), V3C);
              V6C := dep_004A2338(dep_004A2338(V18, V30), V48);
              V78 := dep_004A2338(dep_004A2504(V18, V30), V48);
              TTex2f(dep_008FBB5C^ + 0)(0, 0);
              dep_004AFE9C(V54);
              TTex2f(dep_008FBB5C^ + 0)(0, 1);
              dep_004AFE9C(V60);
              TTex2f(dep_008FBB5C^ + 0)(1, 1);
              dep_004AFE9C(V6C);
              TTex2f(dep_008FBB5C^ + 0)(1, 0);
              dep_004AFE9C(V78);
            end;
          end;
          dep_004AFCD4;
        until not L8.dep_004EFAFC(P1);
      end;
    end;
  end;
end;
end.
