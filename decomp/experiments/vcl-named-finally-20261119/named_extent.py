"""Bind the separately named native entry and following owner of each method."""
from pathlib import Path

from trial import require, v


EXTENT = v.D / 'experiments/vcl-extended-dispatch-20261119/extended_extent.py'
extent = v.load('_named_vcl_extent', EXTENT)
INPUTS = (Path(__file__).resolve(), EXTENT, extent.BASE, extent.prior.DMT_PATH, extent.prior.METADATA_PATH)
AFTER = {
    'Graphics.UpdateDIBColorTable': 'Graphics.FixupBitFields',
    'Graphics.TPatternManager.FreePatterns': 'Graphics.AllocPatternBitmap',
    'Controls.TDockZone.SetControlName': 'Controls.ParentNotLast',
}


class NamedExtent(extent.ExtendedDispatchProof):
    def dispatch(self, row, ca):
        symbol = row['symbol']
        endpoint = AFTER[symbol]
        require(self.idr[endpoint.casefold()] == {row['native_upper']}, 'Native following function differs')
        return dict(kind='independent named native entry and following callable', symbol=symbol,
                    entry=row['va'], following=endpoint, upper=row['native_upper'], compiled_address=ca)
