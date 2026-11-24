# Bitmap assignment and its drawing context

The stock Delphi 7 TBitmap.Assign in Graphics.pas compiles to 239 bytes. The game adds one call before taking BitmapImageLock: release the current drawing context with TBitmap.FreeContext. Both images pass Self in EAX. The callee already has an independent accepted proof at 0043789C. The editable unit differs from the pinned stock source only by that Pascal call. It then follows the same reference counting, transparency copying, nil-source initialization and inherited assignment paths.

The [verifier](verify.py) rebuilds the unit, checks its source lines and native extent, replays the accepted Graphics initializer and lock helpers, and restores every address field. The completed 247-byte routine is the only credited interval. The bitmap image, lock and drawing context retain their existing owners. The upstream source revision in which the additional call first appeared is unknown.

For a source edit, modify the [bitmap unit](../../recovered/pascal-graphics-bitmap-assign/Graphics.pas) and follow the [build guide](../../recovered/README.md). Assign a bitmap with an active drawing context, a nil source and a different graphic type. Source-edit and runtime checks remain pending.
