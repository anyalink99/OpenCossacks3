unit GB00521DA8U;
interface
type
  TX64_TokenInfo = record
    B0, B1, B2, B3, B4, B5: Byte;
  end;

  TDSToken = class(TObject)
    Pad0: array[0..$20-5] of Byte;
    procedure Clear; virtual;
    procedure Assign(Source: TDSToken); virtual;
  end;

  TX64_Token = class(TDSToken)
    FInfo: TX64_TokenInfo;
    FValue: Integer;
    procedure Clear; override;
    procedure Assign(Source: TDSToken); override;
  end;

procedure dep_0051B5B0(var Info: TX64_TokenInfo);

implementation

procedure dep_0051B5B0(var Info: TX64_TokenInfo); begin end;
procedure TDSToken.Clear; begin end;
procedure TDSToken.Assign(Source: TDSToken); begin end;

procedure TX64_Token.Clear;
begin
  dep_0051B5B0(FInfo);
  FValue := 0;
  inherited Clear;
end;

procedure TX64_Token.Assign(Source: TDSToken);
begin
  FInfo := TX64_Token(Source).FInfo;
  FValue := TX64_Token(Source).FValue;
  inherited Assign(Source);
end;

end.
