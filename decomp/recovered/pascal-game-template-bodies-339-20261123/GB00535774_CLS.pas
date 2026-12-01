unit GB00535774_CLS;

{ _Unit377 (DScript compiler front end): TDSManager.ParseStatement (00535774) compiles one statement of the
  current routine: a begin..end block ($1A .. $1B), an identifier statement (an assignment or call: the
  expression must not be a bare value, reported as "Invalid expression"), an empty statement ($13), or a
  statement introduced by a keyword token (case on the token type), each handed to its own parse method;
  any other token is reported as "Unknown Token". }

interface

uses
  Classes, SyncObjs;

type
  { dsBase.TDSBaseObject (size 0x18): virtual slot 0 is the error report, forwarded to the owner (0x51FCE0) }
  TDSBaseObject = class(TObject)
  private
    FName: string;                                      { 04 }
    FOwner: TDSBaseObject;                              { 08 }
    FC: Integer;                                        { 0C }
    FFlags: Integer;                                    { 10 }
    F14: Pointer;                                       { 14 }
  public
    procedure Error(const Msg: string; Line: Integer = 0; Column: Integer = 0); virtual;
  end;

  { dsBase.TDSTypeBase and TDSUnit (size 0x38), fields as accepted in round 246 }
  TDSTypeBase = class(TDSBaseObject)
  private
    F18: TObject;
    F1C: TObject;
    F20: TObject;
    F24: TObject;
    F28: Integer;
    F2C: Boolean;
    F2D: Boolean;
    F30: Pointer;
  end;

  TDSUnit = class(TDSTypeBase)
  private
    F34: TObject;
  end;

{$A-}
  { dsCommon.TDSToken (VMT 0x517228, size 0x20; the unit is compiled with $A-) }
  TDSToken = class(TObject)
  private
    F04: Integer;
    FText: string;
    F0C: Integer;
    F10: Integer;
    FKind: Byte;                                        { 14 }
    FColumn: Integer;                                   { 15 }
    FLine: Integer;                                     { 19 }
    F1D: Byte;
    F1E: Word;
  end;

  { dsCommon.TDSPasToken (VMT 0x518788, size 0x24) }
  TDSPasToken = class(TDSToken)
  private
    FType: Byte;                                        { 20 }
  end;
{$A+}

  { dsCommon.TDSTokenizer (VMT 0x517298, size 0x24; virtual slot 2 = constructor 0x517364) }
  TDSTokenizer = class(TObject)
  private
    FSource: string;                                    { 04 }
    FLine: Integer;                                     { 08 }
    FColumn: Integer;                                   { 0C }
    F10: Integer;
    F14: Integer;
    F18: TObject;
    F1C: TObject;
    F20: TObject;
  public
    procedure dep_00517C98;                             { NextToken }
  end;

  { dsCommon.TDSPasTokenizer (VMT 0x5187E8, size 0x30) }
  TDSPasTokenizer = class(TDSTokenizer)
  private
    FToken: TDSToken;                                   { 24 }
    FLastToken: TDSPasToken;                            { 28 }
  public
    function dep_00519134(Kind: Byte): Boolean;         { TokenIs }
  end;

  { _Unit376.TDSCompiler (VMT 0x52F1CC): the code generator of the current routine }
  TDSCompiler = class(TDSBaseObject)
  public
    function dep_00534988(Flag: Boolean; Line, Column: Integer): Boolean;   { start a statement at Line/Column }
    function dep_00534C80: Boolean;
    function dep_00534CB4: Boolean;
  end;

  { _Unit377.TDSManager (VMT 0x534D78, size 0x4C): fields from the constructor 0x534DD4; methods are the 29 routines of
    _Unit377 in MAP order (0x534DD4 constructor override of slot 4, 0x534E40 Destroy, 0x534E78 = Error override of slot 0,
    0x534F30 = new virtual slot 19); member positions do not change this body unless Error sits at 55..62 mod 64 }
  TDSManager = class(TDSUnit)
  private
    FCompiler: TDSCompiler;                             { 38 }
    FParser: TDSPasTokenizer;                           { 3C }
    FLock: TCriticalSection;                            { 40 }
    FLines: TStringList;                                { 44 }
    FErrors: Boolean;                                   { 48 }
  public
    procedure dep_00534DD4;
    procedure dep_00534E40;
    procedure Error(const Msg: string; Line: Integer = 0; Column: Integer = 0); override;
    procedure dep_00534ED0;
    procedure dep_00534F30;
    function ParseStatement: Boolean;
    function dep_00535B90: Boolean;
    procedure dep_00536038;
    function dep_005362FC: Boolean;
    procedure dep_00536C4C;
    function dep_00537364: Boolean;
    function dep_00537534: Boolean;
    procedure dep_00537844;
    function dep_00537CB4: Boolean;
    function dep_005380A0: Boolean;
    function dep_005383B0: Boolean;
    function dep_00538690: Boolean;
    procedure dep_00538998;
    function dep_005389CC: Boolean;
    function dep_00538BDC: Boolean;
    function dep_00538CBC: Boolean;
    function dep_00538F84(var Value: TDSBaseObject): Boolean;   { parse an expression }
    procedure dep_00539090;
    procedure dep_00539318;
    procedure dep_00539B14;
    procedure dep_00539CD4;
    procedure dep_00539E40;
    procedure dep_00539FE4;
    procedure dep_0053A2E4;
  end;

function dep_0051F238(Obj: TDSBaseObject): Boolean;   { the object is a value (kind 7) }

implementation

const
  SInvalidExpression = 'Syntax error: Line: %d, Column: %d: Invalid expression';

procedure TDSBaseObject.Error(const Msg: string; Line: Integer; Column: Integer); begin end;
procedure TDSTokenizer.dep_00517C98; begin end;
function TDSPasTokenizer.dep_00519134(Kind: Byte): Boolean; begin Result := False; end;
function TDSCompiler.dep_00534988(Flag: Boolean; Line, Column: Integer): Boolean; begin Result := False; end;
function TDSCompiler.dep_00534C80: Boolean; begin Result := False; end;
function TDSCompiler.dep_00534CB4: Boolean; begin Result := False; end;
procedure TDSManager.Error(const Msg: string; Line: Integer; Column: Integer); begin end;
function TDSManager.dep_00535B90: Boolean; begin Result := False; end;
function TDSManager.dep_005362FC: Boolean; begin Result := False; end;
function TDSManager.dep_00537364: Boolean; begin Result := False; end;
function TDSManager.dep_00537534: Boolean; begin Result := False; end;
function TDSManager.dep_00537CB4: Boolean; begin Result := False; end;
function TDSManager.dep_005380A0: Boolean; begin Result := False; end;
function TDSManager.dep_005383B0: Boolean; begin Result := False; end;
function TDSManager.dep_00538690: Boolean; begin Result := False; end;
function TDSManager.dep_005389CC: Boolean; begin Result := False; end;
function TDSManager.dep_00538BDC: Boolean; begin Result := False; end;
function TDSManager.dep_00538CBC: Boolean; begin Result := False; end;
function TDSManager.dep_00538F84(var Value: TDSBaseObject): Boolean; begin Result := False; end;
procedure TDSManager.dep_00534DD4; begin end;
procedure TDSManager.dep_00534E40; begin end;
procedure TDSManager.dep_00534ED0; begin end;
procedure TDSManager.dep_00534F30; begin end;
procedure TDSManager.dep_00536038; begin end;
procedure TDSManager.dep_00536C4C; begin end;
procedure TDSManager.dep_00537844; begin end;
procedure TDSManager.dep_00538998; begin end;
procedure TDSManager.dep_00539090; begin end;
procedure TDSManager.dep_00539318; begin end;
procedure TDSManager.dep_00539B14; begin end;
procedure TDSManager.dep_00539CD4; begin end;
procedure TDSManager.dep_00539E40; begin end;
procedure TDSManager.dep_00539FE4; begin end;
procedure TDSManager.dep_0053A2E4; begin end;
function dep_0051F238(Obj: TDSBaseObject): Boolean; begin Result := False; end;

{ Compiles one statement. A begin..end block returns from inside its branch (Result := True; Exit), every other
  statement falls through to the common Result := True at the end. Register note (measured, wave8/CLS): dcc32 ranks
  Self, Token and the byte Result by reference weight; with the shared Result := True at routine level, Result
  outweighs Token and the allocation is Self esi / Token edi / Result bl as in the native code. }
function TDSManager.ParseStatement: Boolean;
var
  Token: TDSPasToken;
  Value: TDSBaseObject;
begin
  Result := False;
  if FParser.dep_00519134($1A) then
  begin
    if not (FCompiler.dep_00534C80 and dep_00535B90 and FParser.dep_00519134($1B) and
      FCompiler.dep_00534CB4) then
      Exit;
    Result := True;
    Exit;
  end
  else
  begin
    Token := FParser.FLastToken;
    if Token.FKind = 5 then
    begin
      if not (FCompiler.dep_00534988(False, Token.FLine, Token.FColumn) and FCompiler.dep_00534C80 and
        dep_00538F84(Value)) then
        Exit;
      if dep_0051F238(Value) then
      begin
        Error(SInvalidExpression);
        Exit;
      end;
      if not FCompiler.dep_00534CB4 then
        Exit;
    end
    else if Token.FKind <> $13 then
      case Token.FType of
        37:
          if not dep_00538BDC then
            Exit;
        20:
          if not (FCompiler.dep_00534988(False, Token.FLine, Token.FColumn) and dep_00537CB4) then
            Exit;
        21:
          if not (FCompiler.dep_00534988(False, Token.FLine, Token.FColumn) and dep_005380A0) then
            Exit;
        22:
          if not (FCompiler.dep_00534988(False, Token.FLine, Token.FColumn) and dep_005383B0) then
            Exit;
        11:
          if not (FCompiler.dep_00534988(False, Token.FLine, Token.FColumn) and dep_005362FC) then
            Exit;
        9:
          if not (FCompiler.dep_00534988(False, Token.FLine, Token.FColumn) and dep_00537534) then
            Exit;
        8:
          if not (FCompiler.dep_00534988(False, Token.FLine, Token.FColumn) and dep_00538690) then
            Exit;
        17:
          if not (FCompiler.dep_00534988(False, Token.FLine, Token.FColumn) and dep_00537364) then
            Exit;
        2:
          if not (FCompiler.dep_00534988(False, Token.FLine, Token.FColumn) and dep_00538CBC) then
            Exit;
        1, 12, 13:
          if not (FCompiler.dep_00534988(False, Token.FLine, Token.FColumn) and dep_005389CC) then
            Exit;
        48:
          begin
            if not FCompiler.dep_00534988(True, Token.FLine, Token.FColumn) then
              Exit;
            FParser.dep_00517C98;
          end;
        47:
          begin
            if not (FCompiler.dep_00534988(False, Token.FLine, Token.FColumn) and FCompiler.dep_00534C80 and
              dep_00538F84(Value)) then
              Exit;
            if dep_0051F238(Value) then
            begin
              Error(SInvalidExpression);
              Exit;
            end;
            if not FCompiler.dep_00534CB4 then
              Exit;
          end;
      else
        Error('Syntax error: Line: %d, Column: %d: Unknown Token');
        Exit;
      end;
  end;
  Result := True;
end;

end.
