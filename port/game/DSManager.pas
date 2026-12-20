unit DSManager;
{$I oc3.inc}

{ Script compiler front end (native code 0x534DD4..0x53AD3F, VMT 0x534D78, size $4C): TDSManager, a TDSUnit that
  parses script source with a TDSPasTokenizer and drives the code generator TDSCompiler (unit dsCompiler) to
  produce a TDSProgram. Constructor, destructor, error reporting, Sub_00538998 and the class layout are checked
  against the disassembly of decomp/game-g/cossacks.exe.
  PORT: the parser routines 0x534F30..0x53A2E4 call the code generator TDSCompiler (dsCompiler, not ported yet);
  their carriers are in .local/port/bundles/DSManager.json (summary in .local/port/handoff/r14.md). Until dsCompiler
  exists they are stubs that report failure. Script objects are in-memory only (not streamed). }

interface

uses
  Classes, SysUtils, SyncObjs, dsBase, dsCommon, dsUnit, GameUnit177, DSProgram;

type
  { TDSManager (VMT 0x534D78, size $4C) }
  TDSManager = class(TDSUnit)
  public
    F38: TObject;                                { 38  TDSCompiler (dsCompiler) of the running compilation }
    F3C: TDSPasTokenizer;                        { 3C  parser of the running compilation }
    F40: TCriticalSection;                       { 40  compile lock }
    F44: TStringList;                            { 44  error messages }
    F48: Boolean;                                { 48  an error was reported }
    F49: Boolean;                                { 49  allow redeclaring script classes }
    procedure Sub_0051FCE0(A, B, C: Pointer); override;                         { $00 0x534E78  report error }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); override; { $10 0x534DD4 }
    function Sub_00534F30(const Source: string; Options: TDSFlags;
      const Header: string): TDSProgram; overload; virtual;                     { $4C 0x534F30  compile }
    function Sub_00534F30(const Source: string; Options: Cardinal;
      const Header: string): TDSProgram; overload;                              { same, options as a 4-byte value }
    destructor Destroy; override;                                                { 0x534E40 }
    procedure Sub_00534ED0(const Fmt: string; const Args: array of const);       { add an error }
    function Sub_00535774: Boolean;                                              { statement }
    function Sub_00535B90: Boolean;                                              { statement list / begin..end }
    function Sub_00536038: Boolean;                                              { const declaration }
    function Sub_005362FC: Boolean;                                              { for }
    function Sub_00536C4C: Boolean;                                              { type declaration }
    function Sub_00537364: Boolean;                                              { if }
    function Sub_00537534: Boolean;                                              { repeat }
    function Sub_00537844: Boolean;                                              { routine declaration }
    function Sub_00537CB4: Boolean;                                              { arguments declaration }
    function Sub_005380A0: Boolean;                                              { global var declaration }
    function Sub_005383B0: Boolean;                                              { local var declaration }
    function Sub_00538690: Boolean;                                              { while }
    function Sub_00538998: Boolean;                                              { ';' or end of statement }
    function Sub_005389CC: Boolean;                                              { exit / break / continue }
    function Sub_00538BDC: Boolean;                                              { try }
    function Sub_00538CBC: Boolean;                                              { case }
    function Sub_00538F84(var Value: TDSBaseObject): Boolean;                   { expression }
    function Sub_00539090(var Value: TDSBaseObject): Boolean;
    function Sub_00539318(var Value: TDSBaseObject): Boolean;
    function Sub_00539B14(var Value: TDSBaseObject): Boolean;
    function Sub_00539CD4(var Value: TDSBaseObject): Boolean;
    function Sub_00539E40(var Value: TDSBaseObject): Boolean;
    function Sub_00539FE4(var Value: TDSBaseObject): Boolean;
    function Sub_0053A2E4(Item: TDSBaseObject; var Value: TDSBaseObject): Boolean;
  end;

implementation

function PtrToStr(P: Pointer): AnsiString;
begin
  { an AnsiString passed through the untyped slot $00 }
  Result := AnsiString(PAnsiChar(P));
end;

{ TDSManager }

constructor TDSManager.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  F40 := TCriticalSection.Create;
  F44 := TStringList.Create;
  F48 := False;
  inherited Create(AName, AFlags, AOwner);
end;

destructor TDSManager.Destroy;
begin
  inherited Destroy;
  F40.Free;
  F44.Free;
end;

procedure TDSManager.Sub_0051FCE0(A, B, C: Pointer);
var
  T: TDSPasToken;
begin
  T := F3C.FPasPrevToken;
  Sub_00534ED0(PtrToStr(A), [T.FCaret.Y, T.FCaret.X, PtrToStr(B), PtrToStr(C)]);
end;

procedure TDSManager.Sub_00534ED0(const Fmt: string; const Args: array of const);
begin
  F44.Add(Format(Fmt, Args));
  F48 := True;
end;

function TDSManager.Sub_00534F30(const Source: string; Options: Cardinal; const Header: string): TDSProgram;
var
  F: TDSFlags;
begin
  Move(Options, F, SizeOf(F));
  Result := Sub_00534F30(Source, F, Header);
end;

function TDSManager.Sub_00538998: Boolean;
begin
  Result := F3C.Sub_00517DB4($13);
  if not Result then
    Result := (F3C.FPasToken.FOperator in [$13, $1B]) or (F3C.FPasToken.FKind = 1);
end;

{ PORT: the routines below need dsCompiler (TDSCompiler); stubs until it is ported. }

function TDSManager.Sub_00534F30(const Source: string; Options: TDSFlags; const Header: string): TDSProgram;
begin
  Result := nil;  { PORT: body pending (0x534F30, needs dsCompiler) }
end;

function TDSManager.Sub_00535774: Boolean;
begin
  Result := False;  { PORT: body pending (0x535774, needs dsCompiler) }
end;

function TDSManager.Sub_00535B90: Boolean;
begin
  Result := False;  { PORT: body pending (0x535B90, needs dsCompiler) }
end;

function TDSManager.Sub_00536038: Boolean;
begin
  Result := False;  { PORT: body pending (0x536038, needs dsCompiler) }
end;

function TDSManager.Sub_005362FC: Boolean;
begin
  Result := False;  { PORT: body pending (0x5362FC, needs dsCompiler) }
end;

function TDSManager.Sub_00536C4C: Boolean;
begin
  Result := False;  { PORT: body pending (0x536C4C, needs dsCompiler) }
end;

function TDSManager.Sub_00537364: Boolean;
begin
  Result := False;  { PORT: body pending (0x537364, needs dsCompiler) }
end;

function TDSManager.Sub_00537534: Boolean;
begin
  Result := False;  { PORT: body pending (0x537534, needs dsCompiler) }
end;

function TDSManager.Sub_00537844: Boolean;
begin
  Result := False;  { PORT: body pending (0x537844, needs dsCompiler) }
end;

function TDSManager.Sub_00537CB4: Boolean;
begin
  Result := False;  { PORT: body pending (0x537CB4, needs dsCompiler) }
end;

function TDSManager.Sub_005380A0: Boolean;
begin
  Result := False;  { PORT: body pending (0x5380A0, needs dsCompiler) }
end;

function TDSManager.Sub_005383B0: Boolean;
begin
  Result := False;  { PORT: body pending (0x5383B0, needs dsCompiler) }
end;

function TDSManager.Sub_00538690: Boolean;
begin
  Result := False;  { PORT: body pending (0x538690, needs dsCompiler) }
end;

function TDSManager.Sub_005389CC: Boolean;
begin
  Result := False;  { PORT: body pending (0x5389CC, needs dsCompiler) }
end;

function TDSManager.Sub_00538BDC: Boolean;
begin
  Result := False;  { PORT: body pending (0x538BDC, needs dsCompiler) }
end;

function TDSManager.Sub_00538CBC: Boolean;
begin
  Result := False;  { PORT: body pending (0x538CBC, needs dsCompiler) }
end;

function TDSManager.Sub_00538F84(var Value: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x538F84, needs dsCompiler) }
end;

function TDSManager.Sub_00539090(var Value: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x539090, needs dsCompiler) }
end;

function TDSManager.Sub_00539318(var Value: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x539318, needs dsCompiler) }
end;

function TDSManager.Sub_00539B14(var Value: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x539B14, needs dsCompiler) }
end;

function TDSManager.Sub_00539CD4(var Value: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x539CD4, needs dsCompiler) }
end;

function TDSManager.Sub_00539E40(var Value: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x539E40, needs dsCompiler) }
end;

function TDSManager.Sub_00539FE4(var Value: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x539FE4, needs dsCompiler) }
end;

function TDSManager.Sub_0053A2E4(Item: TDSBaseObject; var Value: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x53A2E4, needs dsCompiler) }
end;

end.
