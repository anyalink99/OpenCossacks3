unit GB005F5F04;
interface
type
TD00404544 = class(TObject)
  constructor dep_00404544;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
  function V6(I: Integer): TObject; virtual;
  procedure V7; virtual; procedure V8; virtual; procedure V9; virtual; procedure V10; virtual;
  procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual;
  function V15(const S: AnsiString; O: TObject): Integer; virtual;
end;
TD00404544C = class of TD00404544;
TD0053E414 = class(TObject)
  constructor dep_0053E414;
  procedure dep_0053E5C8(const S: WideString; O: TObject);
  function dep_0053E550: Integer;
  function dep_0053E4AC(I: Integer): WideString;
  function dep_0053E600(I: Integer): TObject;
end;
TD0053E414C = class of TD0053E414;
TV005F5F04 = class(TObject)
  Pad0: array[0..$26B] of Byte;
  F270: TObject;
  Pad1: array[0..$3F] of Byte;
  F2B4: Boolean;
  procedure sub_005F5F04(Value: Boolean);
end;
var dep_0053DF28: TD0053E414C; dep_004229D8: TD00404544C;
implementation
constructor TD00404544.dep_00404544; begin end;
procedure TD00404544.V0; begin end; procedure TD00404544.V1; begin end; procedure TD00404544.V2; begin end;
function TD00404544.V3(I: Integer): AnsiString; begin end;
procedure TD00404544.V4; begin end;
function TD00404544.V5: Integer; begin Result := 0; end;
function TD00404544.V6(I: Integer): TObject; begin Result := nil; end;
procedure TD00404544.V7; begin end; procedure TD00404544.V8; begin end; procedure TD00404544.V9; begin end;
procedure TD00404544.V10; begin end; procedure TD00404544.V11; begin end; procedure TD00404544.V12; begin end;
procedure TD00404544.V13; begin end; procedure TD00404544.V14; begin end;
function TD00404544.V15(const S: AnsiString; O: TObject): Integer; begin Result := 0; end;
constructor TD0053E414.dep_0053E414; begin end;
procedure TD0053E414.dep_0053E5C8(const S: WideString; O: TObject); begin end;
function TD0053E414.dep_0053E550: Integer; begin Result := 0; end;
function TD0053E414.dep_0053E4AC(I: Integer): WideString; begin end;
function TD0053E414.dep_0053E600(I: Integer): TObject; begin Result := nil; end;
procedure TV005F5F04.sub_005F5F04(Value: Boolean);
var A: TD00404544; B: TD0053E414; I: Integer; V: Boolean;
begin
  if Value <> F2B4 then begin

    F2B4 := Value;
    if F2B4 then begin
      A := TD00404544(F270);
      B := dep_0053DF28.dep_0053E414;
      for I := 0 to A.V5 - 1 do
        B.dep_0053E5C8(A.V3(I), A.V6(I));
      A.Free;
      F270 := B;
    end else begin
      A := dep_004229D8.dep_00404544;
      B := TD0053E414(F270);
      for I := 0 to B.dep_0053E550 - 1 do
        A.V15(B.dep_0053E4AC(I), B.dep_0053E600(I));
      B.Free;
      F270 := A;
    end;
  end;
end;
end.
