unit GB008F06E0;
interface
type
TV008F06E0 = class;
TW008F06E0_1 = class;
TW008F06E0_2 = class;
TW008F06E0_3 = class;
TV008F06E0 = class(TObject)
  Pad0: array[0..759] of Byte;
  F2FC: TW008F06E0_1;
  function sub_008F06E0(A: TW008F06E0_3): Integer;
end;
TW008F06E0_1 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: TW008F06E0_2;
  F74: Byte;
end;
TW008F06E0_2 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: Boolean;
end;
TW008F06E0_3 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
function dep_00491CDC: Integer;
implementation
function dep_00491CDC: Integer;
begin Result := 0; end;
function TV008F06E0.sub_008F06E0(A: TW008F06E0_3): Integer;
begin
  if (F2FC <> nil) and (F2FC.F74 = 2) and (F2FC.F70.F40) then begin
A.FC := 1;
Result := Integer(Self);
Exit;
end;
  Result := dep_00491CDC;
end;
end.
