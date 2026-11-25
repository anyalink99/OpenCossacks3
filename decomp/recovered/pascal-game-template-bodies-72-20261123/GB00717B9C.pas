unit GB00717B9C;
{$G+}
interface
uses GC00717B9C;
type
TS = set of 0..7;
TB = class;
TEv = procedure(Sender: TB) of object;
TB = class(TObject)
  Pad0: array[0..$F8-5] of Byte;
  FF8: TEv;
  procedure D0; virtual; abstract;
  procedure D1; virtual; abstract;
  procedure D2; virtual; abstract;
  procedure D3; virtual; abstract;
  procedure D4; virtual; abstract;
  procedure D5; virtual; abstract;
  procedure D6; virtual; abstract;
  procedure D7; virtual; abstract;
  procedure D8; virtual; abstract;
  procedure D9; virtual; abstract;
  procedure D10; virtual; abstract;
  procedure D11; virtual; abstract;
  procedure D12; virtual; abstract;
  procedure D13; virtual; abstract;
  procedure D14; virtual; abstract;
  procedure D15; virtual; abstract;
  procedure D16; virtual; abstract;
  procedure D17; virtual; abstract;
  procedure D18; virtual; abstract;
  procedure D19; virtual; abstract;
  procedure D20; virtual; abstract;
  procedure D21; virtual; abstract;
  procedure D22; virtual; abstract;
  procedure D23; virtual; abstract;
  procedure D24; virtual; abstract;
  procedure D25; virtual; abstract;
  procedure D26; virtual; abstract;
  procedure D27; virtual; abstract;
  procedure D28; virtual; abstract;
  procedure D29; virtual; abstract;
  procedure D30; virtual; abstract;
  procedure D31; virtual; abstract;
  procedure D32; virtual; abstract;
  procedure V84(A, B: Integer; C, D: Integer); virtual; abstract;
  procedure dep_004765D8(V: Byte);
  procedure dep_004765AC(S: TS);
  function dep_00492324: Integer;
end;
T30 = class(TObject)
  Pad0: array[0..$66-5] of Byte;
  F66: Boolean;
  procedure dep_0057B814(B: TB);
end;
T54 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: T30;
  function dep_0057C5A4: TB;
  procedure dep_0057C5C8(V: Integer);
  procedure dep_0057C668(V: Byte);
end;
T50 = class(TObject)
  Pad0: array[0..$19C-5] of Byte;
  F19C: Byte;
end;
T148 = class(TObject)
  procedure dep_005D1EE8;
end;
T34 = class(TObject)
  Pad0: array[0..$148-5] of Byte;
  F148: T148;
end;
T58 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: T34;
end;
TX = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: T50;
  F54: T54;
  F58: T58;
  procedure sub_00717B9C(V: Byte);
end;
implementation
procedure TB.dep_004765D8(V: Byte); begin end;
procedure TB.dep_004765AC(S: TS); begin end;
function TB.dep_00492324: Integer; begin Result := 0; end;
procedure T30.dep_0057B814(B: TB); begin end;
function T54.dep_0057C5A4: TB; begin Result := nil; end;
procedure T54.dep_0057C5C8(V: Integer); begin end;
procedure T54.dep_0057C668(V: Byte); begin end;
procedure T148.dep_005D1EE8; begin end;
procedure TX.sub_00717B9C(V: Byte);
var B: Boolean; M: TEv;
begin
  if (F54 <> nil) and (F54.dep_0057C5A4 <> nil) then begin
    if (V <> 0) and (V <> F50.F19C) then begin
      M := F54.dep_0057C5A4.FF8;
      F54.dep_0057C5A4.FF8 := nil;
      F54.dep_0057C5C8(0);
      if (F50.F19C = 3) and F54.F30.F66 then B := True else B := False;
      if V = 1 then begin
        F54.dep_0057C5A4.dep_004765D8(2);
        F54.dep_0057C5A4.dep_004765AC([0, 1, 2]);
        F54.dep_0057C668(1);
      end else if V = 2 then begin
        F54.dep_0057C5A4.dep_004765D8(0);
        F54.dep_0057C5A4.dep_004765AC([]);
        F54.dep_0057C668(1);
        if B then F54.dep_0057C5A4.V84(0, 0, dep_00900038.dep_0047A1D0, dep_00900038.dep_0047A1C4);
      end else if V = 3 then begin
        F54.dep_0057C5A4.dep_004765D8(0);
        F54.dep_0057C5A4.dep_004765AC([]);
        F54.F30.dep_0057B814(F54.dep_0057C5A4);
        F54.dep_0057C668(2);
      end;
      F54.dep_0057C5C8(F54.dep_0057C5A4.dep_00492324);
      F54.dep_0057C5A4.FF8 := M;
      M(F54.dep_0057C5A4);
      if F58 <> nil then F58.F34.F148.dep_005D1EE8;
    end;
    F50.F19C := V;
  end;
end;
end.
