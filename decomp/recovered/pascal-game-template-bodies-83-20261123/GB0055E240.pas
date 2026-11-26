unit GB0055E240;
interface
type
TSz = record W, H: Integer; end;
TP1 = procedure(A: Integer); stdcall;
TF = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
end;
TT = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  procedure dep_004C0710;
  procedure dep_004C18C0(A: Integer; B: Integer; P3, P4, P5, P6: Integer);
end;
TB = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TF;
  Pad1: array[0..$88-$10-1] of Byte;
  F88: TT;
end;
TA = class(TObject)
  Pad0: array[0..$66-5] of Byte;
  F66: Byte;
  function dep_0055E024: Integer;
  procedure sub_0055E240(const S: TSz; T: TB);
end;
var
  dep_008FBB90: ^Integer;
  dep_008FCD2C: ^Boolean;
procedure dep_004AFC34(A, B, C, D, E, F, G, H: Integer; P: Pointer); stdcall;
procedure dep_004AFC4C(A, B, C: Integer); stdcall;
procedure dep_004AFF04(A, B, C, D, E, F: Integer; P: Pointer); stdcall;
implementation
procedure dep_004AFC34(A, B, C, D, E, F, G, H: Integer; P: Pointer); stdcall; begin end;
procedure dep_004AFC4C(A, B, C: Integer); stdcall; begin end;
procedure dep_004AFF04(A, B, C, D, E, F: Integer; P: Pointer); stdcall; begin end;
procedure TT.dep_004C0710; begin end;
procedure TT.dep_004C18C0(A: Integer; B: Integer; P3, P4, P5, P6: Integer); begin end;
function TA.dep_0055E024: Integer; begin Result := 0; end;
procedure TA.sub_0055E240(const S: TSz; T: TB);
var Fmt: Integer; Buf: Pointer; BA: Pointer absolute Buf; FA: Integer absolute Fmt;
begin
  if T.F88 <> nil then begin
    Fmt := dep_0055E024;
    dep_004AFC34($DE1, 0, Fmt, S.W, S.H, 0, $1908, $1401, nil);
    if F66 > 1 then
      TP1(dep_008FBB90^ + 0)($DE1);
    T.F88.dep_004C0710;
    T.F88.dep_004C18C0($DE1, T.FC.F8, S.W, S.H, T.F88.F10, 0);
  end else begin
    GetMem(Buf, S.W * S.H * 4);
    try
      Fmt := dep_0055E024;
      if F66 in [0..1] then
        dep_004AFC34($DE1, 0, Fmt, S.W, S.H, 0, $1908, $1401, Buf)
      else if dep_008FCD2C^ then begin
        dep_004AFC4C($DE1, $8191, 1);
        dep_004AFC34($DE1, 0, Fmt, S.W, S.H, 0, $1908, $1401, Buf);
      end else
        dep_004AFF04($DE1, Fmt, S.W, S.H, $1908, $1401, Buf);
    finally
      FreeMem(Buf);
    end;
  end;
end;
end.
