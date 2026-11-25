unit GB008CC794;
{$G+}
interface
uses GC008CC794;
type
TC008625E4 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: AnsiString;
  function dep_00864A80: TObject;
end;
TD = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TObject;
end;
TB = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  function V7: AnsiString; virtual;
  function dep_0051D710: TD;
end;
TA = class(TObject)
  {nothing}
  F4: Pointer;
  Pad1: array[0..$C-$8-1] of Byte;
  FC: Integer;
  F10: Integer;
  function dep_0051B760: TB;
end;
TL = class(TObject)
  procedure dep_00426354;
  procedure dep_00426410;
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$22C-$10-1] of Byte;
  F22C: Integer;
  Pad2: array[0..$244-$230-1] of Byte;
  F244: TL;
  Pad3: array[0..$254-$248-1] of Byte;
  F254: Integer;
  Pad4: array[0..$280-$258-1] of Byte;
  F280: Integer;
  procedure dep_008B0674(I: Integer);
  procedure dep_008B0654(I: Integer);
  procedure dep_008B1E1C(I: Integer);
end;
TM = class(TObject)
  procedure dep_0045A5E8(O: TObject);
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$378-5] of Byte;
  F378: TM;
  Pad1: array[0..$394-$37C-1] of Byte;
  F394: TE;
  Pad2: array[0..$3A0-$398-1] of Byte;
  F3A0: Pointer;
  Pad3: array[0..$3B0-$3A4-1] of Byte;
  F3B0: TA;
  Pad4: array[0..$3B8-$3B4-1] of Byte;
  F3B8: Byte;
  F3B9: Byte;
  function dep_008CB2E4(I: Integer): Boolean;
  procedure dep_00479174;
  procedure dep_0048BB64(const S: AnsiString);
  procedure dep_008CAA5C;
  procedure dep_008CB844(B: Boolean);
  procedure sub_008CC794(A: TA);
end;
{$A8}
implementation
function TC008625E4.dep_00864A80: TObject; begin Result := nil; end;
procedure TB.V0; begin end;
procedure TB.V1; begin end;
procedure TB.V2; begin end;
procedure TB.V3; begin end;
procedure TB.V4; begin end;
procedure TB.V5; begin end;
procedure TB.V6; begin end;
function TB.V7: AnsiString; begin Result := ''; end;
function TB.dep_0051D710: TD; begin Result := nil; end;
function TA.dep_0051B760: TB; begin Result := nil; end;
procedure TL.dep_00426354; begin end;
procedure TL.dep_00426410; begin end;
procedure TE.dep_008B0674(I: Integer); begin end;
procedure TE.dep_008B0654(I: Integer); begin end;
procedure TE.dep_008B1E1C(I: Integer); begin end;
procedure TM.dep_0045A5E8(O: TObject); begin end;
function TX.dep_008CB2E4(I: Integer): Boolean; begin Result := False; end;
procedure TX.dep_00479174; begin end;
procedure TX.dep_0048BB64(const S: AnsiString); begin end;
procedure TX.dep_008CAA5C; begin end;
procedure TX.dep_008CB844(B: Boolean); begin end;
procedure TX.sub_008CC794(A: TA);
begin
  F3B0 := A;
  if F3B9 = 1 then
    if (A.F4 = F3A0) or dep_008CB2E4(A.FC) then F3B9 := 0;
  if F3B9 = 0 then begin
    F3A0 := nil;
    dep_00479174;
    if F3B0.dep_0051B760.dep_0051D710.F60 is TC008625E4 then begin
      dep_0048BB64('Script Debuger: state = ' + TC008625E4(F3B0.dep_0051B760.dep_0051D710.F60).F8 +
        '  Prog = ' + A.dep_0051B760.V7);
      F378.dep_0045A5E8(TC008625E4(F3B0.dep_0051B760.dep_0051D710.F60).dep_00864A80);
    end else
      dep_0048BB64('Script Debuger: Prog = ' + A.dep_0051B760.V7);
    F394.F244.dep_00426354;
    F394.FC := A.FC;
    dep_008CAA5C;
    F394.dep_008B0674(A.FC + 1);
    F394.dep_008B0654(A.F10);
    with F394 do
      if F22C - F280 + 2 > F254 then dep_008B1E1C(F22C - (F254 - 1) div 2);
    F394.F244.dep_00426410;
    dep_008CB844(True);
    F3B9 := 0;
    F3B8 := 0;
    while F3B8 = 0 do dep_00900034.dep_0047C6C8;
    dep_008CB844(False);
  end;
end;
end.
