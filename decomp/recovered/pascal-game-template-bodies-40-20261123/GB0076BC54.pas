unit GB0076BC54;
interface
type
TV0076BC54 = class;
TW0076BC54_1 = class;
TW0076BC54_2 = class;
TW0076BC54_3 = class;
TP0076BC54 = class(TObject) destructor Destroy; override; end;
TV0076BC54 = class(TP0076BC54)
  Pad0: array[0..635] of Byte;
  F280: Integer;
  Pad1: array[0..43] of Byte;
  F2B0: Integer;
  F2B4: Integer;
  F2B8: Integer;
  F2BC: Integer;
  Pad2: array[0..195] of Byte;
  F384: TW0076BC54_1;
  F388: Integer;
  F38C: TW0076BC54_2;
  Pad3: array[0..3] of Byte;
  F394: Integer;
  Pad4: array[0..3] of Byte;
  F39C: TW0076BC54_3;
  procedure dep_0076B830;
  procedure dep_0076FD10;
  procedure dep_007703D4;
  destructor Destroy; override;
end;
TW0076BC54_1 = class(TObject)
  procedure dep_0089E1B4;
end;
TW0076BC54_2 = class(TObject)
  procedure dep_0089E1B4;
end;
TW0076BC54_3 = class(TObject)
  procedure dep_0089E1B4;
end;
procedure dep_00412B18(var P0);
implementation
procedure TV0076BC54.dep_0076B830;
begin end;
procedure TV0076BC54.dep_0076FD10;
begin end;
procedure TV0076BC54.dep_007703D4;
begin end;
procedure TW0076BC54_1.dep_0089E1B4;
begin end;
procedure TW0076BC54_2.dep_0089E1B4;
begin end;
procedure TW0076BC54_3.dep_0089E1B4;
begin end;
procedure dep_00412B18(var P0);
begin end;
destructor TP0076BC54.Destroy;
begin end;
destructor TV0076BC54.Destroy;
begin
  dep_0076B830;
  dep_0076FD10;
  dep_007703D4;
  dep_00412B18(F280);
  dep_00412B18(F2BC);
  dep_00412B18(F2B0);
  dep_00412B18(F2B4);
  dep_00412B18(F2B8);
  F384.dep_0089E1B4;
  F384 := nil;
  F38C.dep_0089E1B4;
  F38C := nil;
  dep_00412B18(F388);
  dep_00412B18(F394);
  F39C.dep_0089E1B4;
  F39C := nil;
  inherited Destroy;
end;
end.
