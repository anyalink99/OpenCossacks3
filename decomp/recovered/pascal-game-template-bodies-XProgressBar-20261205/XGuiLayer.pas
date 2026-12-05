unit XGuiLayer;

{ The game's GUI layer control (native unit XGuiLayer: IDR unit name and RTTI unit name of the class TypeInfo
  0x5A8FFC) as far as the XProgressBar revision needs it: the class TXGuiLayer (VMT 0x5A8E74, parent OSWGui's
  TOSWImageGuiControl (size 0x264), InstanceSize 0x27C; it publishes nothing of its own) with its complete field
  layout. XProgressBar's TXProgressBar and XGui's TXBaseControl derive from it.

  Layout of TXGuiLayer (descriptive names except DefaultCursorIndex, the attribute that XGui's reader 0x76EC94 stores
  in the field of its TXBaseControl; no field name reaches the image):
    268 the button styles, an XButton TXButtonCollection (VMT 0x57D81C: XProject's TXProject.Create 0x710380 passes
    the one its resources keep at +68 (created at 0x74E97A) to the setter 0x5A9D14 of its progress bar; the setup
    routine 0x5A91C4 passes 268/26C/270 on to the child layers it sets up, hands 268 with each child to
    TXButtonCollection's routine 0x57E844 and the library of its +1C material to the child's slot-90 setter; Create:
    nil); 26C the bitmap fonts, an XFont TXFontCollection (VMT 0x5A4074: TXProject.Create stores the resources' +F8
    (created at 0x74E86C) in its progress bar, 0x5A91C4 looks each text child's FontName up in it with XFont's
    0x5A4734); 270 the wide fonts, an XWideFont TXWideFontCollection (VMT 0x5A4DFC: TXProject.Create stores the
    resources' +100 (created at 0x74E889), 0x5A91C4 looks the FontName up with XWideFont's 0x5A566C); the three
    collections are declared with their nearest declarable ancestor Classes.TCollection (owner decision B2); 274 the
    default cursor index (Integer: the reader 0x5A9488 clears it on reset, XGui's controls copy it into their Cursor
    B0); 278 a Boolean that the scroll routines 0x5A9748/0x5A99F4/0x5A9B84 require before they show a scroll bar for
    content wider or taller than the logic size (Create: False). The own fields start at 268: Delphi 7 (record
    alignment 8) rounds the parent's InstanceSize 264 up to the largest alignment of the class's fields, inherited
    ones included (8: the method pointers of the controls), so 264..267 is that gap (no instruction of the units
    XGuiLayer, XGui, XProgressBar, XProject or XDMScript, and none of the Cossacks 3 editor's XGuiLayer,
    C:/cos-vanilla/editor.exe VMT 0x5C298C, same layout, addresses it). The lab compile reproduces every offset and
    the InstanceSize 27C.

  Methods are outside this description. }

interface

uses
  Classes, OSWGui;

type
  TXGuiLayer = class(TOSWImageGuiControl)
  private
    FButtons: TCollection;                              { 268 }
    FFonts: TCollection;                                { 26C }
    FWideFonts: TCollection;                            { 270 }
    FDefaultCursorIndex: Integer;                       { 274 }
    FScrollBars: Boolean;                               { 278 }
  end;

implementation

end.
