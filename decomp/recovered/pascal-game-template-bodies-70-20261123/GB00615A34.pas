unit GB00615A34;
interface
type
TVec = record X, Y, Z: Single; end;
TW0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_00896A8C(const P0: AnsiString; P1: Integer): Integer;
  function dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean;
  function dep_008974F4(const P0: AnsiString; const V: TVec; N: Integer): TVec;
end;
TV00615A34 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  FC: Boolean;
  FD: Boolean;
  Pad1: array[0..1] of Byte;
  F10: Integer;
  Pad2: array[0..19] of Byte;
  F28: Boolean;
  F29: Boolean;
  Pad3: array[0..1] of Byte;
  F2C: TVec;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const P0: AnsiString); virtual;
  function dep_00615218: AnsiString;
  procedure dep_00615270(const P0: AnsiString);
  procedure dep_0061535C;
  function sub_00615A34(A: TW0): Boolean;
end;
implementation
function TW0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
begin Result := ''; end;
function TW0.dep_00896A8C(const P0: AnsiString; P1: Integer): Integer;
begin Result := 0; end;
function TW0.dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean;
begin Result := False; end;
function TW0.dep_008974F4(const P0: AnsiString; const V: TVec; N: Integer): TVec;
begin end;
procedure TV00615A34.V0;
begin end;
procedure TV00615A34.V1;
begin end;
procedure TV00615A34.V2;
begin end;
procedure TV00615A34.V3(const P0: AnsiString);
begin end;
function TV00615A34.dep_00615218: AnsiString;
begin Result := ''; end;
procedure TV00615A34.dep_00615270(const P0: AnsiString);
begin end;
procedure TV00615A34.dep_0061535C;
begin end;
function TV00615A34.sub_00615A34(A: TW0): Boolean;
begin
  Result := False;
  if A <> nil then begin
    V3(A.dep_00896BAC('Name', F8));
    dep_00615270(A.dep_00896BAC('MMPrimitiveItemName', dep_00615218));
    F10 := A.dep_00896A8C('Interval', F10);
    FC := A.dep_008967B4('Enabled', FC);
    FD := A.dep_008967B4('AutoDestroy', FD);
    F28 := A.dep_008967B4('UpdateDirection', F28);
    F29 := A.dep_008967B4('UseCustomDir', F29);
    F2C := A.dep_008974F4('CustomDir', F2C, 3);
    dep_0061535C;
    Result := True;
  end;
end;
end.
