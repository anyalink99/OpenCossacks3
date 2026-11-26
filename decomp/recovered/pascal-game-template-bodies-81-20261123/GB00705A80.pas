unit GB00705A80;
interface
var dep_008FBF68: ^Text;
var dep_00905138: AnsiString;
function dep_00405ADC(var F: Text; const S: AnsiString): Pointer;
procedure dep_00403E68(P: Pointer);
procedure sub_00705A80(S: AnsiString); stdcall;
implementation
function dep_00405ADC(var F: Text; const S: AnsiString): Pointer; begin Result := nil; end;
procedure dep_00403E68(P: Pointer); begin end;
{$I-}
procedure sub_00705A80(S: AnsiString); stdcall;
begin
  dep_00403E68(dep_00405ADC(dep_008FBF68^, S));
  dep_00905138 := dep_00905138 + S + #13#10;
end;
end.
