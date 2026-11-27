unit GB00536C4C;
interface
type
  TSet32 = set of 0..31;
  TSet56 = set of 0..55;
  TEn = (e00, e01, e02, e03, e04, e05, e06, e07, e08, e09, e10, e11, e12, e13, e14, e15,
    e16, e17, e18, e19, e20, e21, e22, e23, e24, e25, e26, e27, e28, e29, e30, e31);
  TSub = e00..e23;
  TSetE = set of TEn;
  TRec8 = packed record A, B: Integer; end;
  TE = class(TObject)
    F4: AnsiString;
    F8: TSetE;
    F0C: TObject;
    F10: Integer;
    Pad0: Integer;
    F18: Variant;
    F28: Integer;
    F2C: TRec8;
  end;
  TB = class(TObject)
    Pad0: array[0..$10-5] of Byte;
    F10: TSet32;
    Pad1: array[0..$48-$14-1] of Byte;
    F48: Integer;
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
    function V2C(const S: AnsiString; F: TSetE; A: TObject; B: Integer; const R: TRec8): TObject; virtual;
    procedure V30; virtual;
    procedure V34; virtual;
    function V38(const S: AnsiString; F: TSetE; A: Integer; const V: Variant): TObject; virtual;
    procedure V3C; virtual;
    function V40(const S: AnsiString; F: TSet32; K: Byte; Z: Integer): TB; virtual;
    function dep_0051FCB0(const S: AnsiString): TB;
    function dep_0051FC68(const S: AnsiString): TObject;
    function dep_0051FC8C(const S: AnsiString): TObject;
    function dep_00520328(const S: AnsiString): TObject;
    function dep_00520370(const S: AnsiString): TObject;
    procedure dep_00520430(Y: TObject);
    procedure dep_0052043C(Y: TObject);
  end;
  TC00517114 = class(TObject)
    Pad0: array[0..$C-5] of Byte;
    F0C: Integer;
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
    procedure V2C; virtual;
    procedure V30; virtual;
    procedure V34; virtual;
    procedure V38; virtual;
    procedure V3C; virtual;
    procedure V40; virtual;
    procedure V44; virtual;
    procedure V48; virtual;
    procedure V4C; virtual;
    constructor Create;
    function dep_0089DF30(I: Integer): TE;
    procedure dep_0089E1B4;
  end;
  T24 = class(TObject)
    Pad0: Integer;
    F8: AnsiString;
    FC: AnsiString;
  end;
  T28 = class(TObject)
    Pad0: array[0..$20-5] of Byte;
    F20: Byte;
  end;
  T2C = class(TObject)
    Pad0: Integer;
    F8: AnsiString;
  end;
  T3C = class(TObject)
    F4: TObject;
    Pad0: array[0..$24-9] of Byte;
    F24: T24;
    F28: T28;
    F2C: T2C;
    function dep_00519134(K: Byte): Boolean;
    function dep_00517DB4(K: Byte): Boolean;
  end;
  T38 = class(TObject)
    function dep_0052F550: TB;
    function dep_005300B8(T: TB; P: TObject): Boolean;
    function dep_005301BC: Boolean;
  end;
  TX = class(TObject)
    Pad0: array[0..$38-5] of Byte;
    F38: T38;
    F3C: T3C;
    Pad1: array[0..$49-$40-1] of Byte;
    F49: Boolean;
    procedure V00(const S, A: AnsiString; I: Integer); virtual;
    function dep_00519484(A: T3C; B: TB; const S: AnsiString): TB;
    function dep_0051A1E0(A: T3C; L: TC00517114; T: TB; const S7: TSet56; S4: TSet32): Boolean;
    function dep_00537844: Boolean;
    function sub_00536C4C: Boolean;
  end;
function dep_0051846C(const S: AnsiString): Byte;
implementation
uses Variants;
procedure TB.V00; begin end;
procedure TB.V04; begin end;
procedure TB.V08; begin end;
procedure TB.V0C; begin end;
procedure TB.V10; begin end;
procedure TB.V14; begin end;
procedure TB.V18; begin end;
procedure TB.V1C; begin end;
procedure TB.V20; begin end;
procedure TB.V24; begin end;
procedure TB.V28; begin end;
function TB.V2C(const S: AnsiString; F: TSetE; A: TObject; B: Integer; const R: TRec8): TObject; begin Result := nil; end;
procedure TB.V30; begin end;
procedure TB.V34; begin end;
function TB.V38(const S: AnsiString; F: TSetE; A: Integer; const V: Variant): TObject; begin Result := nil; end;
procedure TB.V3C; begin end;
function TB.V40(const S: AnsiString; F: TSet32; K: Byte; Z: Integer): TB; begin Result := nil; end;
function TB.dep_0051FCB0(const S: AnsiString): TB; begin Result := nil; end;
function TB.dep_0051FC68(const S: AnsiString): TObject; begin Result := nil; end;
function TB.dep_0051FC8C(const S: AnsiString): TObject; begin Result := nil; end;
function TB.dep_00520328(const S: AnsiString): TObject; begin Result := nil; end;
function TB.dep_00520370(const S: AnsiString): TObject; begin Result := nil; end;
procedure TB.dep_00520430(Y: TObject); begin end;
procedure TB.dep_0052043C(Y: TObject); begin end;
procedure TC00517114.V00; begin end;
procedure TC00517114.V04; begin end;
procedure TC00517114.V08; begin end;
procedure TC00517114.V0C; begin end;
procedure TC00517114.V10; begin end;
procedure TC00517114.V14; begin end;
procedure TC00517114.V18; begin end;
procedure TC00517114.V1C; begin end;
procedure TC00517114.V20; begin end;
procedure TC00517114.V24; begin end;
procedure TC00517114.V28; begin end;
procedure TC00517114.V2C; begin end;
procedure TC00517114.V30; begin end;
procedure TC00517114.V34; begin end;
procedure TC00517114.V38; begin end;
procedure TC00517114.V3C; begin end;
procedure TC00517114.V40; begin end;
procedure TC00517114.V44; begin end;
procedure TC00517114.V48; begin end;
procedure TC00517114.V4C; begin end;
constructor TC00517114.Create; begin end;
function TC00517114.dep_0089DF30(I: Integer): TE; begin Result := nil; end;
procedure TC00517114.dep_0089E1B4; begin end;
function T3C.dep_00519134(K: Byte): Boolean; begin Result := False; end;
function T3C.dep_00517DB4(K: Byte): Boolean; begin Result := False; end;
function T38.dep_0052F550: TB; begin Result := nil; end;
function T38.dep_005300B8(T: TB; P: TObject): Boolean; begin Result := False; end;
function T38.dep_005301BC: Boolean; begin Result := False; end;
procedure TX.V00(const S, A: AnsiString; I: Integer); begin end;
function TX.dep_00519484(A: T3C; B: TB; const S: AnsiString): TB; begin Result := nil; end;
function TX.dep_0051A1E0(A: T3C; L: TC00517114; T: TB; const S7: TSet56; S4: TSet32): Boolean; begin Result := False; end;
function TX.dep_00537844: Boolean; begin Result := False; end;
function dep_0051846C(const S: AnsiString): Byte; begin Result := 0; end;
function TX.sub_00536C4C: Boolean;
const
  STD = 'Syntax error: Line: %d, Column: %d: Invalid type declaraion';
  SNR = 'Syntax error: Line: %d, Column: %d: Name redeclaration';
var S8: AnsiString; Kind: Byte; T: TB; List: TC00517114; I: Integer; SK: TSub;
  X: TB; E: TE; F, Y: TObject; Op, Op2: Byte;
begin
  Result := False;
  if not F3C.dep_00519134($28) then Exit;
  if not F3C.dep_00517DB4(5) then Exit;
  S8 := F3C.F24.F8;
  X := F38.dep_0052F550.dep_0051FCB0(S8);
  if (X <> nil) and not F49 then
  begin
    V00(SNR, '', 0);
    Exit;
  end;
  if not F3C.dep_00517DB4(8) then
  begin
    V00(STD, '', 0);
    Exit;
  end;
  Kind := 3;
  if F3C.dep_00519134($2B) then
  begin
    if F3C.dep_00517DB4($E) then
    begin
      if not F3C.dep_00517DB4(3) then
      begin
        V00('Syntax error: Line: %d, Column: %d: Align size expected', '', 0);
        Exit;
      end;
      Kind := dep_0051846C(F3C.F24.FC);
      if Kind = 0 then
      begin
        V00('Syntax error: Line: %d, Column: %d: Invalid packe size', '', 0);
        Exit;
      end;
      if not F3C.dep_00517DB4($F) then
      begin
        V00('Syntax error: Line: %d, Column: %d: '')'' expected', '', 0);
        Exit;
      end;
    end
    else
      Kind := 1;
  end;
  if F3C.dep_00519134($2A) or F3C.dep_00519134($29) then
  begin
    if X = nil then
      T := F38.dep_0052F550.V40(S8, [], Kind, 0)
    else
    begin
      T := X;
      T.F48 := 0;
    end;
    if T = nil then Exit;
    SK := e12;
    List := TC00517114.Create;
    if F38.dep_005300B8(T, F3C.F4) then
    begin
      repeat
        List.V4C;
        if not dep_0051A1E0(F3C, List, T, [4..7, 27, 40, 44..46], [8]) then
        begin
          V00(STD, '', 0);
          Break;
        end;
        Result := True;
        for I := 0 to List.F0C - 1 do
        begin
          Result := False;
          E := List.dep_0089DF30(I);
          if E.F4 = '' then Break;
          F := T.dep_0051FC68(E.F4);
          if (F <> nil) and not F49 then
          begin
            V00(SNR, '', 0);
            Break;
          end;
          if F = nil then
            if e03 in E.F8 then
            begin
              if E.F18 = Unassigned then
              begin
                V00('Syntax error: Line: %d, Column: %d: Expression expected', '', 0);
                Break;
              end;
              F := T.V38(E.F4, [SK] + E.F8, E.F28, E.F18);
            end
            else
              F := T.V2C(E.F4, [SK] + E.F8, E.F0C, E.F10, E.F2C);
          if F = nil then
          begin
            V00('Syntax error: Line: %d, Column: %d: Unknown error category', '', 0);
            Break;
          end;
          Result := True;
        end;
        if not Result then Break;
        Result := False;
        if F3C.dep_00519134($2E) then
          SK := e12
        else if F3C.dep_00519134($2C) then
          SK := e14
        else if F3C.dep_00519134($2D) then
          SK := e13;
        Op := F3C.F28.F20;
        if Op in [4..7] then
        begin
          if 2 in T.F10 then
          begin
            T.F10 := T.F10 - [2];
            Op2 := F3C.F28.F20;
            if Op2 in [6..7] then
            begin
              case Op2 of
                6: Y := T.dep_00520328(F3C.F2C.F8);
              else
                Y := T.dep_00520370(F3C.F2C.F8);
              end;
              if Y <> nil then
              begin
                T.dep_0052043C(Y);
                Y.Destroy;
              end;
            end
            else
            begin
              Y := T.dep_0051FC8C(F3C.F2C.F8);
              if Y <> nil then
              begin
                T.dep_00520430(Y);
                Y.Destroy;
              end;
            end;
            if not dep_00537844 then Break;
            T.F10 := T.F10 + [2];
          end
          else
            if not dep_00537844 then Break;
        end
        else if Op = $28 then
          if not sub_00536C4C then Break;
        Result := F3C.dep_00519134($1B);
      until Result;
      if Result then
      begin
        T.V20;
        Result := F38.dep_005301BC;
      end;
    end;
    if not Result then
    begin
      V00(STD, '', 0);
      T.Free;
    end;
    List.dep_0089E1B4;
    Exit;
  end;
  if F3C.F28.F20 = $1C then
  begin
    if X = nil then
      X := dep_00519484(F3C, F38.dep_0052F550, S8);
    if X <> nil then
    begin
      Result := True;
      Exit;
    end;
  end;
  V00(STD, '', 0);
  Result := False;
end;
end.
