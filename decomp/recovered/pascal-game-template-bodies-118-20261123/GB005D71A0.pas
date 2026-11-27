unit GB005D71A0;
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
  Pad0: array[0..$64-5] of Byte;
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
TL7B = class(TObject)
  function dep_007B1F4C: Integer;
  function dep_007B1D58(I: Integer): TU;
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
TS = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TF18;
  function dep_00425DDC: Integer;
  function dep_005D70EC(I: Integer): TE;
  procedure sub_005D71A0(P1: TR);
end;
var dep_008FBB5C: PTex2f;
function dep_004A69D8(X: Extended): Extended;
function dep_004A2B6C(A, B, T: Single): Single;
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
procedure TGL.dep_0088F0F0(B: Byte); begin end;
procedure TGL.dep_0088FB78(A, B: Byte); begin end;
procedure TGL.dep_0088FC8C(A, B: Integer); begin end;
procedure TL8.dep_004EF810(P: TR); begin end;
function TL8.dep_004EFAFC(P: TR): Boolean; begin Result := False; end;
function T34.dep_004F0BE4(I: Integer): TQ; begin Result := nil; end;
function TFB0.dep_008712A8: Integer; begin Result := 0; end;
function TV44.dep_00890D28: TVec3; begin end;
function TU.dep_007CC45C: TVec3; begin end;
function TL7B.dep_007B1F4C: Integer; begin Result := 0; end;
function TL7B.dep_007B1D58(I: Integer): TU; begin Result := nil; end;
function TS.dep_00425DDC: Integer; begin Result := 0; end;
function TS.dep_005D70EC(I: Integer): TE; begin Result := nil; end;
function dep_004A69D8(X: Extended): Extended; begin Result := 0; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function dep_004A7F04(const A: TVec3; const B: TBox): Boolean; begin Result := False; end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A3C30(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure dep_004AFE9C(const V: TVec3); stdcall; begin end;
procedure dep_004AFCA4(const C: TColor4); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TS.sub_005D71A0(P1: TR);
var I: Integer; L8: TL8; W: Single;
  V14, V20, V2C, V38, V44, V50, V5C, V68, V74: TVec3; Color: TColor4;
  E: TE; J: Integer;
begin
  for I := 0 to dep_00425DDC - 1 do begin
    E := dep_005D70EC(I); Self := Self; Self := Self; 
    if (F18 <> nil) and (E.FC <> nil) and
      ((not E.F14 and not E.F21) or
       (E.F14 and (E.F30 * E.F1C < E.F18) and (dep_004A69D8(E.F30 * E.F1C) < 0.5)) or
       (E.F21 and (E.F30 * E.F28 < E.F24))) then
      if (F18.FB0 <> nil) and (E.F10 >= 0) and (F18.FB0.dep_008712A8 > E.F10) then begin
        L8 := F18.FB0.F38.F34.dep_004F0BE4(E.F10).F18;
        L8.dep_004EF810(P1);
        if E.F21 then begin
          P1.F64.dep_0088F0F0(2);
          P1.F64.dep_0088FB78(6, 7);
          P1.F64.dep_0088FC8C($408, $1602);
          if L8.F44 <> nil then Color := L8.F44.F18.F18.F1C.F18
          else Color := L8.F18.F1C.F18;
          if dep_004A69D8(E.F30 * E.F28) < 0.5 then
            Color.A := dep_004A2B6C(0, 1, dep_004A69D8(E.F30 * E.F28) * 2)
          else
            Color.A := dep_004A2B6C(1, 0, (dep_004A69D8(E.F30 * E.F28) - 0.5) * 2);
          dep_004AFCA4(Color);
        end;
        repeat
          dep_004AFC6C(7);
          for J := 0 to E.FC.dep_007B1F4C - 1 do begin
            V14 := E.FC.dep_007B1D58(J).F44.dep_00890D28;
            if dep_004A7F04(V14, F18.FFC) then begin
              if (E.F34 > 0) or not E.FC.dep_007B1D58(J).FC8.F54.F8 then W := E.F34
              else W := E.FC.dep_007B1D58(J).FC8.F54.F10 * 2 * E.FC.dep_007B1D58(J).F50.F1C;
              V20 := E.FC.dep_007B1D58(J).dep_007CC45C;
              V2C := dep_004A368C(V20, 0.5 * W);
              V38 := dep_004A368C(dep_004A3C30(V20, Pi / 2), 0.5 * W);
              V44 := dep_004A368C(dep_004A3C30(V20, -Pi / 2), 0.5 * W);
              V50 := dep_004A2338(dep_004A2504(V14, V2C), V38);
              V5C := dep_004A2338(dep_004A2338(V14, V2C), V38);
              V68 := dep_004A2338(dep_004A2338(V14, V2C), V44);
              V74 := dep_004A2338(dep_004A2504(V14, V2C), V44);
              TTex2f(dep_008FBB5C^ + 0)(0, 0);
              dep_004AFE9C(V50);
              TTex2f(dep_008FBB5C^ + 0)(0, 1);
              dep_004AFE9C(V5C);
              TTex2f(dep_008FBB5C^ + 0)(1, 1);
              dep_004AFE9C(V68);
              TTex2f(dep_008FBB5C^ + 0)(1, 0);
              dep_004AFE9C(V74);
            end;
          end;
          dep_004AFCD4;
        until not L8.dep_004EFAFC(P1);
      end;
  end;
end;
end.
