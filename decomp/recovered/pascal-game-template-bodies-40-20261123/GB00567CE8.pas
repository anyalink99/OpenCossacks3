unit GB00567CE8;
interface
type
TW00567CE8_0 = class;
TV00567CE8 = class;
TW00567CE8_0 = class(TObject)

end;
TP00567CE8 = class(TObject) destructor Destroy; override; end;
TV00567CE8 = class(TP00567CE8)
  Pad0: array[0..7] of Byte;
  FC: TW00567CE8_0;
  destructor Destroy; override;
end;
implementation
destructor TP00567CE8.Destroy;
begin end;
destructor TV00567CE8.Destroy;
begin
  FC.Destroy;
  FC := nil;
  inherited Destroy;
end;
end.
