# Terrain brush entry removal

TBrushEntries98.Remove0,Remove1,Remove2 remove an owned item from one of the brush's
three entry lists. Negative and out-of-range indexes do nothing. Valid removal
calls the native item's TObject.Free before deleting the list slot. The list object
itself remains alive. Numeric group names reflect the known distinct slots without
inventing concrete item subtype names.

The class extends stage98q's actual brush owner prefix and uses stage81's actual
list view, including its Count field. These are borrowed native objects, never
allocated or copied as source owning records. Releasing an item uses its real native
virtual destructor through TObject.Free; no placeholder destructor or synthetic
entry class is installed. Caller754F54 removes items in reverse list order.

All three call boundaries already resolve proved source: list Item0089DF30 and
Delete0089DE54 from persistent_list, and System.TObject.Free00404574. They receive
no duplicate credit. Native entry allocation, concrete subclasses/destructors,
collection lifetime, and brush reset/dynamic-array metadata remain external. The
adjacent getters differed on first probe and were deferred. Recovering concrete
entry types and reset metadata is the next dependency step; this increment does
not complete brush ownership, creation, serialization or UI controls.

Edit BrushEntries98.pas and reproduce exact baseline source/MAP/full-CFG/replay
through shared claim/run using
`python decomp/experiments/fast-script-98x/verify.py`. Owned-item removal, bounds
checks and ordering are editable source. No full-image edited behavior, destructor
lifetime fixture, or natural game-frame test was performed. Parent owns aggregate
main integration and publication.
