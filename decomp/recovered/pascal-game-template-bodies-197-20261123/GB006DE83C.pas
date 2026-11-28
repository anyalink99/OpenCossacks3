unit GB006DE83C;
interface
type
PInteger = ^Integer;
TQ0 = class(TObject)
  procedure v00; virtual; abstract;
  procedure v04; virtual; abstract;
  procedure v08; virtual; abstract;
  procedure v0C; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v1C; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v28; virtual; abstract;
  procedure v2C; virtual; abstract;
  procedure v30; virtual; abstract;
  procedure v34; virtual; abstract;
  procedure v38; virtual; abstract;
  procedure v3C; virtual; abstract;
  procedure v40; virtual; abstract;
  procedure v44; virtual; abstract;
  procedure v48; virtual; abstract;
  procedure v4C; virtual; abstract;
  procedure v50; virtual; abstract;
  procedure v54; virtual; abstract;
  procedure v58; virtual; abstract;
  procedure v5C; virtual; abstract;
  procedure v60(A2: Integer; A3, A4, A5, A6: PInteger); virtual; abstract;
end;
TQ = class(TQ0)
  procedure v60(A2: Integer; A3, A4, A5, A6: PInteger); override;
end;
function dep_006D87EC(A: Integer): TQ;
procedure sub_006DE83C(A1, A2: Integer; A3, A4, A5, A6: PInteger); stdcall;
implementation
procedure TQ.v60(A2: Integer; A3, A4, A5, A6: PInteger); begin end;
function dep_006D87EC(A: Integer): TQ; begin Result := nil; end;
procedure sub_006DE83C(A1, A2: Integer; A3, A4, A5, A6: PInteger); stdcall;
var O: TQ;
begin
  O := dep_006D87EC(A1);
  if O <> nil then
    O.v60(A2, A3, A4, A5, A6)
  else begin
    A3^ := 0;
    A4^ := 0;
    A5^ := 0;
    A6^ := 0;
  end;
end;
end.
