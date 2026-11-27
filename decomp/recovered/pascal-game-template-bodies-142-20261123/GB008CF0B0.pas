unit GB008CF0B0;
// sym: sub_008CF0B0
interface
type
TG = class(TObject)
  procedure dep_00427230(const N, V: string);
  property Values[const N: string]: string write dep_00427230;
end;
var
  dep_00905C34: TG;
function dep_00414A6C(const Sub, S: string; Offset: Integer): Integer;
procedure sub_008CF0B0(S: string);
implementation
procedure TG.dep_00427230(const N, V: string); begin end;
function dep_00414A6C(const Sub, S: string; Offset: Integer): Integer; begin Result := 0; end;
procedure sub_008CF0B0(S: string);
var
  P, L, Q: Integer;
begin
  P := 1;
  L := Length(S);
  repeat
    Q := dep_00414A6C(';', S, P);
    if Q = 0 then Q := L + 1;
    dep_00905C34.Values[Copy(S, P, Q - P)] := '0';
    P := Q + 1;
  until P >= L;
end;
end.
