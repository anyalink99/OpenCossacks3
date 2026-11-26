unit GB00580C40;
interface
type
TFA = array[0..1000] of Single;
PFA = ^TFA;
TT = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TObject;
  F1C: TObject;
end;
TP = class(TObject)
  Pad0: array[0..$64-$4-1] of Byte;
  F64: Pointer;
end;
TV00580C40 = class(TObject)
  Pad0: array[0..$B0-$4-1] of Byte;
  FB0: Single;
  Pad1: array[0..$C4-$B4-1] of Byte;
  FC4: Integer;
  Pad2: array[0..$CC-$C8-1] of Byte;
  FCC: PFA;
  FD0: PFA;
  Pad3: array[0..$F4-$D4-1] of Byte;
  FF4: TT;
  procedure sub_00580C40(P: TP; A: Single);
end;
procedure dep_0088FBC0(G: Pointer; S: Single);
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCD4; stdcall;
function dep_004E9BEC(O: TObject): Pointer;
function dep_00403A28: Extended;
implementation
procedure dep_0088FBC0(G: Pointer; S: Single); begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
function dep_004E9BEC(O: TObject): Pointer; begin Result := nil; end;
function dep_00403A28: Extended; begin Result := 0; end;
procedure TV00580C40.sub_00580C40(P: TP; A: Single);
var L: Single; I: Integer;
begin
  dep_0088FBC0(P.F64, 1);
  dep_004AFC6C(1);
  for I := 0 to FC4 * 20 - 1 do
  begin
    if I and 1 <> 0 then
      L := dep_00403A28 * 1.5 * A
    else
      L := dep_00403A28 * A;
    dep_004AFCA4(dep_004E9BEC(FF4.F18));
    dep_004AFE7C(0, 0);
    dep_004AFCA4(dep_004E9BEC(FF4.F1C));
    dep_004AFE7C(L * FD0^[I], L * FCC^[I] * FB0);
  end;
  dep_004AFCD4;
end;
end.
