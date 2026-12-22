unit TestScriptFunctions;
{ The native procedures the game's scripts call. GetGameObjectDefScalePropsByHandle was not registered in the
  port: the scripts of the random map (texturemap.inc, generatemap.inc, dogenerate.inc) did not compile
  ("Unknown Name") and the offline game started with script errors.
  GetProjectOptionAsString and SetProjectOptionAsString had no bodies: the settings menu showed empty values for
  the options of the engine and applied none. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, dsBase, dsUnit, XDScriptGameObject, XDScriptProject, XDMScript;

type
  { a script unit that records the declarations instead of compiling them }
  TRecordingUnit = class(TDSUnit)
  public
    Declarations: TStringList;
    Procs: TList;
    function Sub_0051A78C(const Declaration: string; Proc: Pointer): TDSFunction; override;
  end;

  TTestScriptFunctions = class(TTestCase)
  published
    procedure TestDefScalePropsIsRegistered;
    procedure TestDefScalePropsOfNoObject;
    procedure TestObjectProgressTakesItsArgument;
    procedure TestSettingsMenuOptionsAreKnown;
    procedure TestScriptManagerOverridesAddFunction;
    procedure TestProjectAccessorsCallTheScriptManager;
  end;

implementation

function TRecordingUnit.Sub_0051A78C(const Declaration: string; Proc: Pointer): TDSFunction;
begin
  if Proc <> nil then
  begin
    Declarations.Add(Trim(Declaration));
    if Procs <> nil then
      Procs.Add(Proc);
  end;
  Result := nil;
end;

procedure TTestScriptFunctions.TestDefScalePropsIsRegistered;
var
  U: TRecordingUnit;
  I: Integer;
begin
  U := TRecordingUnit.Create('test', [], nil);
  U.Declarations := TStringList.Create;
  try
    RegisterObjectCore(U);
    { the declaration as the game's binary has it }
    I := U.Declarations.IndexOf('procedure GetGameObjectDefScalePropsByHandle(const gohnd: Integer; ' +
      'var x, y, z: Float; var rand: Boolean; var minfact, maxfact, deffact: Float)');
    AssertTrue(I >= 0);
    { and in its place there: the last one of this group }
    AssertEquals('function GetLibMaterialTextureFormat(const mathnd: Integer): Integer', U.Declarations[I - 1]);
  finally
    U.Declarations.Free;
    U.Free;
  end;
end;

{ a handle of no object: scale 1, no random scale }
procedure TTestScriptFunctions.TestDefScalePropsOfNoObject;
var
  X, Y, Z, MinF, MaxF, DefF: Single;
  R: Boolean;
begin
  X := 5; Y := 5; Z := 5; MinF := 5; MaxF := 5; DefF := 5; R := True;
  GetGameObjectDefScalePropsByHandle(0, X, Y, Z, R, MinF, MaxF, DefF);
  AssertEquals(1.0, X, 0); AssertEquals(1.0, Y, 0); AssertEquals(1.0, Z, 0);
  AssertFalse(R);
  AssertEquals(1.0, MinF, 0); AssertEquals(1.0, MaxF, 0); AssertEquals(1.0, DefF, 0);
end;

{ the options of the engine the settings menu of the game shows (data\gui\menu.inc\showsettings.inc, the
  constants cProjOptions<X> = '<name>') are options the port reads and sets }
{ calls Proc as the script code does (X64_Command 0x52A4E8: the argument pushed, no register set) and gives the
  number of bytes the routine left on the stack: a stdcall routine takes its arguments off (ret n) }
{$IFDEF CPUI386}
function LeftOnStack(Proc: Pointer; Arg: Integer): Integer; assembler; nostackframe;
asm
        push    ebx
        push    esi
        push    edi
        mov     ebx, esp
        mov     ecx, eax
        xor     eax, eax
        push    edx
        call    ecx
        mov     eax, ebx
        sub     eax, esp
        mov     esp, ebx
        pop     edi
        pop     esi
        pop     ebx
end;
{$ENDIF}

{ GameObjectDoProgressByHandle (0x657080, ret 4) was a register call in the port: it took what EAX held for the
  handle and left the argument on the stack }
procedure TTestScriptFunctions.TestObjectProgressTakesItsArgument;
{$IFDEF CPUI386}
var
  U: TRecordingUnit;
  I: Integer;
begin
  U := TRecordingUnit.Create('test', [], nil);
  U.Declarations := TStringList.Create;
  U.Procs := TList.Create;
  try
    RegisterObjectCore(U);
    I := U.Declarations.IndexOf('procedure GameObjectDoProgressByHandle(const gohnd: Integer)');
    AssertTrue(I >= 0);
    AssertEquals(0, LeftOnStack(U.Procs[I], 0));
  finally
    U.Procs.Free;
    U.Declarations.Free;
    U.Free;
  end;
end;
{$ELSE}
begin
end;
{$ENDIF}

procedure TTestScriptFunctions.TestSettingsMenuOptionsAreKnown;
const
  EngineOptions: array[0..10] of String = ('AntiAliasing', 'FXAAEnable', 'SSAOEnable', 'HDRType', 'VSyncMode',
    'ShadowMap', 'ShadowEnabled', 'TextureQuality', 'TextureFilter', 'ShaderType', 'WaterReflection');
var
  FileName, Text, Name: String;
  L: TStringList;
  I, P: Integer;
begin
  AssertTrue('names compare as the game does', ProjectOptionIndex('ssaoenable') = ProjectOptionIndex('SSAOEnable'));
  AssertEquals('an unknown option', -1, ProjectOptionIndex('NoSuchOption'));
  FileName := IncludeTrailingPathDelimiter(GetEnvironmentVariable('OC3_GAME_DIR')) + 'data' + PathDelim + 'gui' +
    PathDelim + 'menu.inc' + PathDelim + 'showsettings.inc';
  if not FileExists(FileName) then
    Exit;                                                         { skipped without the game's files }
  L := TStringList.Create;
  try
    L.LoadFromFile(FileName);
    Text := L.Text;
  finally
    L.Free;
  end;
  for I := 0 to High(EngineOptions) do
  begin
    P := Pos('const cProjOptions' + EngineOptions[I] + ' = ''', Text);
    AssertTrue('constant cProjOptions' + EngineOptions[I], P > 0);
    Name := Copy(Text, P + Length('const cProjOptions' + EngineOptions[I] + ' = '''), 64);
    Name := Copy(Name, 1, Pos('''', Name) - 1);
    AssertTrue('option ' + Name, ProjectOptionIndex(Name) >= 0);
  end;
end;

{ the script manager of the game overrides AddFunction (the original's VMT: slot $30 of TXDMScript is 0x70ADB8,
  which logs a declaration that fails); the port had it as a plain method, so the registrations through a
  TDSUnit reference skipped it }
procedure TTestScriptFunctions.TestScriptManagerOverridesAddFunction;
var
  Base, Own: Pointer;
begin
  Base := @TDSUnit.Sub_0051A78C;
  Own := @TXDMScript.Sub_0051A78C;
  AssertTrue('TXDMScript has its own AddFunction', Base <> Own);
end;

{ the typed views DateTimeMgr, AIRegionMgr and PlayersOf of XDScriptProject called themselves (endless recursion,
  a stack overflow when a map's script asked for the AI region manager); they call the script manager's accessors
  as the original does (0x6A903C: 0x705944, 0x705DB4; 0x6A9268: 0x705944, 0x705DE0). With no project and no date
  manager the functions give their defaults. }
procedure TTestScriptFunctions.TestProjectAccessorsCallTheScriptManager;
type
  TIntFunc = function: Integer; stdcall;
  TBoolFunc = function: Boolean; stdcall;
var
  U: TRecordingUnit;
  I: Integer;
begin
  U := TRecordingUnit.Create('test', [], nil);
  U.Declarations := TStringList.Create;
  U.Procs := TList.Create;
  try
    XDScriptProject.RegisterUnit(U);
    I := U.Declarations.IndexOf('function GetAIRegionManagerEnabled(): Boolean');
    AssertTrue('GetAIRegionManagerEnabled registered', I >= 0);
    AssertFalse('no project: not enabled', TBoolFunc(U.Procs[I])());
    I := U.Declarations.IndexOf('function GetYear(): Integer');
    AssertTrue('GetYear registered', I >= 0);
    AssertEquals('no date manager', 0, TIntFunc(U.Procs[I])());
  finally
    U.Procs.Free;
    U.Declarations.Free;
    U.Free;
  end;
end;

initialization
  RegisterTest(TTestScriptFunctions);
end.
