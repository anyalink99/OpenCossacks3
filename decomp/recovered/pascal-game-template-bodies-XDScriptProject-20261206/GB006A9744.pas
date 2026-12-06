unit GB006A9744;
interface
type
TVec3 = record X, Y, Z: Single; end;
TMap = class(TObject)
  F4, F8: Integer;
  FC: array[0..17] of Integer;
  F54: Pointer;
  procedure dep_007D93CC(A, B: Integer; var V: TVec3);
end;
TObjC = class(TObject)
  F4: TMap;
end;
TObjB = class(TObject)
  F4: array[0..21] of Integer;
  F5C: TObjC;
end;
TN = class(TObject)
  F4, F8: Integer;
  FC: AnsiString;
  F10: Boolean;
  F14: array[0..11] of Integer;
  F44: Boolean;
  F48: array[0..5] of Integer;
  F60: AnsiString;
  F64, F68: Integer;
  F6C, F6D: Boolean;
  procedure dep_00767EA4(A, B, C, D: Single);
end;
TObjE = class(TObject)
  function dep_00768DEC: TN;
end;
TObjD = class(TObject)
  F4: array[0..11] of Integer;
  F34: TObjE;
end;
TObjA = class(TObject)
  F4: array[0..17] of Integer;
  F4C: TObjB;
  function dep_00705DE0: TObjD;
end;
function dep_00705944: TObjA;
implementation
procedure TMap.dep_007D93CC(A, B: Integer; var V: TVec3); begin end;
procedure TN.dep_00767EA4(A, B, C, D: Single); begin end;
function TObjE.dep_00768DEC: TN; begin Result := nil; end;
function TObjA.dep_00705DE0: TObjD; begin Result := nil; end;
function dep_00705944: TObjA; begin Result := nil; end;
end.
