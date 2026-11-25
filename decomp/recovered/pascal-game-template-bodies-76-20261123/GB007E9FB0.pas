unit GB007E9FB0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
T20 = class(TObject)

  function dep_007E6E84: Integer;
  procedure dep_007E6F88;
end;
TL = class(TObject)

  function dep_007E79C0: Boolean;
end;
T13C = class(TObject)

  function dep_007E8A44(const S: AnsiString): TL;
end;
T68 = class(TObject)

  procedure dep_005D61B0(V: Integer);
end;
T148 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: T68;

end;
TA8 = class(TObject)

  procedure dep_005883E4(V: Integer);
end;
TA0 = class(TObject)

  procedure dep_004EF2C0(V: Integer);
end;
TFC = class(TObject)

  procedure dep_004E9A90(const V: TVec4);
end;
TB4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TFC;
  F10: TFC;
  Pad1: array[0..7] of Byte;
  F1C: Integer;
  F20: Integer;
  procedure dep_0058CBB8(V: Single);
  procedure dep_0058CBF8(V: Single);
  procedure dep_0058CC38(V: Integer);
  procedure dep_0058CC4C(V: Integer);
end;
TC4 = class(TObject)

  procedure dep_0058B680(V: Byte);
  procedure dep_0058B684(V: Byte);
  procedure dep_0058B688(V: Byte);
  procedure dep_0058B68C(V: Single);
  procedure dep_0058B69C(V: Integer);
  procedure dep_0058B6A0(V: Integer);
  procedure dep_0058B6A4(V: Integer);
end;
TD0 = class(TObject)

  procedure dep_00890D00(const V: TVec3);
end;
TAC = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TA0;
  Pad1: array[0..11] of Byte;
  FB0: Byte;
  FB1: Byte;
  FB4: TB4;
  FB8: TB4;
  Pad2: array[0..7] of Byte;
  FC4: TC4;
  Pad3: array[0..7] of Byte;
  FD0: TD0;
  FD4: Integer;
  Pad4: array[0..3] of Byte;
  FDC: Boolean;
  FE0: Integer;
  FE4: Integer;
  FE8: Integer;

end;
TA4 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Byte;
  procedure dep_00872F04(V: Word);
  procedure dep_00872F98(V: Word);
  procedure dep_0087302C(V: Word);
  procedure dep_008730C0(V: Word);
  procedure dep_00873150(V: Word);
  procedure dep_008731E0(V: Word);
end;
TGB4 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Byte;
  FA4: Integer;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14(B: Byte); virtual;

end;
TB0 = class(TObject)
  F4: Byte;
  procedure dep_0058EAD0(V: Word);
  procedure dep_0058EB00(V: Word);
  procedure dep_0058EB90(V: Word);
  procedure dep_0058EBFC(V: Byte);
  procedure dep_0058EC00(V: Word);
  procedure dep_0058EC08(V: Word);
  procedure dep_0058ED04(V: Byte);
  procedure dep_0058EC10(const V: TVec4);
  procedure dep_0058EC20(const V: TVec4);
  procedure dep_0058EC94(V: Word);
end;
TG = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: TA4;
  FA8: TA8;
  FAC: TAC;
  FB0: TB0;
  FB4: TGB4;
  Pad1: array[0..59] of Byte;
  FF4: AnsiString;
  Pad2: array[0..79] of Byte;
  F148: T148;
  procedure dep_0059DE7C(L: TL);
  procedure dep_0059EA68(const S: AnsiString);
end;
TS = class(TObject)

  function dep_007101F0: TG;
  function dep_00710228: TG;
end;
TP = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: AnsiString;
  F20: T20;
  F24: Byte;
  F25: Byte;
  F28: Single;
  F2C: Single;
  F30: TVec4;
  F40: TVec4;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Single;
  F64: Single;
  F68: TVec4;
  F78: TVec4;
  F88: Integer;
  F8C: Integer;
  F90: Integer;
  F94: Integer;
  F98: Byte;
  F99: Byte;
  F9A: Byte;
  F9C: Single;
  FA0: Integer;
  FA4: Integer;
  FA8: Integer;
  FAC: TVec3;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: Word;
  Pad1: array[0..1] of Byte;
  FC8: Word;
  Pad2: array[0..1] of Byte;
  FCC: Word;
  Pad3: array[0..1] of Byte;
  FD0: Word;
  Pad4: array[0..1] of Byte;
  FD4: Word;
  Pad5: array[0..1] of Byte;
  FD8: Word;
  Pad6: array[0..1] of Byte;
  FDC: Byte;
  FE0: Integer;
  FE4: Integer;
  FE8: Integer;
  FEC: Integer;
  FF0: Byte;
  FF1: Byte;
  FF2: Byte;
  FF4: Word;
  Pad7: array[0..1] of Byte;
  FF8: Word;
  Pad8: array[0..1] of Byte;
  FFC: Word;
  Pad9: array[0..1] of Byte;
  F100: Byte;
  Pad10: array[0..2] of Byte;
  F104: Word;
  Pad11: array[0..1] of Byte;
  F108: Word;
  Pad12: array[0..1] of Byte;
  F10C: Byte;
  F110: TVec4;
  F120: TVec4;
  F130: Word;

end;
TV007E9FB0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TS;
  Pad1: array[0..283] of Byte;
  F13C: T13C;
  procedure M(P: TP);
end;

function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function T20.dep_007E6E84: Integer; begin end;
procedure T20.dep_007E6F88; begin end;
function TL.dep_007E79C0: Boolean; begin end;
function T13C.dep_007E8A44(const S: AnsiString): TL; begin end;
procedure T68.dep_005D61B0(V: Integer); begin end;
procedure TA8.dep_005883E4(V: Integer); begin end;
procedure TA0.dep_004EF2C0(V: Integer); begin end;
procedure TFC.dep_004E9A90(const V: TVec4); begin end;
procedure TB4.dep_0058CBB8(V: Single); begin end;
procedure TB4.dep_0058CBF8(V: Single); begin end;
procedure TB4.dep_0058CC38(V: Integer); begin end;
procedure TB4.dep_0058CC4C(V: Integer); begin end;
procedure TC4.dep_0058B680(V: Byte); begin end;
procedure TC4.dep_0058B684(V: Byte); begin end;
procedure TC4.dep_0058B688(V: Byte); begin end;
procedure TC4.dep_0058B68C(V: Single); begin end;
procedure TC4.dep_0058B69C(V: Integer); begin end;
procedure TC4.dep_0058B6A0(V: Integer); begin end;
procedure TC4.dep_0058B6A4(V: Integer); begin end;
procedure TD0.dep_00890D00(const V: TVec3); begin end;
procedure TA4.dep_00872F04(V: Word); begin end;
procedure TA4.dep_00872F98(V: Word); begin end;
procedure TA4.dep_0087302C(V: Word); begin end;
procedure TA4.dep_008730C0(V: Word); begin end;
procedure TA4.dep_00873150(V: Word); begin end;
procedure TA4.dep_008731E0(V: Word); begin end;
procedure TGB4.V0; begin end;
procedure TGB4.V1; begin end;
procedure TGB4.V2; begin end;
procedure TGB4.V3; begin end;
procedure TGB4.V4; begin end;
procedure TGB4.V5; begin end;
procedure TGB4.V6; begin end;
procedure TGB4.V7; begin end;
procedure TGB4.V8; begin end;
procedure TGB4.V9; begin end;
procedure TGB4.V10; begin end;
procedure TGB4.V11; begin end;
procedure TGB4.V12; begin end;
procedure TGB4.V13; begin end;
procedure TGB4.V14(B: Byte); begin end;
procedure TB0.dep_0058EAD0(V: Word); begin end;
procedure TB0.dep_0058EB00(V: Word); begin end;
procedure TB0.dep_0058EB90(V: Word); begin end;
procedure TB0.dep_0058EBFC(V: Byte); begin end;
procedure TB0.dep_0058EC00(V: Word); begin end;
procedure TB0.dep_0058EC08(V: Word); begin end;
procedure TB0.dep_0058ED04(V: Byte); begin end;
procedure TB0.dep_0058EC10(const V: TVec4); begin end;
procedure TB0.dep_0058EC20(const V: TVec4); begin end;
procedure TB0.dep_0058EC94(V: Word); begin end;
procedure TG.dep_0059DE7C(L: TL); begin end;
procedure TG.dep_0059EA68(const S: AnsiString); begin end;
function TS.dep_007101F0: TG; begin end;
function TS.dep_00710228: TG; begin end;
procedure TV007E9FB0.M(P: TP);
var S: TS; L: TL;
begin
  if P <> nil then
  begin
    S := F1C;
    S.dep_007101F0.F148.F68.dep_005D61B0(P.F10);
    S.dep_00710228.FA8.dep_005883E4(P.F14);
    S.dep_00710228.FAC.FA0.dep_004EF2C0(P.F18);
    S.dep_00710228.FAC.FD4 := 0;
    S.dep_00710228.FAC.FDC := False;
    if not dep_0040BE30(S.dep_00710228.FF4, P.F1C) then
    begin
      L := F13C.dep_007E8A44(P.F1C);
      if (L <> nil) and L.dep_007E79C0 then
        S.dep_00710228.dep_0059DE7C(L)
      else
        S.dep_00710228.dep_0059EA68(P.F1C);
    end;
    if P.F20.dep_007E6E84 > 0 then
      P.F20.dep_007E6F88;
    S.dep_00710228.FAC.FB0 := P.F24;
    S.dep_00710228.FAC.FB1 := P.F25;
    S.dep_00710228.FAC.FB4.dep_0058CBB8(P.F28);
    S.dep_00710228.FAC.FB4.dep_0058CBF8(P.F2C);
    S.dep_00710228.FAC.FB4.FC.dep_004E9A90(P.F30);
    S.dep_00710228.FAC.FB4.F10.dep_004E9A90(P.F40);
    S.dep_00710228.FAC.FB4.dep_0058CC38(P.F50);
    S.dep_00710228.FAC.FB4.dep_0058CC4C(P.F54);
    S.dep_00710228.FAC.FB4.F1C := P.F58;
    S.dep_00710228.FAC.FB4.F20 := P.F5C;
    S.dep_00710228.FAC.FB8.dep_0058CBB8(P.F60);
    S.dep_00710228.FAC.FB8.dep_0058CBF8(P.F64);
    S.dep_00710228.FAC.FB8.FC.dep_004E9A90(P.F68);
    S.dep_00710228.FAC.FB8.F10.dep_004E9A90(P.F78);
    S.dep_00710228.FAC.FB8.dep_0058CC38(P.F88);
    S.dep_00710228.FAC.FB8.dep_0058CC4C(P.F8C);
    S.dep_00710228.FAC.FB8.F1C := P.F90;
    S.dep_00710228.FAC.FB8.F20 := P.F94;
    S.dep_00710228.FAC.FC4.dep_0058B680(P.F98);
    S.dep_00710228.FAC.FC4.dep_0058B684(P.F99);
    S.dep_00710228.FAC.FC4.dep_0058B688(P.F9A);
    S.dep_00710228.FAC.FC4.dep_0058B68C(P.F9C);
    S.dep_00710228.FAC.FC4.dep_0058B69C(P.FA0);
    S.dep_00710228.FAC.FC4.dep_0058B6A0(P.FA4);
    S.dep_00710228.FAC.FC4.dep_0058B6A4(P.FA8);
    S.dep_00710228.FAC.FD0.dep_00890D00(P.FAC);
    S.dep_00710228.FAC.FE0 := P.FB8;
    S.dep_00710228.FAC.FE4 := P.FBC;
    S.dep_00710228.FAC.FE8 := P.FC0;
    S.dep_00710228.FA4.dep_00872F04(P.FC4);
    S.dep_00710228.FA4.dep_00872F98(P.FC8);
    S.dep_00710228.FA4.dep_0087302C(P.FCC);
    S.dep_00710228.FA4.dep_008730C0(P.FD0);
    S.dep_00710228.FA4.dep_00873150(P.FD4);
    S.dep_00710228.FA4.dep_008731E0(P.FD8);
    S.dep_00710228.FA4.F1C := P.FDC;
    S.dep_00710228.FB4.FA4 := P.FE0;
    S.dep_00710228.FB4.FA8 := P.FE4;
    S.dep_00710228.FB4.FB0 := P.FE8;
    S.dep_00710228.FB4.FAC := P.FEC;
    S.dep_00710228.FB4.V14(P.FF0);
    S.dep_00710228.FB4.FA0 := P.FF1;
    S.dep_00710228.FB0.F4 := P.FF2;
    S.dep_00710228.FB0.dep_0058EAD0(P.FF4);
    S.dep_00710228.FB0.dep_0058EB00(P.FF8);
    S.dep_00710228.FB0.dep_0058EB90(P.FFC);
    S.dep_00710228.FB0.dep_0058EBFC(P.F100);
    S.dep_00710228.FB0.dep_0058EC00(P.F104);
    S.dep_00710228.FB0.dep_0058EC08(P.F108);
    S.dep_00710228.FB0.dep_0058ED04(P.F10C);
    S.dep_00710228.FB0.dep_0058EC10(P.F110);
    S.dep_00710228.FB0.dep_0058EC20(P.F120);
    S.dep_00710228.FB0.dep_0058EC94(P.F130);
  end;
end;

end.
