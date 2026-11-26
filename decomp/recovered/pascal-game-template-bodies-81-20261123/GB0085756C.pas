unit GB0085756C;
interface
type
TR2 = record X: Integer; end;
PR2 = ^TR2;
TB = class(TObject) public
  FPad: array[0..$FB] of Byte; F100: Integer;
end;
TM = class(TObject)
  procedure dep_004CDD9C(var A: Integer; var B: TR2; C, D: Integer);
  procedure dep_004CDBDC;
end;
TA = class(TObject) public
  FPad: array[0..$47] of Byte; F4C: TM;
end;
TRec = record F0: TA; F4: TB; FPad: array[0..$33] of Byte; F3C: PR2; F40: Integer; end;
PRec = ^TRec;
TS = class(TObject)
  procedure sub_0085756C(P: PRec);
end;
procedure dep_004AFD4C;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
implementation
procedure TM.dep_004CDD9C(var A: Integer; var B: TR2; C, D: Integer); begin end;
procedure TM.dep_004CDBDC; begin end;
procedure dep_004AFD4C; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure TS.sub_0085756C(P: PRec);
begin
  dep_004AFD4C;
  dep_004AFE74(0.5, 0.5, 0);
  dep_004AFDEC(0.5, 0.5, 0);
  P.F0.F4C.dep_004CDD9C(P.F4.F100, P.F3C^, P.F40, $60);
  P.F0.F4C.dep_004CDBDC;
  dep_004AFDEC(1, -1, 1);
end;
end.
