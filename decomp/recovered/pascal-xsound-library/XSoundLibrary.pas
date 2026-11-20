unit XSoundLibrary;

{$H+}{$C-}{$R-}{$Q-}{$B-}{$A4}

interface

type
  TSoundLibrary = class(TObject);

  TSourceView = class(TObject)
    Unmapped: array[0..55] of Byte;
    SoundName: AnsiString;
    function GetSoundLibrary: TSoundLibrary;
    procedure SetSoundLibrary(Value: TSoundLibrary);
  end;

  TVolumeView = class(TObject)
    function GetSource: TSourceView;
    function GetSoundLibrary: TSoundLibrary;
    procedure SetSoundLibrary(Value: TSoundLibrary);
    function GetSoundName: AnsiString;
  end;

implementation

{ The mixed linker binds these three calls to the native method entries. }
function TSourceView.GetSoundLibrary: TSoundLibrary;
begin
  Result := nil;
end;

procedure TSourceView.SetSoundLibrary(Value: TSoundLibrary);
begin
end;

function TVolumeView.GetSource: TSourceView;
begin
  Result := nil;
end;

function TVolumeView.GetSoundLibrary: TSoundLibrary;
begin
  Result := GetSource.GetSoundLibrary;
end;

procedure TVolumeView.SetSoundLibrary(Value: TSoundLibrary);
begin
  GetSource.SetSoundLibrary(Value);
end;

function TVolumeView.GetSoundName: AnsiString;
begin
  Result := GetSource.SoundName;
end;

end.
