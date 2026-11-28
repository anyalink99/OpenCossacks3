unit GB007C5238;
interface
type
TQ = class(TObject)
  function dep_00573A00: Integer;
  function dep_00573AD8: Integer;
end;
TR = class(TObject)
  function dep_00572B04(P: Pointer): TQ;
end;
TN = class(TObject)
  function dep_00572DF0(P: Pointer): TR;
end;
TG = class(TObject)
  function dep_00710068: TN;
end;
PG = ^TG;
TC = class(TObject)
  procedure dep_007C76B8(I: Integer);
  procedure dep_007C7300(I: Integer);
  procedure dep_007C6E28(I, J: Integer; A1, A2, A3, A4, A5, A6, A7: Integer);
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
  F64: Integer;
  F68: Integer;
  F6C: Integer;
  F70: Integer;
  F74: Integer;
  F78: Integer;
  F7C: Integer;
  F80: Integer;
  F84: Integer;
  F88: Integer;
  F8C: Integer;
  F90: Integer;
  F94: Integer;
  F98: Integer;
  F9C: Integer;
  FA0: Integer;
  FA4: Integer;
  FA8: Integer;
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
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  function V27(C: TClass): TC; virtual;
  function dep_007C32D4: Boolean;
  function sub_007C5238(P1, P2: Pointer; A1, A2, A3, A4, A5, A6, A7: Integer): TC;
end;
var dep_008FC414: PG; dep_007C3160: TClass; dep_008FC308: Integer;
implementation
function TQ.dep_00573A00: Integer; begin Result := 0; end;
function TQ.dep_00573AD8: Integer; begin Result := 0; end;
function TR.dep_00572B04(P: Pointer): TQ; begin Result := nil; end;
function TN.dep_00572DF0(P: Pointer): TR; begin Result := nil; end;
function TG.dep_00710068: TN; begin Result := nil; end;
procedure TC.dep_007C76B8(I: Integer); begin end;
procedure TC.dep_007C7300(I: Integer); begin end;
procedure TC.dep_007C6E28(I, J: Integer; A1, A2, A3, A4, A5, A6, A7: Integer); begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.V16; begin end;
procedure TX.V17; begin end;
procedure TX.V18; begin end;
procedure TX.V19; begin end;
procedure TX.V20; begin end;
procedure TX.V21; begin end;
procedure TX.V22; begin end;
procedure TX.V23; begin end;
procedure TX.V24; begin end;
procedure TX.V25; begin end;
procedure TX.V26; begin end;
function TX.V27(C: TClass): TC; begin Result := nil; end;
function TX.dep_007C32D4: Boolean; begin Result := False; end;
function TX.sub_007C5238(P1, P2: Pointer; A1, A2, A3, A4, A5, A6, A7: Integer): TC;
var R: TR; Q: TQ;
begin
  Result := nil;
  if dep_007C32D4 then
  begin
    R := dep_008FC414^.dep_00710068.dep_00572DF0(P2);
    if R <> nil then
    begin
      Q := R.dep_00572B04(P1);
      if Q <> nil then
      begin
        Result := V27(dep_007C3160);
        Result.dep_007C76B8(Q.dep_00573A00);
        Result.dep_007C7300(FA8);
        Result.dep_007C6E28(Q.dep_00573AD8, dep_008FC308, A1, A2, A3, A4, A5, A6, A7);
      end;
    end;
  end;
end;
end.
