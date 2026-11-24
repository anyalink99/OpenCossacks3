unit GB0061804C;
interface
type
TV0061804C = class;
TW0061804C_1 = class;
TV0061804C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_004CC5C8: TW0061804C_1;
  function sub_0061804C: Integer;
end;
TW0061804C_1 = class(TObject)

end;
TC007C3160 = class(TW0061804C_1) end;
function dep_007C32EC(P0: TObject): Integer;
implementation
function TV0061804C.dep_004CC5C8: TW0061804C_1;
begin Result := nil; end;
function dep_007C32EC(P0: TObject): Integer;
begin Result := 0; end;
function TV0061804C.sub_0061804C: Integer;
begin
  Result := FC;
  if Result <> 0 then Exit;
  if (dep_004CC5C8 is TC007C3160) then begin
Result := dep_007C32EC(dep_004CC5C8);
end else begin
Result := 0;
end;
end;
end.
