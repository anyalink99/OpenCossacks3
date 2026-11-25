unit GB007098A8;
interface
type
TA = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
end;
TN = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008959F8(const Name: AnsiString): TN;
  procedure dep_00895878;
  procedure dep_00897C50(const A, B: AnsiString; C: Integer);
  function dep_00895430(const Name: AnsiString): TA;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_008990CC(const S: AnsiString): Boolean;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
  procedure dep_0089940C(const S: AnsiString);
end;
TD008986C0C = class of TD008986C0;
TD00404544 = class(TObject)
  constructor dep_00404544;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
  procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual; procedure V10; virtual;
  procedure V11(const S: AnsiString); virtual;
end;
TD00404544C = class of TD00404544;
TS = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: AnsiString;
  Pad1: array[0..$B0-$94-1] of Byte;
  FB0: AnsiString;
  procedure sub_007098A8(S: AnsiString);
end;
function dep_00709800(const S: AnsiString): AnsiString;
procedure dep_00412B18(var Obj);
procedure dep_0089A704(const A, B: AnsiString);
var dep_00894E68: TD008986C0C;
var dep_004229D8: TD00404544C;
implementation
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_00895878; begin end;
procedure TN.dep_00897C50(const A, B: AnsiString; C: Integer); begin end;
function TN.dep_00895430(const Name: AnsiString): TA; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_008990CC(const S: AnsiString): Boolean; begin Result := False; end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TD008986C0.dep_0089940C(const S: AnsiString); begin end;
constructor TD00404544.dep_00404544; begin end;
procedure TD00404544.V0; begin end; procedure TD00404544.V1; begin end; procedure TD00404544.V2; begin end;
function TD00404544.V3(I: Integer): AnsiString; begin end;
procedure TD00404544.V4; begin end;
function TD00404544.V5: Integer; begin Result := 0; end;
procedure TD00404544.V6; begin end; procedure TD00404544.V7; begin end; procedure TD00404544.V8; begin end;
procedure TD00404544.V9; begin end; procedure TD00404544.V10; begin end;
procedure TD00404544.V11(const S: AnsiString); begin end;
function dep_00709800(const S: AnsiString): AnsiString; begin end;
procedure dep_00412B18(var Obj); begin end;
procedure dep_0089A704(const A, B: AnsiString); begin end;
procedure TS.sub_007098A8(S: AnsiString);
var I: Integer; X, D2: TD008986C0; N, N2: TN; S1, S2, S3, S4: AnsiString; L: TD00404544; J: Integer;
begin
  if S = '' then S := FB0;
  X := dep_00894E68.dep_008986C0;
  if X.dep_008990CC(S) and (X.dep_0089909C > 2) then begin
    D2 := nil;
    N := X.dep_008990A4(2);
    if N <> nil then begin
      S4 := N.dep_00896BAC('framework', '');
      if S4 <> '' then begin
        D2 := dep_00894E68.dep_008986C0;
        if D2.dep_008990CC(S4) and (D2.dep_0089909C > 0) then N := D2.dep_008990A4(0)
        else dep_00412B18(D2);
      end;
    end;
    N2 := N.dep_008959F8('files');
    N2.dep_00895878;
    L := dep_004229D8.dep_00404544;
    L.V11(F90);
    S2 := '';
    J := 0;
    for I := 0 to L.V5 - 1 do begin
      S1 := dep_00709800(L.V3(I));
      if S1 <> '' then begin
        S3 := '';
        for J := J to I - 1 do
          if J < I - 1 then S3 := S3 + L.V3(J) + #13#10
          else S3 := S3 + L.V3(J);
        if S2 = '' then N.dep_00897C50('code', S3, 1)
        else begin
          N2.dep_00895430('*').F10 := S2;
          dep_0089A704(S2, S3);
        end;
        S2 := S1;
        J := I + 1;
      end;
    end;
    S3 := '';
    for J := J to L.V5 - 1 do
      if J < L.V5 - 1 then S3 := S3 + L.V3(J) + #13#10
      else S3 := S3 + L.V3(J);
    if S2 = '' then N.dep_00897C50('code', S3, 1)
    else begin
      N2.dep_00895430('*').F10 := S2;
      dep_0089A704(S2, S3);
    end;
    L.Free;
    if D2 = nil then X.dep_0089940C(S)
    else begin
      D2.dep_0089940C(S4);
      dep_00412B18(D2);
    end;
  end;
  X.Free;
end;
end.
