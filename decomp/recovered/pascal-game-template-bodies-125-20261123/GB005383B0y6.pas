unit GB005383B0y6;
interface
type
TS4 = set of (s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19, s20, s21, s22, s23, s24, s25, s26, s27, s28, s29, s30, s31);
TSL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
  function V6(I: Integer): TObject; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9(I: Integer; O: TObject); virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  function V14(const S: AnsiString): Integer; virtual;
  constructor dep_00404544;
end;
TSLC = class of TSL;
TRec = packed record A, B: Integer; end;
T24 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..8] of Byte;
  F15: TRec;
end;
T3C = class(TObject)
  Pad0: array[0..$1F] of Byte;
  F24: T24;
  function dep_00519134(B: Byte): Boolean;
  function dep_00517DB4(B: Byte): Boolean;
end;
TQ = class(TObject)
  function dep_0051F238: Boolean;
end;
T38 = class(TObject)
  Pad0: array[0..$23] of Byte;
  F28: TQ;
  function dep_0052F550: TObject;
  function dep_00530C48(const S: AnsiString; C: TS4; P: TObject; N: Integer; const R: TRec): TObject;
  function dep_00534C80: Boolean;
  function dep_00534510(Q: TQ): Boolean;
  function dep_0053464C(O: TObject; Q: TQ): Boolean;
  function dep_00534CB4: Boolean;
end;
TV2 = class(TObject)
  procedure V0(const Msg: AnsiString; P: Word; N: Integer); virtual;
end;
TV = class(TObject)
  Pad0: array[0..$33] of Byte;
  F38: T38;
  F3C: T3C;
  procedure V0(const Msg: AnsiString; const S: AnsiString; N: Integer); virtual;
  function dep_00519484(A: T3C; B: TObject; N: Integer): TObject;
  function dep_00538F84(var Q: TQ): Boolean;
  function sub_005383B0: Boolean;
end;
var dep_004229D8: TSLC;
const SInv = 'Syntax error: Line: %d, Column: %d: Invalid type';
implementation
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
function TSL.V3(I: Integer): AnsiString; begin Result := ''; end;
procedure TSL.V4; begin end;
function TSL.V5: Integer; begin Result := 0; end;
function TSL.V6(I: Integer): TObject; begin Result := nil; end;
procedure TSL.V7; begin end;
procedure TSL.V8; begin end;
procedure TSL.V9(I: Integer; O: TObject); begin end;
procedure TSL.V10; begin end;
procedure TSL.V11; begin end;
procedure TSL.V12; begin end;
procedure TSL.V13; begin end;
function TSL.V14(const S: AnsiString): Integer; begin Result := 0; end;
constructor TSL.dep_00404544; begin end;
function T3C.dep_00519134(B: Byte): Boolean; begin Result := False; end;
function T3C.dep_00517DB4(B: Byte): Boolean; begin Result := False; end;
function TQ.dep_0051F238: Boolean; begin Result := False; end;
function T38.dep_0052F550: TObject; begin Result := nil; end;
function T38.dep_00530C48(const S: AnsiString; C: TS4; P: TObject; N: Integer; const R: TRec): TObject; begin Result := nil; end;
function T38.dep_00534C80: Boolean; begin Result := False; end;
function T38.dep_00534510(Q: TQ): Boolean; begin Result := False; end;
function T38.dep_0053464C(O: TObject; Q: TQ): Boolean; begin Result := False; end;
function T38.dep_00534CB4: Boolean; begin Result := False; end;
procedure TV2.V0(const Msg: AnsiString; P: Word; N: Integer); begin end;
procedure TV.V0(const Msg: AnsiString; const S: AnsiString; N: Integer); begin end;
function TV.dep_00519484(A: T3C; B: TObject; N: Integer): TObject; begin Result := nil; end;
function TV.dep_00538F84(var Q: TQ): Boolean; begin Result := False; end;
function TV.sub_005383B0: Boolean;
var L: TSL; P: TObject; Q: TQ; I: Integer; O: TObject;
begin
  Result := F3C.dep_00519134(22);
  L := dep_004229D8.dep_00404544;
  while Result do begin
    repeat
      Result := F3C.dep_00517DB4(5);
      if Result then
        L.V14(F3C.F24.F8);
    until (Result = False) or not F3C.dep_00517DB4(22);
    if Result = False then
      Break;
    Result := False;
    if not F3C.dep_00517DB4(18) then begin
      V0(SInv, '', 0);
      Break;
    end;
    P := dep_00519484(F3C, F38.dep_0052F550, 0);
    if P = nil then begin
      TV2(Self).V0(SInv, 0, 0);
      Break;
    end;
    Result := True;
    for I := L.V5 - 1 downto 0 do begin
      O := F38.dep_00530C48(L.V3(I), [], P, 0, F3C.F24.F15);
      if O = nil then begin
        V0('Syntax error: Line: %d, Column: %d: Can''t create variable %s', L.V3(I), 0);
        Result := False;
        Break;
      end;
      L.V9(I, O);
    end;
    if not Result then
      Break;
    Result := False;
    if F3C.dep_00517DB4(8) then begin
      if not F38.dep_00534C80 then
        Break;
      if not dep_00538F84(Q) then
        Break;
      if Q.dep_0051F238 then begin
        if not F38.dep_00534510(Q) then
          Break;
        Q := F38.F28;
      end;
      Result := True;
      for I := L.V5 - 1 downto 0 do begin
        O := L.V6(I);
        if not F38.dep_0053464C(O, Q) then begin
          Result := False;
          Break;
        end;
      end;
      if not Result then
        Break;
      Result := False;
      if not F38.dep_00534CB4 then
        Break;
    end;
    Result := True;
    Break;
  end;
  L.Free;
end;
end.
