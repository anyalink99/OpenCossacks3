unit XSoundControls;

{$H+}{$C-}{$R-}{$Q-}{$B-}{$A4}

interface

uses SysUtils;

type
  TSampleView = class(TObject)
    Unmapped: array[0..64] of Byte;
    Requested: Boolean;
  end;

  TSamplesView = class(TObject)
    function Find(const Name: AnsiString): TSampleView;
  end;

  TLibraryView = class(TObject)
    Unmapped04: array[0..3] of Byte;
    Name: AnsiString;
    Unmapped0C: array[0..35] of Byte;
    Samples: TSamplesView;
  end;

  TSourceFlag = (sfUnused, sfSampleChanged);
  TSourceFlags = set of TSourceFlag;

  TSourceView = class(TObject)
    Unmapped04: array[0..11] of Byte;
    Sample: TSampleView;
    Unmapped14: array[0..31] of Byte;
    LibraryName: AnsiString;
    LibraryRef: TLibraryView;
    SoundName: AnsiString;
    Flags: TSourceFlags;
    function GetSoundLibrary: TLibraryView;
    procedure SetSoundLibrary(Value: TLibraryView);
    procedure SetSoundName(const Value: AnsiString);
    function ResolveSample: TSampleView;
  end;

  TEmitterView = class(TObject)
    procedure SetPlaying(Value, Fade: Boolean; Seconds: Single);
    procedure SetMute(Value: Boolean);
    procedure SetPause(Value: Boolean);
  end;

  TBehavioursView = class(TObject)
    function FindOrCreateEmitter: TEmitterView;
  end;

  TVolumeView = class(TObject)
    function GetBehaviours: TBehavioursView;
    function GetSource: TSourceView;
    function GetSoundEmitter: TEmitterView;
    procedure SetSoundName(const Value: AnsiString);
    procedure SetPlaying(Value: Boolean);
    procedure SetMute(Value: Boolean);
    procedure SetPause(Value: Boolean);
  end;

implementation

{ These carrier declarations bind to fixed engine entries in the mixed EXE. }
function TSamplesView.Find(const Name: AnsiString): TSampleView;
begin
  Result := nil;
end;

function FindLibrary(const Name: AnsiString): TLibraryView;
begin
  Result := nil;
end;

procedure TEmitterView.SetPlaying(Value, Fade: Boolean; Seconds: Single);
begin
end;

procedure TEmitterView.SetMute(Value: Boolean);
begin
end;

procedure TEmitterView.SetPause(Value: Boolean);
begin
end;

function TBehavioursView.FindOrCreateEmitter: TEmitterView;
begin
  Result := nil;
end;

function TVolumeView.GetBehaviours: TBehavioursView;
begin
  Result := nil;
end;

function TVolumeView.GetSource: TSourceView;
begin
  Result := nil;
end;

function TSourceView.GetSoundLibrary: TLibraryView;
begin
  if (LibraryRef = nil) and (LibraryName <> '') then
    LibraryRef := FindLibrary(LibraryName);
  Result := LibraryRef;
end;

procedure TSourceView.SetSoundLibrary(Value: TLibraryView);
begin
  if Value <> LibraryRef then
  begin
    Sample := nil;
    LibraryRef := Value;
    if LibraryRef <> nil then
      LibraryName := LibraryRef.Name
    else
      LibraryName := '';
    Include(Flags, sfSampleChanged);
  end;
end;

procedure TSourceView.SetSoundName(const Value: AnsiString);
begin
  if not SameText(Value, SoundName) then
  begin
    Sample := nil;
    SoundName := Value;
    Include(Flags, sfSampleChanged);
  end;
end;

function TSourceView.ResolveSample: TSampleView;
begin
  if GetSoundLibrary <> nil then
  begin
    if Sample = nil then
      Sample := LibraryRef.Samples.Find(SoundName);
  end
  else
    Sample := nil;
  Result := Sample;
end;

function TVolumeView.GetSoundEmitter: TEmitterView;
begin
  Result := GetBehaviours.FindOrCreateEmitter;
end;

procedure TVolumeView.SetSoundName(const Value: AnsiString);
begin
  GetSource.SetSoundName(Value);
  if GetSource.ResolveSample <> nil then
    GetSource.ResolveSample.Requested := True;
end;

procedure TVolumeView.SetPlaying(Value: Boolean);
begin
  GetSoundEmitter.SetPlaying(Value, False, 0);
end;

procedure TVolumeView.SetMute(Value: Boolean);
begin
  GetSoundEmitter.SetMute(Value);
end;

procedure TVolumeView.SetPause(Value: Boolean);
begin
  GetSoundEmitter.SetPause(Value);
end;

end.
