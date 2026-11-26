unit GB00705A24;
interface
var
  dep_008FBF68: ^Integer;
  dep_00905138: AnsiString;
function dep_00405ADC(var F: Integer; const S: AnsiString): Pointer;
procedure dep_0040383C(F: Pointer);
procedure dep_004056C8(var D: AnsiString; const S: AnsiString);
procedure sub_00705A24(S: AnsiString); stdcall;
implementation
function dep_00405ADC(var F: Integer; const S: AnsiString): Pointer; begin Result := nil; end;
procedure dep_0040383C(F: Pointer); begin end;
procedure dep_004056C8(var D: AnsiString; const S: AnsiString); begin end;
procedure sub_00705A24(S: AnsiString); stdcall;
begin
  dep_0040383C(dep_00405ADC(dep_008FBF68^, S));
  dep_004056C8(dep_00905138, S);
end;
end.
