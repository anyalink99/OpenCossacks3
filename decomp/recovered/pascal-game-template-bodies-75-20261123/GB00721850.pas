unit GB00721850;
{$G+}
interface
uses GC00721850;
type
TQ = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_0082ED4C(I, J: Integer; const C: TVec4);
end;
TE8 = class(TObject)
  procedure dep_007893C8;
end;
TV = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TQ;
  Pad1: array[0..$E8-$CC-1] of Byte;
  FE8: TE8;
  procedure dep_0080D024;
end;
T168 = class(TObject)
  procedure dep_0075D81C(A, B: Boolean);
  procedure dep_0075DBC4(A, B: Boolean);
end;
T188 = class(TObject)
  function dep_007EAB10(const S: AnsiString): Integer;
  function dep_00425DDC: Integer;
  procedure dep_007E9F78(const S: AnsiString);
end;
T50 = class(TObject)
  Pad0: array[0..$168-5] of Byte;
  F168: T168;
  Pad1: array[0..$188-$16C-1] of Byte;
  F188: T188;
end;
T220 = class(TObject)
  procedure dep_0080C5C4;
end;
TDC = class(TObject)
  procedure dep_00764D9C;
end;
T144 = class(TObject)
  Pad0: array[0..$104-5] of Byte;
  F104: Boolean;
  procedure dep_00778268;
end;
T1F0 = class(TObject)
  Pad0: array[0..$DC-5] of Byte;
  FDC: TDC;
  Pad1: array[0..$144-$E0-1] of Byte;
  F144: T144;
end;
T5C4 = class(TObject)
  procedure dep_007D76CC;
end;
T5C = class(TObject)
  F4: T5C4;
end;
T10 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: T50;
  Pad1: array[0..$5C-$54-1] of Byte;
  F5C: T5C;
  function dep_00710220: T220;
  function dep_007101F0: T1F0;
end;
T48 = class(TObject)
  procedure dep_00731498;
end;
T4 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Single;
  Pad1: array[0..$4C-$18-1] of Byte;
  F4C: Boolean;
end;
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$10-$8-1] of Byte;
  F10: T10;
  Pad1: array[0..$20-$14-1] of Byte;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Boolean;
  Pad2: array[0..$48-$2D-1] of Byte;
  F48: T48;
  Pad3: array[0..$60-$4C-1] of Byte;
  F60: Integer;
  Pad4: array[0..$98-$64-1] of Byte;
  F98: Integer;
  Pad5: array[0..$A4-$9C-1] of Byte;
  FA4: Integer;
  FA8: Integer;
  procedure dep_007281AC;
  procedure dep_0071DEC0;
  procedure dep_0071DD24;
  function dep_0071D89C: TV;
  procedure dep_0071D8D4(var X: Integer);
  procedure dep_00721800(A, B: Integer);
  procedure dep_00720010;
  procedure dep_0071FCE0(A, B: Integer);
  procedure dep_0071FDC4(A, B, C: Integer);
  procedure dep_0071F968(A, B, C: Integer);
  procedure dep_007211D8(A, B: Integer);
  procedure dep_00721230(A, B: Integer);
  procedure dep_00721234;
  procedure dep_00721BD8(var X: Integer; N: Integer);
  procedure dep_00721FE8(var X: Integer; N: Integer; A, B: Integer; S: Single);
  procedure dep_00722670;
  procedure dep_007224BC;
  procedure dep_00720054;
  procedure dep_007203E4;
  procedure dep_00726488;
  procedure dep_00723E48;
  procedure dep_00727504;
  procedure dep_00722610;
  procedure dep_0072479C;
  procedure dep_0071E06C;
  procedure sub_00721850(S: AnsiString; B: Boolean);
end;
function dep_008CE498(const S: AnsiString): AnsiString;
implementation
procedure TQ.dep_0082ED4C(I, J: Integer; const C: TVec4); begin end;
procedure TE8.dep_007893C8; begin end;
procedure TV.dep_0080D024; begin end;
procedure T168.dep_0075D81C(A, B: Boolean); begin end;
procedure T168.dep_0075DBC4(A, B: Boolean); begin end;
function T188.dep_007EAB10(const S: AnsiString): Integer; begin Result := 0; end;
function T188.dep_00425DDC: Integer; begin Result := 0; end;
procedure T188.dep_007E9F78(const S: AnsiString); begin end;
procedure T220.dep_0080C5C4; begin end;
procedure TDC.dep_00764D9C; begin end;
procedure T144.dep_00778268; begin end;
procedure T5C4.dep_007D76CC; begin end;
function T10.dep_00710220: T220; begin Result := nil; end;
function T10.dep_007101F0: T1F0; begin Result := nil; end;
procedure T48.dep_00731498; begin end;
procedure TX.dep_007281AC; begin end;
procedure TX.dep_0071DEC0; begin end;
procedure TX.dep_0071DD24; begin end;
function TX.dep_0071D89C: TV; begin Result := nil; end;
procedure TX.dep_0071D8D4(var X: Integer); begin end;
procedure TX.dep_00721800(A, B: Integer); begin end;
procedure TX.dep_00720010; begin end;
procedure TX.dep_0071FCE0(A, B: Integer); begin end;
procedure TX.dep_0071FDC4(A, B, C: Integer); begin end;
procedure TX.dep_0071F968(A, B, C: Integer); begin end;
procedure TX.dep_007211D8(A, B: Integer); begin end;
procedure TX.dep_00721230(A, B: Integer); begin end;
procedure TX.dep_00721234; begin end;
procedure TX.dep_00721BD8(var X: Integer; N: Integer); begin end;
procedure TX.dep_00721FE8(var X: Integer; N: Integer; A, B: Integer; S: Single); begin end;
procedure TX.dep_00722670; begin end;
procedure TX.dep_007224BC; begin end;
procedure TX.dep_00720054; begin end;
procedure TX.dep_007203E4; begin end;
procedure TX.dep_00726488; begin end;
procedure TX.dep_00723E48; begin end;
procedure TX.dep_00727504; begin end;
procedure TX.dep_00722610; begin end;
procedure TX.dep_0072479C; begin end;
procedure TX.dep_0071E06C; begin end;
function dep_008CE498(const S: AnsiString): AnsiString; begin end;
procedure TX.sub_00721850(S: AnsiString; B: Boolean);
var I: Integer; Q: TQ; J: Integer;
begin
  F10.F50.F168.dep_0075D81C(True, True);
  dep_007281AC;
  dep_0071DEC0;
  F60 := 0;
  F10.dep_00710220.dep_0080C5C4;
  dep_0071DD24;
  F48.dep_00731498;
  F10.dep_007101F0.FDC.dep_00764D9C;
  F10.F5C.F4.dep_007D76CC;
  Q := dep_0071D89C.FC8;
  for I := 0 to Q.F4 - 1 do
    for J := 0 to Q.F8 - 1 do
      Q.dep_0082ED4C(I, J, dep_008FAB6C);
  dep_0071D8D4(F98);
  dep_00721800(F20, F24);
  dep_00720010;
  dep_0071FCE0(F20 + F28, F24 + F28);
  dep_0071FDC4(F98, F20 + F28, F24 + F28);
  dep_0071F968(F98, F20 + F28, F24 + F28);
  dep_007211D8(F20 + F28, F24 + F28);
  dep_00721230(F20 + F28, F24 + F28);
  dep_00721234;
  dep_00721BD8(FA8, 8);
  dep_00721FE8(FA4, FA8, 4, 8, F4.F14);
  dep_00722670;
  dep_00721FE8(FA4, FA8, 2, 4, F4.F14);
  dep_00722670;
  dep_00721FE8(FA4, FA8, 1, 2, F4.F14);
  dep_007224BC;
  dep_00720054;
  dep_007203E4;
  if F4.F4C then dep_00726488;
  dep_00723E48;
  if F4.F4C then dep_00727504;
  dep_00722610;
  I := F10.F50.F188.dep_007EAB10(S);
  if (I >= 0) and (I < F10.F50.F188.dep_00425DDC) then
    F10.F50.F188.dep_007E9F78(S)
  else
    dep_0072479C;
  if F2C then dep_0071D89C.FE8.dep_007893C8;
  dep_008CE498('Updating horizon texture');
  dep_0071E06C;
  dep_0071D89C.dep_0080D024;
  if F10.dep_007101F0.F144.F104 then if B then F10.dep_007101F0.F144.dep_00778268;
  F10.F50.F168.dep_0075DBC4(True, True);
  dep_008CE498('Generation finished');
end;
end.
