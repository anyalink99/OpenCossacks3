unit GB0059DD34;
interface
type
TV0059DD34 = class;
TW0059DD34_1 = class;
TW0059DD34_2 = class;
TW0059DD34_3 = class;
TV0059DD34 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Boolean;
  Pad1: array[0..19] of Byte;
  FB8: TW0059DD34_2;
  FBC: TW0059DD34_1;
  FC0: TW0059DD34_3;
  procedure sub_0059DD34(A: Integer);
end;
TW0059DD34_1 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Boolean;
  function dep_004CA154: Integer;
  procedure dep_00582914(P0: Integer);
end;
TW0059DD34_2 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Boolean;
  function dep_004CA154: Integer;
  procedure dep_005811EC(P0: Integer);
end;
TW0059DD34_3 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Boolean;
  procedure dep_004AFD74(P0: Single);
  function dep_004CA154: Integer;
  procedure dep_00582914(P0: Integer);
end;
function dep_004AFD74(P0: Integer): Integer; stdcall;
procedure dep_004AFDCC(P0: Integer);
procedure dep_004AFD7C(P0: Integer); stdcall;
procedure dep_004AFDBC(P0: Integer);
implementation
function TW0059DD34_1.dep_004CA154: Integer;
begin Result := 0; end;
procedure TW0059DD34_1.dep_00582914(P0: Integer);
begin end;
function TW0059DD34_2.dep_004CA154: Integer;
begin Result := 0; end;
procedure TW0059DD34_2.dep_005811EC(P0: Integer);
begin end;
procedure TW0059DD34_3.dep_004AFD74(P0: Single);
begin end;
function TW0059DD34_3.dep_004CA154: Integer;
begin Result := 0; end;
procedure TW0059DD34_3.dep_00582914(P0: Integer);
begin end;
function dep_004AFD74(P0: Integer): Integer; stdcall;
begin Result := 0; end;
procedure dep_004AFDCC(P0: Integer);
begin end;
procedure dep_004AFD7C(P0: Integer); stdcall;
begin end;
procedure dep_004AFDBC(P0: Integer);
begin end;
procedure TV0059DD34.sub_0059DD34(A: Integer);
begin
  if not FA0 then Exit;
  if FBC.F64 then begin
dep_004AFDCC(dep_004AFD74(5888));
dep_004AFD7C(FBC.dep_004CA154);
FBC.dep_00582914(A);
dep_004AFDBC(dep_004AFD74(5888));
end else begin
if FB8.F64 then begin
dep_004AFDCC(dep_004AFD74(5888));
dep_004AFD7C(FB8.dep_004CA154);
FB8.dep_005811EC(A);
dep_004AFDBC(dep_004AFD74(5888));
end;
end;
  if not FC0.F64 then Exit;
  FC0.dep_004AFD74(8.250845357944523e-42);
  dep_004AFD7C(FC0.dep_004CA154);
  FC0.dep_00582914(A);
  dep_004AFDBC(dep_004AFD74(5888));
end;
end.
