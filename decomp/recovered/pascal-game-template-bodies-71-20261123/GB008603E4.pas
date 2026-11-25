unit GB008603E4;
interface
type
TW0 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3(var Buffer; Count: Integer): Integer; virtual;
  function V4(const Buffer; Count: Integer): Integer; virtual;
end;
TW1 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Double;
  F18: Double;
  Pad1: array[0..7] of Byte;
  F28: Double;
  F30: Byte;
  F31: Byte;
  Pad2: array[0..1] of Byte;
  F34: AnsiString;
  F38: Byte;
end;
TV008603E4 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0086032C(I: Integer): TW1;
  procedure sub_008603E4(S: TW0);
end;
procedure dep_00846A88(S: TW0; const Str: AnsiString);
implementation
procedure TW0.V0; begin end; procedure TW0.V1; begin end; procedure TW0.V2; begin end;
function TW0.V3(var Buffer; Count: Integer): Integer; begin Result := 0; end;
function TW0.V4(const Buffer; Count: Integer): Integer; begin Result := 0; end;
function TV008603E4.dep_00425DDC: Integer; begin Result := 0; end;
function TV008603E4.dep_0086032C(I: Integer): TW1; begin Result := nil; end;
procedure dep_00846A88(S: TW0; const Str: AnsiString); begin end;
procedure TV008603E4.sub_008603E4(S: TW0);
var N: Integer; D: Double; B1, B2, B3: Byte; I: Integer;
begin
  if S <> nil then begin
    N := dep_00425DDC;
    S.V4(N, 4);
    for I := 0 to dep_00425DDC - 1 do begin
      dep_00846A88(S, dep_0086032C(I).FC);
      D := dep_0086032C(I).F10;
      S.V4(D, 8);
      D := dep_0086032C(I).F18;
      S.V4(D, 8);
      D := dep_0086032C(I).F28;
      S.V4(D, 8);
      B1 := dep_0086032C(I).F30;
      S.V4(B1, 1);
      B2 := dep_0086032C(I).F31;
      S.V4(B2, 1);
      dep_00846A88(S, dep_0086032C(I).F34);
      B3 := dep_0086032C(I).F38;
      S.V4(B3, 1);
    end;
  end;
end;
end.
