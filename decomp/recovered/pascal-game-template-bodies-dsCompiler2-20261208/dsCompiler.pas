unit dsCompiler;
{ Source revision of GB0052F200 (game-template-bodies-136-20261123): the real unit dsCompiler (IDR unit segment
  _Unit376; the unit name is the DynUnitName of its anonymous TypeInfo `.5`) with its first four classes in their
  native order, each with parent TObject and its complete field layout:
    TDSCompileLoopInfo   VMT 0x52F000, size 0x10, InitTable: the string at 0x0C (filled where 0x534AE6 creates it)
    TDSCompileProgInfo   VMT 0x52F074, size 0x10 (constructor 0x52F2B8: two lists and an integer)
    TDSCompilerFuncCall  VMT 0x52F0D8, size 0x14 (constructor 0x52F388: integer, list, integer, -1)
    TDSVarsList          VMT 0x52F160, size 0x10, InitTable: the dynamic array at 4
  Delphi 7 numbers the unit's anonymous types in declaration order and every class takes one number before its
  fields, so the four classes are `.1`..`.4` and TDSVarsList's array is `.5` (0x52F0F0), the native record.
  The lists are TDSList objects (VMT 0x517160, parent: the OSW fork's TPersistentObjectList); no installed source
  declares that class, so the fields are typed as the nearest declarable ancestor TPersistent (owner decision B2). }

interface

uses
  Classes;

type
  TDSCompileLoopInfo = class(TObject)
    FContinueLabel: Integer;                  { 04 identifier not evidenced; role from code (the name of the class witness routes) }
    FBreakLabel: Integer;                     { 08 identifier not evidenced; role from code (as above) }
    FName: AnsiString;                        { 0C identifier not evidenced; role from code (as above) }
  end;

  TDSCompileProgInfo = class(TObject)
    FLoops: TPersistent;                      { 04 identifier not evidenced; role from code: 0x52F344 finds a loop info in it by name (+0C) }
    FItems: TPersistent;                      { 08 identifier not evidenced; role from code: a second list the constructor creates }
    FProgram: Integer;                        { 0C identifier not evidenced; role from code: the program object 0x5300B8 creates the info for }
  end;

  TDSCompilerFuncCall = class(TObject)
    FFunction: Integer;                       { 04 identifier not evidenced; role from code: the called function (0x52F40C/0x52F42C read its arguments) }
    FArgumentCode: TPersistent;               { 08 identifier not evidenced; role from code: one TX64_Commands per argument (0x52F42C) }
    FBlock: Integer;                          { 0C identifier not evidenced; role from code: the compiler's active block at the call (0x53052D) }
    FArgumentIndex: Integer;                  { 10 identifier not evidenced; role from code: the current argument, -1 after Create }
  end;

  TDSVarsListItem = record
    A, B, Level: Integer;
  end;

  TDSVarsList = class(TObject)
    FItems: array of TDSVarsListItem;         { 04 identifier not evidenced; role from code }
    FCount: Integer;                          { 08 identifier not evidenced; role from code }
    FLevel: Integer;                          { 0C identifier not evidenced; role from code: 0x52F268 increments it, 0x52F26C drops the items of the level and decrements it }
    procedure sub_0052F200(A, B: Integer);
  end;

implementation

procedure TDSVarsList.sub_0052F200(A, B: Integer);
begin
  if FCount >= High(FItems) then SetLength(FItems, FCount + 128);
  FItems[FCount].A := A;
  FItems[FCount].B := B;
  FItems[FCount].Level := FLevel;
  Inc(FCount);
end;

end.
