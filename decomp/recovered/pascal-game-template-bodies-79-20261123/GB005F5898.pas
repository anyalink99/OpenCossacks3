unit GB005F5898;
interface
type
TLB = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure V48(I: Cardinal); virtual; abstract;
  procedure dep_0053E694(I: Cardinal);
end;
TSB = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure V38(B: Boolean); virtual; abstract;
end;
TV005F5898 = class(TObject)
  Pad0: array[0..619] of Byte;
  F270: TLB;
  F274: Integer;
  F278: Integer;
  Pad1: array[0..3] of Byte;
  F280: Integer;
  Pad2: array[0..15] of Byte;
  F294: Integer;
  Pad3: array[0..15] of Byte;
  F2A8: TSB;
  Pad4: array[0..7] of Byte;
  F2B4: Boolean;
  function dep_005F5AE4: Integer;
  procedure dep_005F56FC(I: Integer);
  procedure M(Index: Cardinal);
end;
function dep_0043A1F4(A, B: Integer): Integer;
implementation
procedure TLB.dep_0053E694(I: Cardinal); begin end;
function TV005F5898.dep_005F5AE4: Integer; begin Result := 0; end;
procedure TV005F5898.dep_005F56FC(I: Integer); begin end;
function dep_0043A1F4(A, B: Integer): Integer; begin Result := 0; end;
procedure TV005F5898.M(Index: Cardinal);
begin
  if Index < dep_005F5AE4 then
    if F2B4 then
      F270.dep_0053E694(Index)
    else
      F270.V48(Index);
  if dep_005F5AE4 <= F280 then
    dep_005F56FC(dep_005F5AE4 - 1);
  if dep_005F5AE4 <= F278 then
    F278 := dep_0043A1F4(0, dep_005F5AE4 - F274);
  if dep_005F5AE4 <= F294 then
    F294 := -1;
  F2A8.V38(dep_005F5AE4 > F274);
end;
end.
