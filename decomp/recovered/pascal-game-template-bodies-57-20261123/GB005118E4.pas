unit GB005118E4;
interface
type
TW005118E4_0 = class;
TV005118E4 = class;
TW005118E4_2 = class;
TW005118E4_0 = class(TObject)
  function dep_008959F8(const P0: AnsiString): Integer;
  function dep_00896B1C(const P0: AnsiString): Single;
end;
TV005118E4 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW005118E4_2;
  Pad1: array[0..47] of Byte;
  FD4: Single;
  procedure sub_005118E4(A: TW005118E4_0);
end;
TW005118E4_2 = class(TObject)
  procedure dep_008776B8(P0: Integer);
end;
function dep_0043A264(P0: Extended; P1: Integer; P2: Integer; P3: Integer; P4: Integer): Single; stdcall;
implementation
function TW005118E4_0.dep_008959F8(const P0: AnsiString): Integer;
begin Result := 0; end;
function TW005118E4_0.dep_00896B1C(const P0: AnsiString): Single;
begin Result := 0; end;
procedure TW005118E4_2.dep_008776B8(P0: Integer);
begin end;
function dep_0043A264(P0: Extended; P1: Integer; P2: Integer; P3: Integer; P4: Integer): Single; stdcall;
begin Result := 0; end;
procedure TV005118E4.sub_005118E4(A: TW005118E4_0);
begin
  if A = nil then Exit;
  FA0.dep_008776B8(A.dep_008959F8('LineSetup'));
  FD4 := dep_0043A264(A.dep_00896B1C('LineStep'), 1065353216, 1889785610, -1546188227, 16376);
end;
end.
