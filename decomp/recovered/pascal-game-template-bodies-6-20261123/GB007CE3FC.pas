unit GB007CE3FC;
interface
type
TV007CE3FC = class;
TW007CE3FC = class;
TV007CE3FC = class(TObject) Pad0: array[0..195] of Byte; FX: TW007CE3FC; Pad1: array[0..147] of Byte; FI: Integer; function sub_007CE3FC: Integer; end;
TW007CE3FC = class(TObject) Pad0: array[0..11] of Byte; FB: TW007CE3FC; Pad1: array[0..7] of Byte; FC: TW007CE3FC; Pad2: array[0..7] of Byte; FA: TW007CE3FC; Pad3: array[0..7] of Byte; FD: Pointer; function dep_00863C3C(P: Pointer): Integer; end;
implementation
function TW007CE3FC.dep_00863C3C(P: Pointer): Integer;
begin Result := 0; end;
function TV007CE3FC.sub_007CE3FC: Integer;
begin if FI < 0 then FI := FX.FA.FB.dep_00863C3C(FX.FC.FD); Result := FI; end;
end.
