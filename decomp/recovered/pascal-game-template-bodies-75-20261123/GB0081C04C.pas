unit GB0081C04C;
{$G+}
interface
uses GC0081C04C;
type
TVec4 = record X, Y, Z, W: Single; end;
TD004C05A4 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Cardinal;
  constructor dep_004C05A4;
  procedure dep_004C0710;
  procedure dep_004C06C0;
end;
TD004C05A4C = class of TD004C05A4;
TE0 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TD004C05A4;
  FA8: TD004C05A4;
  FAC: Boolean;
  Pad1: array[0..$B4-$AD-1] of Byte;
  FB4: Integer;
  FB8: Integer;
  Pad2: array[0..$BD-$BC-1] of Byte;
  FBD: Boolean;
  Pad3: array[0..$C8-$BE-1] of Byte;
  FC8: Boolean;
  Pad4: array[0..$E0-$C9-1] of Byte;
  FE0: TE0;
  Pad5: array[0..$18C-$E4-1] of Byte;
  F18C: Boolean;
  procedure sub_0081C04C;
end;
{$A8}
var dep_004BF3A8: TD004C05A4C;
procedure dep_004AFB0C(T, Tex: Cardinal); stdcall;
procedure dep_004AFC34(T: Cardinal; L, IF_, W, H, B: Integer; F, Ty: Cardinal; P: Pointer); stdcall;
procedure dep_004AFC4C(T, P: Cardinal; V: Integer); stdcall;
procedure dep_004AFC44(T, P: Cardinal; const V: TVec4); stdcall;
procedure dep_004AFC3C(T, P: Cardinal; V: Single); stdcall;
procedure dep_004AFE44(A, B: Cardinal; C: Integer); stdcall;
procedure dep_004AFE5C(A, B: Cardinal; C: Integer); stdcall;
procedure dep_004AFB8C(C: Cardinal); stdcall;
procedure dep_004AFB6C(C: Cardinal); stdcall;
procedure dep_004AFD74(C: Cardinal); stdcall;
procedure dep_004AFD4C; stdcall;
function dep_004A225C(A, B, C, D: Single): TVec4;
implementation
constructor TD004C05A4.dep_004C05A4; begin end;
procedure TD004C05A4.dep_004C0710; begin end;
procedure TD004C05A4.dep_004C06C0; begin end;
procedure dep_004AFB0C(T, Tex: Cardinal); stdcall; begin end;
procedure dep_004AFC34(T: Cardinal; L, IF_, W, H, B: Integer; F, Ty: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004AFC4C(T, P: Cardinal; V: Integer); stdcall; begin end;
procedure dep_004AFC44(T, P: Cardinal; const V: TVec4); stdcall; begin end;
procedure dep_004AFC3C(T, P: Cardinal; V: Single); stdcall; begin end;
procedure dep_004AFE44(A, B: Cardinal; C: Integer); stdcall; begin end;
procedure dep_004AFE5C(A, B: Cardinal; C: Integer); stdcall; begin end;
procedure dep_004AFB8C(C: Cardinal); stdcall; begin end;
procedure dep_004AFB6C(C: Cardinal); stdcall; begin end;
procedure dep_004AFD74(C: Cardinal); stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
function dep_004A225C(A, B, C, D: Single): TVec4; begin end;
procedure TX.sub_0081C04C;
begin
  if FC8 then begin
    if FA4 = nil then FA4 := dep_004BF3A8.dep_004C05A4;
    dep_00902170($84C3);
    if FA4.F8 <> 0 then FA4.dep_004C0710;
    FA4.dep_004C06C0;
    dep_004AFB0C($DE1, FA4.F8);
    dep_004AFC34($DE1, 0, $1902, FB4, FB8, 0, $1902, $1401, nil);
    dep_004AFC4C($DE1, $2800, $2601);
    dep_004AFC4C($DE1, $2801, $2601);
    dep_004AFC4C($DE1, $2802, $812D);
    dep_004AFC4C($DE1, $2803, $812D);
    dep_004AFC44($DE1, $1004, dep_004A225C(1, 1, 1, 0));
    dep_004AFE44($2300, $2200, $2100);
    dep_004AFC4C($DE1, $884B, $1909);
    dep_004AFC4C($DE1, $884C, $884E);
    dep_004AFC4C($DE1, $884D, $203);
    if FBD then dep_004AFC3C($DE1, $80BF, (FE0.F18 + FE0.F1C + FE0.F20) / 3);
    dep_004AFB8C($C60);
    dep_004AFB8C($C61);
    dep_004AFB8C($C62);
    dep_004AFB8C($C63);
    dep_004AFE5C($2000, $2500, $2400);
    dep_004AFE5C($2001, $2500, $2400);
    dep_004AFE5C($2002, $2500, $2400);
    dep_004AFE5C($2003, $2500, $2400);
    dep_004AFD74($1702);
    dep_004AFD4C;
    dep_004AFD74($1700);
    dep_004AFB6C($DE1);
    dep_004AFB6C($C60);
    dep_004AFB6C($C61);
    dep_004AFB6C($C62);
    dep_004AFB6C($C63);
    if FAC then begin
      if FA8 = nil then FA8 := dep_004BF3A8.dep_004C05A4;
      if FA8.F8 <> 0 then FA8.dep_004C0710;
      FA8.dep_004C06C0;
      dep_004AFB0C($DE1, FA8.F8);
      dep_004AFC4C($DE1, $2800, $2601);
      dep_004AFC4C($DE1, $2801, $2601);
      dep_004AFC4C($DE1, $2802, $812D);
      dep_004AFC4C($DE1, $2803, $812D);
      dep_004AFC4C($DE1, $8191, 0);
      dep_004AFC34($DE1, 0, $1907, FB4, FB8, 0, $1907, $1401, nil);
    end;
    dep_00902170($84C0);
    F18C := False;
  end;
end;
end.
