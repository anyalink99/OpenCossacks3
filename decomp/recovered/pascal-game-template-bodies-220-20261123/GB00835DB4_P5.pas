unit GB00835DB4_P5;
{@KEY 00835DB4} {@SYM TXSoundVolume.SetSourcePriority} {@NOTE hand-written: priority setter that stores the value and forwards it to the emitter's sound source (TOSWBaseSoundSource.SetPriority)}
interface
type
  {OSWSound.TOSWBaseSoundSource (VMT 005140A4, a TCollectionItem; Priority at +18h)}
  TOSWBaseSoundSource = class(TObject)
  public
    procedure dep_0051521C(const Value: Integer); {SetPriority}
    property Priority: Integer write dep_0051521C;
  end;
  {OSWSound.TOSWBSoundEmitter (VMT 00514720): the behaviour that owns the sound source at +18h}
  TOSWBSoundEmitter = class(TObject)
  private
    FOwner: TObject;
    FName: string;
    FC: Integer;
    F10: Integer;
    F14: Integer;
    FSource: TOSWBaseSoundSource;
  end;
  TXSoundVolume = class(TObject)
  private
    F4: Integer;
    F8: Integer;
    FEmitter: TOSWBSoundEmitter;
    F10: Integer;
    FPriority: Integer;
  public
    procedure SetSourcePriority(Value: Integer);
  end;
implementation
procedure TOSWBaseSoundSource.dep_0051521C(const Value: Integer); begin end;
procedure TXSoundVolume.SetSourcePriority(Value: Integer);
begin
  FPriority := Value;
  if FEmitter <> nil then
    FEmitter.FSource.Priority := FPriority;
end;
end.
