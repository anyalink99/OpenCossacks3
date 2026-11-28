unit GB005410D0;
interface
type
TMsg = record Msg: Cardinal; WParam, LParam, Res: Longint; end;
TElem = record A: array[0..5] of Integer; end;
TL = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
  procedure dep_0089E030(I: Integer; P: TObject);
  procedure dep_00424EEC(P: Pointer);
end;
PFontEntry = ^TFontEntry;
TFontEntry = record
  F0: AnsiString;
  F4: TObject;
  Pad0: array[0..$14-$8-1] of Byte;
  F14: Integer;
  Pad1: array[0..$24-$18-1] of Byte;
  F24: array of TElem;
  F28: TL;
  F2C: TL;
end;
TV005410D0 = class(TL)
  procedure dep_005411A4(L: TL);
  procedure sub_005410D0(P: PFontEntry; O: TObject);
end;
var dep_00903034: Cardinal;
procedure dep_004C0710(O: TObject);
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure TL.dep_0089E030(I: Integer; P: TObject); begin end;
procedure TL.dep_00424EEC(P: Pointer); begin end;
procedure dep_004C0710(O: TObject); begin end;
procedure TV005410D0.dep_005411A4(L: TL); begin end;
procedure TV005410D0.sub_005410D0(P: PFontEntry; O: TObject);
var M: TMsg; I: Integer;
begin
  if P <> nil then
  begin
    Dec(P.F14);
    if O <> nil then
    begin
      M.Msg := dep_00903034;
      O.DefaultHandler(M);
    end;
    P.F2C.dep_00424EEC(O);
    if P.F14 = 0 then
    begin
      P.F4.Free;
      for I := 0 to P.F28.FC - 1 do
        if P.F28.dep_0089DF30(I) <> nil then
        begin
          dep_004C0710(P.F28.dep_0089DF30(I));
          P.F28.dep_0089DF30(I).Free;
          P.F28.dep_0089E030(I, nil);
        end;
      P.F24 := nil;
      dep_005411A4(P.F2C);
      P.F2C.Free;
      dep_00424EEC(P);
      Dispose(P);
    end;
  end;
end;
end.
