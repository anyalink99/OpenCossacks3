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
    F4: Integer;                              { 04 }
    F8: Integer;                              { 08 }
    FC: AnsiString;                           { 0C }
  end;

  TDSCompileProgInfo = class(TObject)
    F4: TPersistent;                          { 04 }
    F8: TPersistent;                          { 08 }
    FC: Integer;                              { 0C }
  end;

  TDSCompilerFuncCall = class(TObject)
    F4: Integer;                              { 04 }
    F8: TPersistent;                          { 08 }
    FC: Integer;                              { 0C }
    F10: Integer;                             { 10 }
  end;

  TDSVarsListItem = record
    A, B, C: Integer;
  end;

  TDSVarsList = class(TObject)
    F4: array of TDSVarsListItem;             { 04 }
    F8: Integer;                              { 08 count }
    FC: Integer;                              { 0C }
    procedure sub_0052F200(A, B: Integer);
  end;

implementation

procedure TDSVarsList.sub_0052F200(A, B: Integer);
begin
  if F8 >= High(F4) then SetLength(F4, F8 + 128);
  F4[F8].A := A;
  F4[F8].B := B;
  F4[F8].C := FC;
  Inc(F8);
end;

end.
