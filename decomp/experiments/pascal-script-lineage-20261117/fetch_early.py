"""Fetch concrete historical source distribution links without running their code."""
import concurrent.futures
from acquire import LOCAL, fetch, save

queries = [('antp-source-rar', 'https://update.antp.be/amc/amc_sources.rar'),
           ('torry-current-ifps3', 'https://torry.net/download/vcl/vcltools/scripts/cajscrpt.zip'),
           ('torry-ifps3-available', 'https://archive.org/wayback/available?url=torry.net/download/vcl/vcltools/scripts/cajscrpt.zip&timestamp=20020101'),
           ('ucla-ifps-available', 'https://archive.org/wayback/available?url=www.physics.ucla.edu/cms/mey/ZACH_FINAL/ifps/&timestamp=20020101')]
rows = []
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
    for row in pool.map(fetch, queries):
        rows.append(row)
        save('early-acquisition.json', {'requests': rows})
        print(row['label'], row['http'], row['bytes'], row['error'][:80], flush=True)
