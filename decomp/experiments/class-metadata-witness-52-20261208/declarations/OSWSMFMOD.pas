unit OSWSMFMOD;

{ Classes of the native unit OSWSMFMOD declared by the fortieth class witness route (class-metadata-witness-40,
  META15W). TOSWSMFMOD: the PACKAGEINFO unit OSWSMFMOD of its name (segment _Unit171, no other unit evidence);
  TOSWFMODSAMPLE: a segment mate of TOSWSMFMOD. FActivated / FEAXCapable carry the names of the GLScene
  counterpart TGLSMFMOD; FSample is descriptive (identifier not evidenced; declarations.json: name_evidence).
  Own fields are evidenced by installed game code; the methods stay native. }

interface

uses OSWSound;

type
  TOSWFMODSAMPLE = class(TOSWDataSampleBase)
  private
    FSample: Pointer;                            { 08 }
  end;

  TOSWSMFMOD = class(TOSWSoundManager)
  private
    FActivated: Boolean;                         { 84 }
    FEAXCapable: Boolean;                        { 85 }
  end;

implementation

end.
