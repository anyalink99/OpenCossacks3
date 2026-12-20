unit DSDebugger;
{$I oc3.inc}

{ Port of the native unit DSDebugger (0x0051B69C..0x0051C9F7): the script debugger interface IDSDebugger (set
  by the editor's TFormDWSDebugger, called by the DSProgram hooks 0x51D010/0x51D0C4) and the watcher TDSWatcher
  that describes the current script position (block, frame, line, column). Ported from the disassembly of
  decomp/game-g/cossacks.exe and this repository's decomp/ recovery.
  PARTIAL: the watch expression evaluator 0x51B770 and the modifier 0x51B920 (with their helpers 0x51BC1C,
  0x51BD90, 0x51C060, 0x51C44C, 0x51C844) are `PORT: TODO`: they walk the DS symbol tables (0x51F1E8..0x51FCA4)
  of a unit not ported yet. Editor-only (script debugger window); no effect on game data. }

interface

uses
  Classes, SysUtils, Variants;

type
  TDSWatcher = class;

  IDSDebugger = interface
    procedure EnterProgram(Watcher: TDSWatcher);
    procedure SourcePoint(Watcher: TDSWatcher);
    procedure LeaveProgram(Watcher: TDSWatcher);
  end;

  TDSWatcher = class(TObject)
  public
    FFrame: Pointer;                             { 04 }
    FBlock: TObject;                             { 08 }
    FLine: Integer;                              { 0C }
    FColumn: Integer;                            { 10 }
    constructor Create(ABlock, AFrame: Pointer; ALine, AColumn: Integer);      { 0x51B6FC }
    destructor Destroy; override;                                               { 0x51B738 }
    function Sub_0051B760: TObject;                                             { program object of the block (+64) }
    function Sub_0051B770(const Expr: AnsiString; var Symbol: TObject; var Value: Variant): Boolean; { Evaluate }
    function Sub_0051B920(const Expr: AnsiString; const Value: Variant): Boolean; { Modify }
    procedure Sub_0051BF44(const S: AnsiString; var AName, AIndex: AnsiString);  { split 'a[..]' }
    procedure Sub_0051BFD4(const S: AnsiString; var AName, AMembers: AnsiString); { split 'a.b' }
    property Frame: Pointer read FFrame;
    property Block: TObject read FBlock;
    property Line: Integer read FLine;
    property Column: Integer read FColumn;
  end;

{ 0x51B69C: installs the debugger }
procedure Sub_0051B69C(const Value: IDSDebugger);
{ 0x51B6E8: the installed debugger }
function Sub_0051B6E8: IDSDebugger;

var
  G00902F60: Integer;                            { unit init counter }
  G00902F64: IDSDebugger;

implementation

procedure Sub_0051B69C(const Value: IDSDebugger);
begin
  G00902F64 := Value;
end;

function Sub_0051B6E8: IDSDebugger;
begin
  Result := G00902F64;
end;

constructor TDSWatcher.Create(ABlock, AFrame: Pointer; ALine, AColumn: Integer);
begin
  FBlock := TObject(ABlock);
  FFrame := AFrame;
  FLine := ALine;
  FColumn := AColumn;
end;

destructor TDSWatcher.Destroy;
begin
  inherited Destroy;
end;

function TDSWatcher.Sub_0051B760: TObject;
begin
  if FBlock = nil then
    Result := nil
  else
    Result := TObject(PPointer(PByte(FBlock) + $64)^);   { block +64: its program }
end;

function TDSWatcher.Sub_0051B770(const Expr: AnsiString; var Symbol: TObject; var Value: Variant): Boolean;
begin
  { PORT: TODO 0x51B770 (432 bytes): split Expr (0x51BFD4, 0x51BF44), look the name up in the block's symbols
    (0x51FCA4), constants give their value, variables are read at their address (0x51BC1C) as array element
    (0x51BD90 + 0x51C060), record member (0x51C844) or plain value (0x51C44C); any exception -> False. }
  Result := False;
  Value := '';
  Symbol := nil;
end;

function TDSWatcher.Sub_0051B920(const Expr: AnsiString; const Value: Variant): Boolean;
begin
  { PORT: TODO 0x51B920 (762 bytes): the same lookup, then writes Value at the variable address by type
    (ordinal 1/2/4/8 bytes signed or unsigned, Single/Double/Extended, string, Boolean). }
  Result := False;
end;

procedure TDSWatcher.Sub_0051BF44(const S: AnsiString; var AName, AIndex: AnsiString);
begin
  if Pos('[', S) > 0 then
  begin
    AName := S;
    AIndex := S;
    Delete(AName, Pos('[', AName), Length(AName));
    Delete(AIndex, 1, Pos('[', AIndex) - 1);
  end
  else
  begin
    AName := S;
    AIndex := '';
  end;
end;

procedure TDSWatcher.Sub_0051BFD4(const S: AnsiString; var AName, AMembers: AnsiString);
begin
  if Pos('.', S) > 0 then
  begin
    AName := S;
    AMembers := S;
    Delete(AMembers, 1, Pos('.', AMembers));
    Delete(AName, Pos('.', AName), Length(AName));
  end
  else
  begin
    AName := S;
    AMembers := '';
  end;
end;

initialization
  { 0x51C9BC }
  Dec(G00902F60);
  if G00902F60 = -1 then
    G00902F64 := nil;

finalization
  { 0x51C978 }
  Inc(G00902F60);
  if G00902F60 = 0 then
    G00902F64 := nil;

end.
