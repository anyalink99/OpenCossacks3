unit GB008F0630;
interface
type
TV008F0630 = class;
TW008F0630_1 = class;
TW008F0630_2 = class;
TW008F0630_3 = class;
TV008F0630 = class(TObject)
  Pad0: array[0..759] of Byte;
  F2FC: TW008F0630_1;
  function sub_008F0630(A: TW008F0630_3): Integer;
end;
TW008F0630_1 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: TW008F0630_2;
  F74: Byte;
end;
TW008F0630_2 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: Boolean;
end;
TW008F0630_3 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
function dep_00491C34: Integer;
implementation
function dep_00491C34: Integer;
begin Result := 0; end;
function TV008F0630.sub_008F0630(A: TW008F0630_3): Integer;
begin
  if (F2FC <> nil) and (F2FC.F74 = 2) and (F2FC.F70.F40) then begin
A.FC := 1;
Result := Integer(Self);
Exit;
end;
  Result := dep_00491C34;
end;
end.
