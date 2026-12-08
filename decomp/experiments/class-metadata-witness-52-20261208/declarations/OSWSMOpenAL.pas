unit OSWSMOpenAL;

{ Classes of the native unit OSWSMOpenAL (IDR method prefix) declared by the fortieth class witness route
  (class-metadata-witness-40, META15W). Field names are descriptive after the roles the installed code gives
  them (identifiers not evidenced; FActivated / FEAXCapable as the FMOD manager's fields of the same role,
  GLScene TGLSMFMOD); declarations.json: name_evidence. FStreamFile holds a TOSWOGGVorbisFile, typed as its
  nearest declarable ancestor (B2). Own fields are evidenced by installed game code; the methods stay native. }

interface

uses OSWSound, OSWSoundFileObjects;

type
  TOSWOpenALSample = class(TOSWDataSampleBase)
  private
    FBuffer: Cardinal;                           { 08 }
    FStreamFile: TOSWSoundFile;                  { 0C }
  end;

  TOSWSMOpenAL = class(TOSWSoundManager)
  private
    FActivated: Boolean;                         { 84 }
    FVorbisExtension: Boolean;                   { 85 }
    FOggVorbisLoaded: Boolean;                   { 86 }
    FEAXCapable: Boolean;                        { 87 }
    FStreamingThreshold: Integer;                { 88 }
  end;

implementation

end.
