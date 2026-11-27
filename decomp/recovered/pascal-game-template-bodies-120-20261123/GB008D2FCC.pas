unit GB008D2FCC;
interface
type
TRec = record
  F0: array[0..511] of Byte;
  F200: array[0..511] of Byte;
  F400: array[0..31] of Byte;
  F420: Integer;
  F424: Integer;
  F428: Integer;
  F42C: Integer;
  F430: Integer;
  F434: Integer;
  Pad: array[0..$447-$438] of Byte;
  F448: Integer;
end;
IX = interface(IUnknown)
  procedure M0; stdcall;
  procedure M1; stdcall;
  function M2(A, B: Integer; var R: TRec): Integer; stdcall;
end;
TA8 = array[0..7] of Integer;
PA8 = ^TA8;
PBool = ^Boolean;
PStr = ^AnsiString;
var
  dep_008FC34C: PBool;
  dep_008FC998: PA8;
  dep_008FBEC4: PByte;
  dep_008FC368: PBool;
  dep_008FCA7C: PWord;
  dep_008FC770: PWord;
  dep_008FCB8C: PWord;
  dep_008FCC90: PWord;
  dep_008FC010: PStr;
  dep_008FCB28: PStr;
  dep_008FBEA0: PStr;
  dep_008FCCF0: PWord;
  dep_008FBCA0: PWord;
  dep_008FC968: PWord;
  dep_008FCCC8: PWord;
  dep_008FC500: PWord;
  dep_008FC08C: PInteger;
procedure dep_008D156C(var I: IX; F: Cardinal); stdcall;
function dep_00408F8C(H: Integer): Integer;
function dep_00408F24(V: Integer): Word;
function dep_0040C758(V: Integer): AnsiString;
function dep_0040C9B4(const S: AnsiString; D: Integer): Integer;
procedure sub_008D2FCC;
implementation
procedure dep_008D156C(var I: IX; F: Cardinal); stdcall; begin end;
function dep_00408F8C(H: Integer): Integer; begin Result := 0; end;
function dep_00408F24(V: Integer): Word; begin Result := 0; end;
function dep_0040C758(V: Integer): AnsiString; begin Result := ''; end;
function dep_0040C9B4(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
procedure sub_008D2FCC;
var
  Intf: IX;
  R: TRec;
  H: Integer;
  J: Byte;
  P: PInteger;
begin
  if not dep_008FC34C^ then
  try
    dep_008D156C(Intf, $80000020);
    with R do begin
      H := Intf.M2(0, 0, R);
      if dep_00408F8C(H) = 0 then
      begin
        J := 0;
        P := PInteger(dep_008FC998);
        repeat
          if P^ = F428 then begin
            dep_008FBEC4^ := J;
            dep_008FC368^ := True;
            Break;
          end;
          Inc(J);
          Inc(P);
          P := P;
        until J = 8;
      end;
      dep_008FCA7C^ := dep_00408F24(F424);
      dep_008FC770^ := F424;
      dep_008FCB8C^ := dep_00408F24(F420);
      dep_008FCC90^ := F420;
      H := 0;
      dep_008FC010^ := '';
      while (F0[H] <> 0) and (H < $200) do begin
        dep_008FC010^ := dep_008FC010^ + Char(F0[H]);
        case Integer(dep_008FC010) of 0: ; end;
        Inc(H);
      end;
      H := 0;
      dep_008FCB28^ := '';
      while (F200[H] <> 0) and (H < $200) do begin
        dep_008FCB28^ := dep_008FCB28^ + Char(F200[H]);
        case Integer(dep_008FCB28) of 0: ; end;
        Inc(H);
      end;
      H := 0;
      dep_008FBEA0^ := '';
      while (F400[H] <> 0) and (H < $20) do begin
        dep_008FBEA0^ := dep_008FBEA0^ + Char(F400[H]);
        case Integer(dep_008FBEA0) of 0: ; end;
        Inc(H);
      end;
      dep_008FCCF0^ := F428;
      dep_008FBCA0^ := F42C;
      dep_008FC968^ := F430;
      dep_008FCCC8^ := F434;
      dep_008FC500^ := F448;
      dep_008FC08C^ := dep_0040C9B4(dep_0040C758(dep_008FCB8C^) + dep_0040C758(dep_008FCC90^), dep_008FCC90^);
    end;
  finally
    Intf := nil;
    dep_008FC34C^ := True;
  end;
end;
end.
