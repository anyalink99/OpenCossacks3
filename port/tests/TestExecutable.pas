unit TestExecutable;
{ The game's executable keeps the PE settings of the original: large address aware (characteristics flag $20; the
  original has $81AE). Without it the port had 2 GB of address space instead of 4 GB on a 64-bit Windows and ran
  out of memory after loading the models of some 50 buildings ("Context deactivation failed", then
  EOutOfMemory). }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestExecutable = class(TTestCase)
  published
    procedure TestProgramAsksForLargeAddressSpace;
    procedure TestBuiltGameIsLargeAddressAware;
  end;

implementation

procedure TTestExecutable.TestProgramAsksForLargeAddressSpace;
var
  L: TStringList;
begin
  if not FileExists('port' + PathDelim + 'OpenCossacks3.lpr') then
    Exit;                                                         { not run from the repository }
  L := TStringList.Create;
  try
    L.LoadFromFile('port' + PathDelim + 'OpenCossacks3.lpr');
    AssertTrue('{$SETPEFLAGS $20} in the program', Pos('{$SETPEFLAGS $20}', L.Text) > 0);
  finally
    L.Free;
  end;
end;

procedure TTestExecutable.TestBuiltGameIsLargeAddressAware;
var
  F: TFileStream;
  PE: LongWord;
  Characteristics: Word;
  Name: String;
begin
  Name := '.local' + PathDelim + 'port' + PathDelim + 'bin-win32' + PathDelim + 'OpenCossacks3.exe';
  if not FileExists(Name) or not FileExists('port' + PathDelim + 'OpenCossacks3.lpr') or
    (FileAge(Name) < FileAge('port' + PathDelim + 'OpenCossacks3.lpr')) then
    Exit;                                                         { no game built since the program changed }
  F := TFileStream.Create(Name, fmOpenRead or fmShareDenyNone);
  try
    F.Position := $3C;
    F.ReadBuffer(PE, 4);
    F.Position := PE + 22;
    F.ReadBuffer(Characteristics, 2);
  finally
    F.Free;
  end;
  AssertTrue('large address aware', (Characteristics and $20) <> 0);
end;

initialization
  RegisterTest(TTestExecutable);
end.
