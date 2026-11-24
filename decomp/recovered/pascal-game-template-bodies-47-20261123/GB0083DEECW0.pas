unit GB0083DEECW0;
interface
type
TV0083DEEC = class;
TW0083DEEC_1 = class;
TW0083DEEC_2 = class;
TW0083DEEC_3 = class;
TV0083DEEC = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  Pad1: array[0..132] of Byte;
  FBD: Boolean;
  Pad2: array[0..1] of Byte;
  FC0: TW0083DEEC_1;
  procedure sub_0083DEEC(A: TW0083DEEC_3);
end;
TW0083DEEC_1 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0083DEEC_2;
end;
TW0083DEEC_2 = class(TObject)
  procedure dep_007059D8(P0: TObject);
end;
TW0083DEEC_3 = class(TObject)
  function dep_007CE3FC: Integer;
  procedure dep_007CA4F8(P0: Integer);
end;
function dep_00705944: Integer;
function dep_0070E9FC(P0: Integer; P1: Integer): Integer;
implementation
procedure TW0083DEEC_2.dep_007059D8(P0: TObject);
begin end;
function TW0083DEEC_3.dep_007CE3FC: Integer;
begin Result := 0; end;
procedure TW0083DEEC_3.dep_007CA4F8(P0: Integer);
begin end;
function dep_00705944: Integer;
begin Result := 0; end;
function dep_0070E9FC(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
procedure TV0083DEEC.sub_0083DEEC(A: TW0083DEEC_3);
begin
  if FBD then begin
if FC0 = nil then begin
FC0 := TW0083DEEC_1(dep_0070E9FC(dep_00705944, F34));
end;
if FC0 = nil then Exit;
FC0.F14.dep_007059D8(A);
Exit;
end;
with TW0083DEEC_3(A) do begin
  dep_007CA4F8(dep_007CE3FC);
end;
end;
end.
