unit XProgressBar;

{ Declarations of the native unit XProgressBar (unit name from the IDR unit segment that holds the VMTs; the classes
  have no TypeInfo). The progress-bar types are the classes the unit registers at initialization (0x76B004) and the
  bar creates by its XML 'class' attribute (0x76ACDB: virtual constructor, the bar as third argument). Every own
  field is written by the base constructor 0x769FF8 and used as follows:
    04 the GUI control the type drives: the bar itself ('self') or its child of the XML 'name' (0x76ACE2); the
       types write its width/offset/rotation (0x76A1E9, 0x76A0DD) and call its virtual methods;
    08, 0C the XML attributes 'min' and 'max' (load 0x76A030, save 0x76A074); the constructor sets 0 and 1;
    10 the progress bar that owns the type (constructor argument).
  The control and the bar are declared as TObject: their classes (an OSWGui control and the bar) are not declared
  in this group; the field width and alignment are the same. The five subclasses declare no fields (InstanceSize
  0x14, as the base). Methods are outside this description. }

interface

type
  TXProgressBarTypeBase = class(TObject)
  private
    FControl: TObject;
    FMin: Integer;
    FMax: Integer;
    FProgressBar: TObject;
  end;

  TXProgressBarTypeStretchWidth = class(TXProgressBarTypeBase);
  TXProgressBarTypeStretchHeight = class(TXProgressBarTypeBase);
  TXProgressBarTypeOffsetWidth = class(TXProgressBarTypeBase);
  TXProgressBarTypeOffsetHeight = class(TXProgressBarTypeBase);
  TXProgressBarTypeRotate = class(TXProgressBarTypeBase);

implementation

end.
