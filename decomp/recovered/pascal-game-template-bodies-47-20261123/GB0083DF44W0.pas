unit GB0083DF44W0;
interface
type
TV0083DF44 = class;
TW0083DF44_1 = class;
TW0083DF44_2 = class;
TW0083DF44_3 = class;
TV0083DF44 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: Integer;
  Pad1: array[0..128] of Byte;
  FBD: Boolean;
  Pad2: array[0..5] of Byte;
  FC4: TW0083DF44_1;
  procedure sub_0083DF44(A: TW0083DF44_3);
end;
TW0083DF44_1 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0083DF44_2;
end;
TW0083DF44_2 = class(TObject)
  procedure dep_007059D8(P0: TObject);
end;
TW0083DF44_3 = class(TObject)
  function dep_007CE47C: Integer;
  procedure dep_007CA4F8(P0: Integer);
end;
function dep_00705944: Integer;
function dep_0070E9FC(P0: Integer; P1: Integer): Integer;
implementation
procedure TW0083DF44_2.dep_007059D8(P0: TObject);
begin end;
function TW0083DF44_3.dep_007CE47C: Integer;
begin Result := 0; end;
procedure TW0083DF44_3.dep_007CA4F8(P0: Integer);
begin end;
function dep_00705944: Integer;
begin Result := 0; end;
function dep_0070E9FC(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
procedure TV0083DF44.sub_0083DF44(A: TW0083DF44_3);
begin
  if FBD then begin
if FC4 = nil then begin
FC4 := TW0083DF44_1(dep_0070E9FC(dep_00705944, F38));
end;
if FC4 = nil then Exit;
FC4.F14.dep_007059D8(A);
Exit;
end;
with TW0083DF44_3(A) do begin
  dep_007CA4F8(dep_007CE47C);
end;
end;
end.
