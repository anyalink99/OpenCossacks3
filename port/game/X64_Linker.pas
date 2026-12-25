unit X64_Linker;
{$I oc3.inc}

{ Linker of the script x86 code generator (native unit X64_Linker, code 0x52E6B8..0x52EF74): TX64_Linker
  (VMT 0x52E6A8, size $10) collects one TX64_LinkerProg (VMT 0x52E5FC, a TX64_Commands with the program at +$10)
  per compiled script routine, lays out frames and parameters, encodes all of them into one TX64_InstrStream and
  installs the code in the first program. Ported from the disassembly of decomp/game-g/cossacks.exe. In memory only. }

interface

uses
  dsBase, dsCommon, DSProgram, X64_Argument, X64_Command, X64_InstrStream;

type
  TX64_Linker = class;

  { TX64_LinkerProg (VMT 0x52E5FC, size $1C) }
  TX64_LinkerProg = class(TX64_Commands)
  public
    F10: TDSBaseObject;                          { 10  program }
    F14: TX64_Linker;                            { 14 }
    F18: TX64_LinkerProg;                        { 18  previous current program }
    constructor Create(AProg: TDSBaseObject; TheLinker: TX64_Linker; APrev: TX64_LinkerProg); { 0x52E9F4 }
    destructor Destroy; override;                { 0x52EA2C }
    function Sub_0052EA54(Stream: TX64_InstrStream): Boolean;                 { emit prologue/epilogue + body }
    function Sub_0052ED60(Stream: TX64_InstrStream): Boolean;                 { always True }
    function Sub_0052EDF0: Boolean;                                           { frame and parameter layout }
    function Sub_0052EF2C(Stream: TX64_InstrStream): Boolean;                 { complete the program }
    procedure Sub_0052EF38;                                                   { reset the program }
  end;

  { TX64_Linker (VMT 0x52E6A8, size $10) }
  TX64_Linker = class(TObject)
  public
    F4: TDSList;                                 { 04  TX64_LinkerProg items }
    F8: TX64_LinkerProg;                         { 08  current }
    FC: TDSBaseObject;                           { 0C  first program (receives the code) }
    constructor Create;                          { 0x52E6B8 }
    destructor Destroy; override;                { 0x52E704 }
    procedure Sub_0052E738;                                                   { clear }
    function Sub_0052E74C(Prog: TDSBaseObject): TX64_LinkerProg;              { begin program }
    function Sub_0052E79C(Prog: TDSBaseObject): TX64_LinkerProg;              { end program }
    function Sub_0052E7BC: Boolean;                                           { link }
    function Sub_0052E890(Stream: TX64_InstrStream): Boolean;
    function Sub_0052E8CC(Stream: TX64_InstrStream): Boolean;
    function Sub_0052E908(Stream: TX64_InstrStream): Boolean;
    function Sub_0052E944: Boolean;
    procedure Sub_0052E97C;
    function Sub_0052E9A8(Prog: TDSBaseObject): TX64_LinkerProg;              { find }
    function Sub_0052E9D8(Index: Integer): TX64_LinkerProg;
    function Sub_0052E9EC: Integer;
  end;

function Sub_0052ED64(var Offset: Integer; Block: TDSProgramBlock; Arg: Pointer): Boolean;

var
  G008F6134: Boolean = False;                    { debugger hook before the prologue (never set in the game) }
  G008F6138: Boolean = False;                    { debugger hook before each return (never set in the game) }

implementation

uses
  x64_Library;

{ 0x52E6B8 }
constructor TX64_Linker.Create;
begin
  F4 := TDSList.Create;
  F8 := nil;
  inherited Create;
end;

{ 0x52E704 }
destructor TX64_Linker.Destroy;
begin
  Sub_0052E738;
  F4.Free;
  inherited Destroy;
end;

{ 0x52E738 }
procedure TX64_Linker.Sub_0052E738;
begin
  FC := nil;
  F8 := nil;
  F4.Clean;
end;

{ 0x52E74C: returns nil when the program is already registered, as in the game }
function TX64_Linker.Sub_0052E74C(Prog: TDSBaseObject): TX64_LinkerProg;
var
  R: TX64_LinkerProg;
begin
  Result := nil;
  if Sub_0052E9A8(Prog) = nil then
  begin
    R := TX64_LinkerProg.Create(Prog, Self, F8);
    Result := R;
    if R <> nil then
    begin
      F4.Sub_0089DD90(R);
      F8 := R;
      if FC = nil then
        FC := R.F10;
    end;
  end;
end;

{ 0x52E79C }
function TX64_Linker.Sub_0052E79C(Prog: TDSBaseObject): TX64_LinkerProg;
var
  R: TX64_LinkerProg;
begin
  Result := nil;
  R := Sub_0052E9A8(Prog);
  if R <> nil then
  begin
    F8 := R.F18;
    Result := R.F18;
  end;
end;

{ 0x52E7BC }
function TX64_Linker.Sub_0052E7BC: Boolean;
var
  Ok: Boolean;
  Stream: TX64_InstrStream;
  Code: Pointer;
  Size: Integer;
begin
  Ok := False;
  Stream := TX64_InstrStream.Create;
  try
    if FC <> nil then
    begin
      Ok := Sub_0052E8CC(Stream);
      if Ok then
        Ok := Sub_0052E908(Stream);
      if Ok then
        Ok := Sub_0052E944;
      if Ok then
        Ok := Sub_0052E890(Stream);
      if Ok then
      begin
        Code := nil;
        Ok := Stream.Sub_0052E2F0(Code, Size);
        if not Ok then
          Sub_0052E97C
        else
          TDSTypeCompileBase(FC).Sub_0051F8A8(Code, Size);
      end;
    end;
  finally
    Stream.Free;
  end;
  Result := Ok;
end;

{ 0x52E890 }
function TX64_Linker.Sub_0052E890(Stream: TX64_InstrStream): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := Sub_0052E9EC - 1 downto 0 do
    if not Sub_0052E9D8(I).Sub_0052ED60(Stream) then Exit;
  Result := True;
end;

{ 0x52E8CC }
function TX64_Linker.Sub_0052E8CC(Stream: TX64_InstrStream): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := Sub_0052E9EC - 1 downto 0 do
    if not Sub_0052E9D8(I).Sub_0052EF2C(Stream) then Exit;
  Result := True;
end;

{ 0x52E908 }
function TX64_Linker.Sub_0052E908(Stream: TX64_InstrStream): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := Sub_0052E9EC - 1 downto 0 do
    if not Sub_0052E9D8(I).Sub_0052EA54(Stream) then Exit;
  Result := True;
end;

{ 0x52E944 }
function TX64_Linker.Sub_0052E944: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := Sub_0052E9EC - 1 downto 0 do
    if not Sub_0052E9D8(I).Sub_0052EDF0 then Exit;
  Result := True;
end;

{ 0x52E97C }
procedure TX64_Linker.Sub_0052E97C;
var
  I: Integer;
begin
  for I := Sub_0052E9EC - 1 downto 0 do
    Sub_0052E9D8(I).Sub_0052EF38;
end;

{ 0x52E9A8 }
function TX64_Linker.Sub_0052E9A8(Prog: TDSBaseObject): TX64_LinkerProg;
var
  I: Integer;
begin
  for I := Sub_0052E9EC - 1 downto 0 do
  begin
    Result := Sub_0052E9D8(I);
    if Result.F10 = Prog then Exit;
  end;
  Result := nil;
end;

{ 0x52E9D8 }
function TX64_Linker.Sub_0052E9D8(Index: Integer): TX64_LinkerProg;
begin
  Result := TX64_LinkerProg(F4.Sub_0089DF30(Index));
end;

{ 0x52E9EC }
function TX64_Linker.Sub_0052E9EC: Integer;
begin
  Result := F4.Count;
end;

{ 0x52E9F4 (does not call the inherited constructor) }
constructor TX64_LinkerProg.Create(AProg: TDSBaseObject; TheLinker: TX64_Linker; APrev: TX64_LinkerProg);
begin
  F10 := AProg;
  F14 := TheLinker;
  F18 := APrev;
end;

{ 0x52EA2C }
destructor TX64_LinkerProg.Destroy;
begin
  inherited Destroy;
end;

{ 0x52EA54: for a TDSProgram: label of the program, a return marker if the last instruction is not one
  (Sub_0052B00C on this list), optional debugger hook (G008F6134), prologue push ebp / mov ebp,esp /
  sub esp,frame (immediate fixup 8 of the program), then every instruction of this list; each return marker
  (Kind 1) becomes an optional debugger hook (G008F6138), mov esp,ebp / pop ebp / ret n (fixup 9). }
function TX64_LinkerProg.Sub_0052EA54(Stream: TX64_InstrStream): Boolean;
var
  I: TX64Instruction;
  Prog: TDSProgram;
  K, N: Integer;
begin
  Result := False;
  if not (F10 is TDSProgram) then
  begin
    Result := True;
    Exit;
  end;
  Prog := TDSProgram(F10);
  Stream.Sub_0052C76C(Prog);
  K := F8;
  if (K = 0) or (F4[K - 1].Kind <> 1) then
    if not Sub_0052B00C(Prog, False) then Exit;
  if G008F6134 then
    if not Stream.Sub_0052AD2C(Prog, True, 0, 0) then Exit;
  { push ebp }
  Sub_005290BC(I);
  Sub_0051B584(I.Arg1, 1);
  I.Arg1.Width := 3;
  I.Arg1.Reg.Kind := 1;
  I.Arg1.Reg.Index := 5;
  I.Info := Sub_00522100.Sub_0052260C('push', @I.Arg1, @I.Arg2);
  if not Stream.Sub_00529208(I) then Exit;
  { mov ebp, esp }
  Sub_0051B584(I.Arg2, 1);
  I.Arg2.Width := 3;
  I.Arg2.Reg.Kind := 1;
  I.Arg2.Reg.Index := 4;
  I.Info := Sub_00522100.Sub_0052260C('mov.u', @I.Arg1, @I.Arg2);
  if not Stream.Sub_00529208(I) then Exit;
  { sub esp, frame }
  I.Arg1 := I.Arg2;
  Sub_0051B584(I.Arg2, 3);
  I.Arg2.Width := 3;
  I.Arg2.Symbol := Prog;
  I.Arg2.Fixup := 8;
  I.Info := Sub_00522100.Sub_0052260C('i.sub', @I.Arg1, @I.Arg2);
  if not Stream.Sub_00529208(I) then Exit;
  N := F8;
  for K := 0 to N - 1 do
  begin
    if F4[K].Kind = 1 then
    begin
      if G008F6138 then
        if not Stream.Sub_0052AD2C(Prog, True, 0, 0) then Exit;
      { mov esp, ebp }
      Sub_005290BC(I);
      Sub_0051B584(I.Arg1, 1);
      I.Arg1.Width := 3;
      I.Arg1.Reg.Kind := 1;
      I.Arg1.Reg.Index := 4;
      Sub_0051B584(I.Arg2, 1);
      I.Arg2.Width := 3;
      I.Arg2.Reg.Kind := 1;
      I.Arg2.Reg.Index := 5;
      I.Info := Sub_00522100.Sub_0052260C('mov.u', @I.Arg1, @I.Arg2);
      if not Stream.Sub_00529208(I) then Exit;
      { pop ebp }
      I.Arg1 := I.Arg2;
      Sub_0051B584(I.Arg2, 0);
      I.Info := Sub_00522100.Sub_0052260C('pop', @I.Arg1, @I.Arg2);
      if not Stream.Sub_00529208(I) then Exit;
      { ret n }
      Sub_005290BC(I);
      Sub_0051B584(I.Arg1, 3);
      I.Arg1.Width := 2;
      I.Arg1.Symbol := Prog;
      I.Arg1.Fixup := 9;
      I.Info := Sub_00522100.Sub_0052260C('ret', @I.Arg1, @I.Arg2);
      if not Stream.Sub_00529208(I) then Exit;
    end
    else if not Stream.Sub_00529208(F4[K]) then
      Exit;
  end;
  Result := True;
end;

{ 0x52ED60 }
function TX64_LinkerProg.Sub_0052ED60(Stream: TX64_InstrStream): Boolean;
begin
  Result := True;
end;

{ 0x52ED64: the game returns an uninitialised byte; callers ignore it }
function Sub_0052ED64(var Offset: Integer; Block: TDSProgramBlock; Arg: Pointer): Boolean;
var
  I, N: Integer;
  M: TDSBaseObject;
begin
  Result := False;
  N := Block.Sub_0051F980;
  for I := 0 to N - 1 do
  begin
    M := Block.Sub_0051F958(I);
    Offset := Offset + ((M.Sub_0051FBD0 + 4 - 1) and not 3);
    if not M.Sub_0051FB6C(Pointer(PtrInt(-Offset))) then Exit;
  end;
  N := Block.Sub_0051CC94;
  for I := 0 to N - 1 do
    Sub_0052ED64(Offset, TDSProgramBlock(Block.Sub_0051CC80(I)), Arg);
end;

{ 0x52EDF0 }
function TX64_LinkerProg.Sub_0052EDF0: Boolean;
var
  P: TDSProgram;
  M: TDSBaseObject;
  Off, I, N: Integer;
begin
  Result := False;
  if not (F10 is TDSProgram) then
  begin
    Result := True;
    Exit;
  end;
  P := TDSProgram(F10);
  Off := 0;
  N := P.Sub_0051F980;
  for I := 0 to N - 1 do
  begin
    M := P.Sub_0051F958(I);
    Off := Off + ((M.Sub_0051FBD0 + 4 - 1) and not 3);
    if not M.Sub_0051FB6C(Pointer(PtrInt(-Off))) then Exit;
  end;
  Sub_0052ED64(Off, P.F64, nil);
  P.Sub_0051D480(Pointer(PtrInt(Off)));
  Off := Integer(PtrInt(P.Sub_0051FBBC));
  if Sub_0051F2A8(P.FResultType) or Sub_0051F32C(P.FResultType) or
    Sub_0051F36C(P.FResultType) then
    Inc(Off);
  Off := Off shl 2;
  N := P.Sub_00520F94;
  for I := 0 to N - 1 do
  begin
    M := P.Sub_00520F58(I);
    if not M.Sub_0051FB6C(Pointer(PtrInt(Off + 8))) then Exit;
    Off := Off + ((M.Sub_0051FBD0 + 4 - 1) and not 3);
  end;
  P.Sub_0051D47C(Pointer(PtrInt(Off)));
  Result := True;
end;

{ 0x52EF2C: VMT slot $20 of the program (the stream in EDX is not used by it) }
function TX64_LinkerProg.Sub_0052EF2C(Stream: TX64_InstrStream): Boolean;
begin
  F10.Sub_0051FBA8;
  Result := True;
end;

{ 0x52EF38: VMT slot $50 }
procedure TX64_LinkerProg.Sub_0052EF38;
begin
  TDSTypeCompileBase(F10).Sub_0051F904;
end;

end.
