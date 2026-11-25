unit GB00580D18;
interface
type
TG = record X, Y, Z: Integer; end;
PG = ^TG;
TC = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
end;
TM = class(TObject)
  function dep_004E9BEC: Pointer;
end;
TF = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TM;
  F1C: TM;
end;
TV00580D18 = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Single;
  FAC: Single;
  FB0: Single;
  FB4: Integer;
  FB8: Single;
  FBC: Single;
  Pad1: array[0..$F0-$C0-1] of Byte;
  FF0: TF;
  procedure sub_00580D18(Ctx: TC);
end;
var dep_008FC790: ^Single;
var dep_008FCB48: ^Single;
var dep_008FC308: Pointer;
procedure dep_0088EF90(const G: TG; B: Byte);
procedure dep_0088EFE8(const G: TG; B: Byte);
procedure dep_0088FBC0(const G: TG; V: Single);
procedure dep_004A6644(const T, R: Single; var S, C: Single);
procedure dep_004AFC6C(M: Integer); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
function TM.dep_004E9BEC: Pointer; begin Result := nil; end;
procedure dep_0088EF90(const G: TG; B: Byte); begin end;
procedure dep_0088EFE8(const G: TG; B: Byte); begin end;
procedure dep_0088FBC0(const G: TG; V: Single); begin end;
procedure dep_004A6644(const T, R: Single; var S, C: Single); begin end;
procedure dep_004AFC6C(M: Integer); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TV00580D18.sub_00580D18(Ctx: TC);
var Step, R, S, C: Single; I: Integer;
begin
  dep_0088EF90(Ctx.F64^, 9);
  dep_0088FBC0(Ctx.F64^, FB8);
  Step := dep_008FC790^ / FB4;
  R := 1.5 * FA8;
  dep_004AFC6C(1);
  for I := 0 to FB4 - 1 do
  begin
    dep_004A6644(FBC * dep_008FCB48^ + I * Step, R, S, C);
    dep_004AFCA4(FF0.F18.dep_004E9BEC);
    dep_004AFE9C(dep_008FC308);
    dep_004AFCA4(FF0.F1C.dep_004E9BEC);
    dep_004AFE7C(C, FB0 * S);
  end;
  dep_004AFCD4;
  dep_0088EFE8(Ctx.F64^, 9);
end;
end.
