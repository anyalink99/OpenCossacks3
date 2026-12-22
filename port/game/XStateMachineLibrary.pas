unit XStateMachineLibrary;
{$I oc3.inc}

{ Library of the loaded state machines (.aix files) and their argument descriptions (native unit XStateMachineLibrary,
  code 0x56A790..0x56ADE3). Field layout from port\decl\XStateMachineLibrary.pas; every routine written from the
  disassembly of decomp/game-g/cossacks.exe. The argument file (Sub_0056AC40 / Sub_0056AAD4) is a parser tree:
  one "*" node per machine with fn (file name), id (index) and info (argument descriptions). }

interface

uses
  Classes, SysUtils, OSWPersistentClasses, OSWSerializer, OSWApplicationFileIO, XStateMachine;

type
  TXStateMachineLibrary = class(TObject)
  public
    FStateMachines: TPersistentObjectList;       { 04 TXStateMachine }
    FStateMachineArgs: TPersistentObjectList;    { 08 TXStateMachineArgs }
    constructor Create;                                              { 0x56A790 }
    destructor Destroy; override;                                    { 0x56A7E4 }
    procedure Sub_0056A820;                                          { free the items of both lists }
    function Sub_0056A838(const AName: AnsiString): TXStateMachine;  { find, else load }
    function Sub_0056A880(const AName: AnsiString): TXStateMachine;  { find (nil) }
    function Sub_0056A8A0(Index: Integer): TXStateMachine;           { machine (nil out of range) }
    function Sub_0056A8BC: Integer;                                  { add an empty machine, its index }
    function Sub_0056A8F8: TXStateMachine;                           { add an empty machine }
    function Sub_0056A934: Integer;                                  { machine count }
    function Sub_0056A93C(const AName: AnsiString): Integer;         { index by file name (SameText) }
    function Sub_0056A984(Machine: TObject): Integer;                { index of a machine }
    function Sub_0056A9B4(Index: Integer): TXStateMachine;           { reload a machine }
    function Sub_0056AA4C(const AName: AnsiString): TXStateMachine;  { reload by name }
    procedure Sub_0056AA68;                                          { reload all }
    procedure Sub_0056AA8C;                                          { clear all argument descriptions }
    function Sub_0056AAB8(Index: Integer): TXStateMachineArgs;       { arguments (nil out of range) }
    procedure Sub_0056AAD4(Node: TOSWParserStruct);                  { read the argument tree }
    procedure Sub_0056ABDC(Stream: TStream; Binary: Boolean);        { read the argument file }
    procedure Sub_0056AC40(Node: TOSWParserStruct);                  { write the argument tree }
    procedure Sub_0056AD00(Stream: TStream; Binary: Boolean);        { write the argument file }
    procedure Sub_0056AD58(const FileName: AnsiString);              { write the argument file (text) }
  end;

implementation

{ 0x56A790 }
constructor TXStateMachineLibrary.Create;
begin
  inherited Create;
  FStateMachines := TPersistentObjectList.Create;
  FStateMachineArgs := TPersistentObjectList.Create;
end;

{ 0x56A7E4 }
destructor TXStateMachineLibrary.Destroy;
begin
  Sub_0056A820;
  FStateMachines.Free;
  FStateMachineArgs.Free;
  inherited Destroy;
end;

{ 0x56A820 }
procedure TXStateMachineLibrary.Sub_0056A820;
begin
  FStateMachines.Clean;        { VMT +4C: frees the items }
  FStateMachineArgs.Clean;
end;

{ 0x56A838 }
function TXStateMachineLibrary.Sub_0056A838(const AName: AnsiString): TXStateMachine;
var
  I: Integer;
begin
  I := Sub_0056A93C(AName);
  if I >= 0 then
    Result := TXStateMachine(FStateMachines.List^[I])
  else
  begin
    I := Sub_0056A8BC;
    TXStateMachine(FStateMachines.List^[I]).Sub_00862854(AName);
    Result := TXStateMachine(FStateMachines.List^[I]);
  end;
end;

{ 0x56A880 }
function TXStateMachineLibrary.Sub_0056A880(const AName: AnsiString): TXStateMachine;
var
  I: Integer;
begin
  I := Sub_0056A93C(AName);
  if I >= 0 then
    Result := Sub_0056A8A0(I)
  else
    Result := nil;
end;

{ 0x56A8A0 }
function TXStateMachineLibrary.Sub_0056A8A0(Index: Integer): TXStateMachine;
begin
  if (Index >= 0) and (Index < FStateMachines.Count) then
    Result := TXStateMachine(FStateMachines.List^[Index])
  else
    Result := nil;
end;

{ 0x56A8BC }
function TXStateMachineLibrary.Sub_0056A8BC: Integer;
begin
  Result := FStateMachines.Sub_0089DD90(TXStateMachine.Create);
  FStateMachineArgs.Sub_0089DD90(TXStateMachineArgs.Create(nil));
end;

{ 0x56A8F8 }
function TXStateMachineLibrary.Sub_0056A8F8: TXStateMachine;
begin
  Result := TXStateMachine.Create;
  FStateMachines.Sub_0089DD90(Result);
  FStateMachineArgs.Sub_0089DD90(TXStateMachineArgs.Create(nil));
end;

{ 0x56A934 }
function TXStateMachineLibrary.Sub_0056A934: Integer;
begin
  Result := FStateMachines.Count;
end;

{ 0x56A93C }
function TXStateMachineLibrary.Sub_0056A93C(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FStateMachines.Count - 1 do
    if SameText(TXStateMachine(FStateMachines.List^[I]).FFileScript, AName) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x56A984 }
function TXStateMachineLibrary.Sub_0056A984(Machine: TObject): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FStateMachines.Count - 1 do
    if Machine = FStateMachines.List^[I] then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x56A9B4 }
function TXStateMachineLibrary.Sub_0056A9B4(Index: Integer): TXStateMachine;
var
  Fresh: TXStateMachine;
  I: Integer;
begin
  if (Index >= 0) and (Index < FStateMachines.Count) then
  begin
    { PORT: the game indexes the list with EBX here (a register the callers leave holding Self or a loop
      counter), not with the checked Index; the port uses Index }
    Result := TXStateMachine(FStateMachines.List^[Index]);
    Fresh := TXStateMachine.Create;
    Fresh.Sub_00862854(Result.FFileScript);
    if Fresh.Sub_00863B54 <> Result.Sub_00863B54 then
      Result.Sub_00862854(Result.FFileScript)
    else
      for I := 0 to Fresh.Sub_00863B54 - 1 do
        Result.Sub_00863AA0(I).Sub_00864850(Fresh.Sub_00863AA0(I));
    Fresh.Free;
  end
  else
    Result := nil;
end;

{ 0x56AA4C }
function TXStateMachineLibrary.Sub_0056AA4C(const AName: AnsiString): TXStateMachine;
begin
  Result := Sub_0056A9B4(Sub_0056A93C(AName));
end;

{ 0x56AA68 }
procedure TXStateMachineLibrary.Sub_0056AA68;
var
  I: Integer;
begin
  for I := 0 to FStateMachines.Count - 1 do
    Sub_0056A9B4(I);
end;

{ 0x56AA8C }
procedure TXStateMachineLibrary.Sub_0056AA8C;
var
  I: Integer;
begin
  for I := 0 to FStateMachineArgs.Count - 1 do
    TXStateMachineArgs(FStateMachineArgs.List^[I]).Sub_00866AC4;
end;

{ 0x56AAB8 }
function TXStateMachineLibrary.Sub_0056AAB8(Index: Integer): TXStateMachineArgs;
begin
  if (Index >= 0) and (Index < FStateMachineArgs.Count) then
    Result := TXStateMachineArgs(FStateMachineArgs.List^[Index])
  else
    Result := nil;
end;

{ 0x56AAD4 }
procedure TXStateMachineLibrary.Sub_0056AAD4(Node: TOSWParserStruct);
var
  I, Id, K: Integer;
  Child, Info: TOSWParserStruct;
  S: AnsiString;
begin
  Sub_0056AA8C;
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    Child := Node.Sub_00895D5C(I);
    S := Child.Sub_00896BAC('fn', '');
    Id := Child.Sub_00896A8C('id', 0);
    K := Sub_0056A93C(S);
    if K = -1 then
      K := Id;
    if Sub_0056A8A0(K) <> nil then
    begin
      Info := Child.Sub_008959F8('info');
      if Info <> nil then
        TXStateMachineArgs(FStateMachineArgs.List^[K]).Sub_00866878(Info);
    end;
  end;
end;

{ 0x56ABDC }
procedure TXStateMachineLibrary.Sub_0056ABDC(Stream: TStream; Binary: Boolean);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  if Binary then
    Parser.Sub_00899EFC(Stream)
  else
    Parser.Sub_0089917C(Stream);
  if Parser.Sub_0089909C > 0 then
    Sub_0056AAD4(Parser.Sub_008990A4(0))
  else
    Sub_0056AA8C;
  Parser.Free;
end;

{ 0x56AC40 }
procedure TXStateMachineLibrary.Sub_0056AC40(Node: TOSWParserStruct);
var
  I: Integer;
  M: TXStateMachine;
  E: TOSWParserStruct;
begin
  for I := 0 to Sub_0056A934 - 1 do
  begin
    M := Sub_0056A8A0(I);
    E := Node.Sub_00895430('*');
    E.Sub_008971C4('fn', M.FFileScript);
    E.Sub_008970B0('id', I);
    if (M.FArgs <> nil) and (M.FArgs.Sub_00866D04 > 0) then
      M.FArgs.Sub_008669BC(E.Sub_00895430('info'));
  end;
end;

{ 0x56AD00 }
procedure TXStateMachineLibrary.Sub_0056AD00(Stream: TStream; Binary: Boolean);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  Sub_0056AC40(Parser.Sub_00899DBC(nil, '', '', ''));
  if Binary then
    Parser.Sub_00899E8C(Stream)
  else
    Parser.Sub_00899ADC(Stream);
  Parser.Free;
end;

{ 0x56AD58 }
procedure TXStateMachineLibrary.Sub_0056AD58(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := Sub_004C32FC(FileName, $FFFF, False);
  try
    Sub_0056AD00(Stream, False);
  finally
    Stream.Free;
  end;
end;

end.
