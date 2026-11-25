unit GB00654F24;
interface
type
TW5 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad1: array[0..$30-$10-1] of Byte;
  F30: Boolean;
  Pad2: array[0..$1AC-$31-1] of Byte;
  F1AC: Boolean;
  procedure dep_007B1D74(O: TObject);
end;
TW4 = class(TObject)
  function dep_007C0104(const S: AnsiString): TW5;
end;
TW3 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad1: array[0..$30-$10-1] of Byte;
  F30: TW4;
  Pad2: array[0..$44-$34-1] of Byte;
  F44: Boolean;
  Pad3: array[0..$7C-$45-1] of Byte;
  F7C: Boolean;
  procedure dep_0078E320(P: Pointer);
  procedure dep_0078E444(B: Byte);
  function dep_0078EE04: TW5;
end;
TW7 = class(TObject)
  function dep_00572DF0(const S: AnsiString): Pointer;
end;
TW6 = class(TObject)
  function dep_0078FE38: TW3;
end;
TW2 = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TW6;
  function dep_00710068: TW7;
end;
TW8 = class(TObject)
  function dep_0078F90C(const S: AnsiString): TW3;
end;
TW9 = class(TObject)
  function dep_007C7DB8: AnsiString;
end;
TW1 = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TW2;
  function dep_00706090(P: TObject): TW9;
  function dep_00705DBC: TW8;
end;
function dep_00705944: TW1;
procedure sub_00654F24(P: TObject); stdcall;
implementation
procedure TW5.dep_007B1D74(O: TObject); begin end;
function TW4.dep_007C0104(const S: AnsiString): TW5; begin Result := nil; end;
procedure TW3.dep_0078E320(P: Pointer); begin end;
procedure TW3.dep_0078E444(B: Byte); begin end;
function TW3.dep_0078EE04: TW5; begin Result := nil; end;
function TW7.dep_00572DF0(const S: AnsiString): Pointer; begin Result := nil; end;
function TW6.dep_0078FE38: TW3; begin Result := nil; end;
function TW2.dep_00710068: TW7; begin Result := nil; end;
function TW8.dep_0078F90C(const S: AnsiString): TW3; begin Result := nil; end;
function TW9.dep_007C7DB8: AnsiString; begin Result := ''; end;
function TW1.dep_00706090(P: TObject): TW9; begin Result := nil; end;
function TW1.dep_00705DBC: TW8; begin Result := nil; end;
function dep_00705944: TW1; begin Result := nil; end;
procedure sub_00654F24(P: TObject); stdcall;
var
  O: TW9;
  Q: TW5;
  Pl: TW3;
begin Q := Q; Pl := Pl;
  O := dep_00705944.dep_00706090(P);
  if O <> nil then
  begin
    Pl := dep_00705944.dep_00705DBC.dep_0078F90C('@pool');
    if Pl = nil then
    begin
      Pl := dep_00705944.F4C.F60.dep_0078FE38;
      Pl.dep_0078E320(dep_00705944.F4C.dep_00710068.dep_00572DF0('misc'));
      Pl.FC := '@pool';
      Pl.dep_0078E444(2);
      Pl.F44 := True;
      Pl.F7C := True;
    end;
    Q := Pl.F30.dep_007C0104(O.dep_007C7DB8);
    if Q = nil then
    begin
      Q := Pl.dep_0078EE04;
      Q.FC := O.dep_007C7DB8;
      Q.F30 := False;
      Q.F1AC := True;
    end;
    Q.dep_007B1D74(O);
  end;
end;
end.
