unit GB0086A5FC;
//keep ["TC0086724C"]
interface
type
TFl = set of (f0, f1, f2, f3, f4, f5, f6, f7);
TS = class(TObject) public
  FPad: array[0..$5F] of Byte; F64: Boolean; FPad2: array[0..$10A] of Byte; F170: TFl;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
  function dep_0086A5B4(A, B: Integer): Boolean;
  function sub_0086A5FC(A, B: Integer): TS;
end;
TC0086724C = class(TS) end;
implementation
function TS.dep_004C9D90: Integer; begin Result := 0; end;
function TS.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
function TS.dep_0086A5B4(A, B: Integer): Boolean; begin Result := False; end;
function TS.sub_0086A5FC(A, B: Integer): TS;
var I: Integer;
begin
  if not F64 then begin
    Result := nil;
    Exit;
  end;
  for I := dep_004C9D90 - 1 downto 0 do
    if dep_004C9D70(I) is TC0086724C then begin
      Result := TC0086724C(dep_004C9D70(I)).sub_0086A5FC(A, B);
      if Result <> nil then Exit;
    end;
  if (f0 in F170) and dep_0086A5B4(A, B) then Result := Self
  else Result := nil;
end;
end.
