//77CA80 176 @Outer
unit GB0077CA80;
interface
type
TFlags = set of 0..7;
TD004C05A4 = class(TObject)
  Pad: array[0..3] of Byte;
  F8: Cardinal;
  constructor dep_004C05A4;
  procedure dep_004C06C0;
  procedure dep_004C0710;
end;
TD004C05A4C = class of TD004C05A4;
TV = class
  procedure Dummy0; virtual; abstract;
end;
TX = class
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  procedure V23; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V25; virtual; abstract;
  procedure V26; virtual; abstract;
  procedure V27; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V29; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V31; virtual; abstract;
  procedure V32; virtual; abstract;
  procedure V33; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V35; virtual; abstract;
  procedure dep_90(D: Integer); virtual; abstract;
end;
PX = ^TX;
TL = class
  Pad: array[0..$11B] of Byte;
  F120: Byte;
end;
var dep_004BF33C: TD004C05A4C;
procedure Outer;
implementation
constructor TD004C05A4.dep_004C05A4; begin end;
procedure TD004C05A4.dep_004C06C0; begin end;
procedure TD004C05A4.dep_004C0710; begin end;
procedure dep_004AFD84(A, B: Cardinal); stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;
procedure dep_004AFC7C(A: Cardinal); stdcall; begin end;
procedure Outer;
var L: TL; D: Integer;
  procedure sub_0077CA80(var O: TD004C05A4; var X: TX; var Flags: TFlags);
  begin
    if L.F120 <> 0 then
    begin
      if O = nil then O := dep_004BF33C.dep_004C05A4;
      if (0 in Flags) or (O.F8 = 0) then
      begin
        if O.F8 = 0 then O.dep_004C06C0;
        dep_004AFD84(O.F8, $1300);
        X.dep_90(D);
        dep_004AFCDC;
        Exclude(Flags, 0);
      end;
      dep_004AFC7C(O.F8);
    end
    else
    begin
      if 0 in Flags then
      begin
        if (O <> nil) and (O.F8 <> 0) then O.dep_004C0710;
        Exclude(Flags, 0);
      end;
      X.dep_90(D);
    end;
  end;
var O: TD004C05A4; X: TX; F: TFlags;
begin
  L := nil; D := 0;
  sub_0077CA80(O, X, F);
end;
end.
