unit GB00537CB4;
interface
type
  TSet32 = set of 0..31;
  TRec8 = packed record A, B: Integer; end;
  TC004229D8 = class(TObject)
    procedure V00; virtual;
    procedure V04; virtual;
    procedure V08; virtual;
    function Get(Index: Integer): AnsiString; virtual;
    procedure V10; virtual;
    function GetCount: Integer; virtual;
    function GetObject(Index: Integer): TObject; virtual;
    procedure V1C; virtual;
    procedure V20; virtual;
    procedure PutObject(Index: Integer; O: TObject); virtual;
    procedure V28; virtual;
    procedure V2C; virtual;
    procedure V30; virtual;
    procedure V34; virtual;
    function Add(const S: AnsiString): Integer; virtual;
  end;
  TQ = class(TObject)
    procedure V00; virtual;
    procedure V04; virtual;
    procedure V08; virtual;
    procedure V0C; virtual;
    procedure V10; virtual;
    procedure V14; virtual;
    procedure V18; virtual;
    procedure V1C; virtual;
    procedure V20; virtual;
    procedure V24; virtual;
    function V28(T: Integer): Boolean; virtual;
  end;
  TC00519184 = class(TObject)
    F4: AnsiString;
    F8: TSet32;
    F0C: TQ;
    F10: Integer;
    Pad0: Integer;
    F18: Variant;
    F28: Integer;
    F2C: TRec8;
  end;
  TV = class(TObject)
    procedure V00; virtual;
    procedure V04; virtual;
    procedure V08; virtual;
    procedure V0C; virtual;
    procedure V10; virtual;
    procedure V14; virtual;
    procedure V18; virtual;
    procedure V1C; virtual;
    procedure V20; virtual;
    procedure V24; virtual;
    procedure V28; virtual;
    function V2C(const S: AnsiString; F: TSet32; A: TQ; B: Integer; const R: TRec8): TObject; virtual;
  end;
  T38 = class(TObject)
    function dep_0052F550: TV;
  end;
  T24 = class(TObject)
    Pad0: Integer;
    F8: AnsiString;
    Pad1: array[$C..$14] of Byte;
    F15: TRec8;
  end;
  T3C = class(TObject)
    Pad0: array[0..$24-5] of Byte;
    F24: T24;
    function dep_00519134(K: Byte): Boolean;
    function dep_00517DB4(K: Byte): Boolean;
  end;
  TX = class(TObject)
    Pad0: array[0..$38-5] of Byte;
    F38: T38;
    F3C: T3C;
    procedure V00(const S, A: AnsiString; I: Integer); virtual;
    function dep_00519484(A: T3C; B: TV; C: Integer): TQ;
    function dep_00519638(A: T3C; B: TV; var T: Integer; var V: Variant): Boolean;
    function dep_0051FCC8(const S: AnsiString): TObject;
    function sub_00537CB4: Boolean;
  end;
implementation
uses Variants;
procedure TC004229D8.V00; begin end;
procedure TC004229D8.V04; begin end;
procedure TC004229D8.V08; begin end;
function TC004229D8.Get(Index: Integer): AnsiString; begin Result := ''; end;
procedure TC004229D8.V10; begin end;
function TC004229D8.GetCount: Integer; begin Result := 0; end;
function TC004229D8.GetObject(Index: Integer): TObject; begin Result := nil; end;
procedure TC004229D8.V1C; begin end;
procedure TC004229D8.V20; begin end;
procedure TC004229D8.PutObject(Index: Integer; O: TObject); begin end;
procedure TC004229D8.V28; begin end;
procedure TC004229D8.V2C; begin end;
procedure TC004229D8.V30; begin end;
procedure TC004229D8.V34; begin end;
function TC004229D8.Add(const S: AnsiString): Integer; begin Result := 0; end;
procedure TQ.V00; begin end;
procedure TQ.V04; begin end;
procedure TQ.V08; begin end;
procedure TQ.V0C; begin end;
procedure TQ.V10; begin end;
procedure TQ.V14; begin end;
procedure TQ.V18; begin end;
procedure TQ.V1C; begin end;
procedure TQ.V20; begin end;
procedure TQ.V24; begin end;
function TQ.V28(T: Integer): Boolean; begin Result := False; end;
procedure TV.V00; begin end;
procedure TV.V04; begin end;
procedure TV.V08; begin end;
procedure TV.V0C; begin end;
procedure TV.V10; begin end;
procedure TV.V14; begin end;
procedure TV.V18; begin end;
procedure TV.V1C; begin end;
procedure TV.V20; begin end;
procedure TV.V24; begin end;
procedure TV.V28; begin end;
function TV.V2C(const S: AnsiString; F: TSet32; A: TQ; B: Integer; const R: TRec8): TObject; begin Result := nil; end;
function T38.dep_0052F550: TV; begin Result := nil; end;
function T3C.dep_00519134(K: Byte): Boolean; begin Result := False; end;
function T3C.dep_00517DB4(K: Byte): Boolean; begin Result := False; end;
procedure TX.V00(const S, A: AnsiString; I: Integer); begin end;
function TX.dep_00519484(A: T3C; B: TV; C: Integer): TQ; begin Result := nil; end;
function TX.dep_00519638(A: T3C; B: TV; var T: Integer; var V: Variant): Boolean; begin Result := False; end;
function TX.dep_0051FCC8(const S: AnsiString): TObject; begin Result := nil; end;
function TX.sub_00537CB4: Boolean;
const SI = 'Syntax error: Line: %d, Column: %d: Invalid type';
  SA = 'Syntax error: Line: %d, Column: %d: Invalid argument';
var L: TC004229D8; Q: TQ; T14: Integer; N, N2: TC00519184; I: Integer; V: Variant;
begin
  Result := F3C.dep_00519134($14);
  L := TC004229D8.Create;
  while Result do
  begin
    repeat
      Result := F3C.dep_00517DB4(5);
      if Result then
        L.Add(F3C.F24.F8);
    until not (Result and F3C.dep_00517DB4($16));
    if not Result then Break;
    Result := False;
    if not F3C.dep_00517DB4($12) then
    begin
      V00(SI, '', 0);
      Break;
    end;
    Q := dep_00519484(F3C, F38.dep_0052F550, 0);
    if Q = nil then
    begin
      V00(SI, '', 0);
      Break;
    end;
    Result := True;
    for I := L.GetCount - 1 downto 0 do
    begin
      if dep_0051FCC8(L.Get(I)) <> nil then
      begin
        V00(SA, L.Get(I), 0);
        Result := False;
        Break;
      end;
      N := TC00519184.Create;
      N.F4 := L.Get(I);
      N.F8 := [4];
      N.F2C := F3C.F24.F15;
      L.PutObject(I, N);
    end;
    if not Result then Break;
    Result := False;
    V := Unassigned;
    T14 := 0;
    if F3C.dep_00517DB4(8) then
    begin
      if not dep_00519638(F3C, F38.dep_0052F550, T14, V) then
      begin
        V00('Syntax error: Line: %d, Column: %d: Invalid expression', '', 0);
        Break;
      end;
      if not Q.V28(T14) then
      begin
        V00(SI, '', 0);
        Break;
      end;
    end;
    for I := L.GetCount - 1 downto 0 do
    begin
      N2 := TC00519184(L.GetObject(I));
      N2.F0C := Q;
      N2.F18 := V;
      N2.F28 := T14;
    end;
    Result := True;
    for I := 0 to L.GetCount - 1 do
    begin
      N := TC00519184(L.GetObject(I));
      Result := F38.dep_0052F550.V2C(N.F4, N.F8 + [5], N.F0C, N.F10, N.F2C) <> nil;
      if not Result then
      begin
        V00(SA, '', 0);
        Break;
      end;
    end;
    Break;
  end;
  L.Free;
end;
end.
