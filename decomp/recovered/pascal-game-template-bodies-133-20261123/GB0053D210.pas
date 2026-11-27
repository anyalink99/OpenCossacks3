unit GB0053D210;
interface
type
TF = class(TObject)
  function dep_0053C368(const S: AnsiString; B: Byte): Integer;
end;
procedure Outer(R1, R2, R3: Integer; A30: Byte; A2C, A28: Integer; A24: Byte; A20, A1C, A18, A14, A10, A0C, A08: Integer);
function dep_004A6A5C(S: Single): Integer;
implementation
function TF.dep_0053C368(const S: AnsiString; B: Byte): Integer; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure Outer(R1, R2, R3: Integer; A30: Byte; A2C, A28: Integer; A24: Byte; A20, A1C, A18, A14, A10, A0C, A08: Integer);
var S: AnsiString;
  function sub_0053D210(P: Integer; F: TF): Single;
  var I: Integer;
  begin
    I := 0;
    while (P <= Length(S)) and (S[P] <> #13) do
    begin
      Inc(P);
      Inc(I);
    end;
    case A30 of
      0: Result := 0;
      1: Result := -F.dep_0053C368(Copy(S, P - I, I), A24);
    else
      Result := dep_004A6A5C(-F.dep_0053C368(Copy(S, P - I, I), A24) * 0.5);
    end;
  end;
begin
  sub_0053D210(0, nil);
end;
end.
