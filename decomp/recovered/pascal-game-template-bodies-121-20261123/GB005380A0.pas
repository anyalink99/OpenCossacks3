unit GB005380A0;
interface
type
TSL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Get(Index: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function GetCount: Integer; virtual;
  function GetObject(Index: Integer): TObject; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure PutObject(Index: Integer; O: TObject); virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  function Add(const S: AnsiString): Integer; virtual;
  constructor dep_00404544;
end;
TSLC = class of TSL;
TTy = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  function GetSize: Integer; virtual;
end;
TTok = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
end;
TPr = class(TObject)
  Pad0: array[0..$1F] of Byte;
  F24: TTok;
  function dep_00519134(B: Byte): Boolean;
  function dep_00517DB4(B: Byte): Boolean;
end;
TCt = class(TObject)
  Pad0: array[0..$23] of Byte;
  F28: Pointer;
  function dep_0052F550(X: Single): TObject;
  function dep_00534C80: Boolean;
  function dep_00534510(P: Pointer): Boolean;
  function dep_0053464C(O: TObject; P: Pointer): Boolean;
  function dep_00534CB4: Boolean;
end;
TV005380A0 = class(TObject)
  Pad0: array[0..$33] of Byte;
  F38: TCt;
  F3C: TPr;
  procedure Err(const Fmt, S: AnsiString; X: Integer); virtual;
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
  function V48(const Name: AnsiString; T: TTy; P: Pointer): TObject; virtual;
  function dep_00519484(Pr: TPr; O: TObject): TTy;
  function dep_0051FCC8(const S: AnsiString): TObject;
  function dep_00538F84(var P: Pointer): Boolean;
  function sub_005380A0: Boolean;
end;
var dep_004229D8: TSLC;
function dep_00402E7C(Size: Integer): Pointer;
procedure dep_00402EAC(P: Pointer);
procedure dep_004039EC(P: Pointer; Count: Integer; V: Byte);
function dep_0051F238(P: Pointer): Boolean;
implementation
function dep_00402E7C(Size: Integer): Pointer; begin Result := nil; end;
procedure dep_00402EAC(P: Pointer); begin end;
procedure dep_004039EC(P: Pointer; Count: Integer; V: Byte); begin end;
function dep_0051F238(P: Pointer): Boolean; begin Result := False; end;
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
function TSL.Get(Index: Integer): AnsiString; begin end;
procedure TSL.V4; begin end;
function TSL.GetCount: Integer; begin Result := 0; end;
function TSL.GetObject(Index: Integer): TObject; begin Result := nil; end;
procedure TSL.V7; begin end;
procedure TSL.V8; begin end;
procedure TSL.PutObject(Index: Integer; O: TObject); begin end;
procedure TSL.V10; begin end;
procedure TSL.V11; begin end;
procedure TSL.V12; begin end;
procedure TSL.V13; begin end;
function TSL.Add(const S: AnsiString): Integer; begin Result := 0; end;
constructor TSL.dep_00404544; begin end;
procedure TTy.V0; begin end;
procedure TTy.V1; begin end;
function TTy.GetSize: Integer; begin Result := 0; end;
function TPr.dep_00519134(B: Byte): Boolean; begin Result := False; end;
function TPr.dep_00517DB4(B: Byte): Boolean; begin Result := False; end;
function TCt.dep_0052F550(X: Single): TObject; begin Result := nil; end;
function TCt.dep_00534C80: Boolean; begin Result := False; end;
function TCt.dep_00534510(P: Pointer): Boolean; begin Result := False; end;
function TCt.dep_0053464C(O: TObject; P: Pointer): Boolean; begin Result := False; end;
function TCt.dep_00534CB4: Boolean; begin Result := False; end;
procedure TV005380A0.Err(const Fmt, S: AnsiString; X: Integer); begin end;
procedure TV005380A0.V1; begin end;
procedure TV005380A0.V2; begin end;
procedure TV005380A0.V3; begin end;
procedure TV005380A0.V4; begin end;
procedure TV005380A0.V5; begin end;
procedure TV005380A0.V6; begin end;
procedure TV005380A0.V7; begin end;
procedure TV005380A0.V8; begin end;
procedure TV005380A0.V9; begin end;
procedure TV005380A0.V10; begin end;
procedure TV005380A0.V11; begin end;
procedure TV005380A0.V12; begin end;
procedure TV005380A0.V13; begin end;
procedure TV005380A0.V14; begin end;
procedure TV005380A0.V15; begin end;
procedure TV005380A0.V16; begin end;
procedure TV005380A0.V17; begin end;
function TV005380A0.V48(const Name: AnsiString; T: TTy; P: Pointer): TObject; begin Result := nil; end;
function TV005380A0.dep_00519484(Pr: TPr; O: TObject): TTy; begin Result := nil; end;
function TV005380A0.dep_0051FCC8(const S: AnsiString): TObject; begin Result := nil; end;
function TV005380A0.dep_00538F84(var P: Pointer): Boolean; begin Result := False; end;
function TV005380A0.sub_005380A0: Boolean;
var L: TSL; T: TTy; Q: Pointer; P: Pointer; I: Integer; O: TObject;
begin
  Result := F3C.dep_00519134($15);
  L := dep_004229D8.dep_00404544;
  while Result do
  begin
    repeat
      Result := F3C.dep_00517DB4(5);
      if Result then L.Add(F3C.F24.F8);
    until not (Result and F3C.dep_00517DB4($16));
    if not Result then Break;
    Result := False;
    if not F3C.dep_00517DB4($12) then Break;
    T := dep_00519484(F3C, F38.dep_0052F550(0));
    if T = nil then
    begin
      Err('Syntax error: Line: %d, Column: %d: Invalid type', '', 0);
      Break;
    end;
    Result := True;
    for I := L.GetCount - 1 downto 0 do
    begin
      O := dep_0051FCC8(L.Get(I));
      if O = nil then
      begin
        P := dep_00402E7C(T.GetSize);
        FillChar(P^, T.GetSize, 0);
        O := V48(L.Get(I), T, P);
      end;
      if O = nil then
      begin
        dep_00402EAC(P);
        Err('Syntax error: Line: %d, Column: %d: Can''t create variable %s', L.Get(I), 0);
        Result := False;
        Break;
      end;
      L.PutObject(I, O);
    end;
    if not Result then Break;
    Result := False;
    if F3C.dep_00517DB4(8) then
    begin
      if not F38.dep_00534C80 then Break;
      if not dep_00538F84(Q) then Break;
      if dep_0051F238(Q) then
      begin
        if not F38.dep_00534510(Q) then Break;
        Q := F38.F28;
      end;
      Result := True;
      for I := L.GetCount - 1 downto 0 do
      begin
        O := L.GetObject(I);
        if not F38.dep_0053464C(O, Q) then
        begin
          Result := False;
          Break;
        end;
      end;
      if not Result then Break;
      Result := False;
      if not F38.dep_00534CB4 then Break;
    end;
    Result := True;
    Break;
  end;
  L.Free;
end;
end.
