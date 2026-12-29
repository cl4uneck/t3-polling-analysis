from pathlib import Path
import hashlib
import json
import sqlite3
import pandas as pd

root = Path(__file__).resolve().parent
data = root / 'data'
meta = json.loads((data / 'p1_meta.json').read_text(encoding='utf-8'))
conn = sqlite3.connect(':memory:')
for name, digest in meta['sha256'].items():
    path = data / name
    assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, name
    pd.read_csv(path).to_sql(path.stem, conn, index=False)

runs = pd.read_sql_query('select * from p1_runs order by run_order', conn)
assert runs.config_id.tolist() == sum(meta['workload']['blocks'], [])
assert set(meta['actual_window_ms_by_run']) == set(runs.run_id)
assert all(abs(ms - 126000) < 350 for ms in meta['actual_window_ms_by_run'].values())

results = {}
for path in sorted((root / 'sql').glob('*.sql')):
    rows = conn.execute(path.read_text(encoding='utf-8')).fetchall()
    results[int(path.name[:2])] = rows
    print(f'{path.name}: {len(rows)} rows')

assert set(results) == set(range(1, 29))
assert results[1] == [(0,)]
assert all(not results[i] for i in (2, 3, 4, 23))
assert results[5] == [(1240,) * 4] and results[6] == [(1260,) * 5]
assert all(len(results[i]) == 20 for i in (8, 9, 24, 28))
assert all(n == 62 and actual == reported for _, n, actual, reported in results[8])
assert all(n == 63 and (avg, peak) == (a, p) for _, n, avg, peak, a, p in results[9])
assert len(results[22]) == 4 and all(row[1:4] == (5, 5, 1) for row in results[22])
assert all(max(map(abs, row[1:])) <= 0.00005 for row in results[24])
assert all(a == b and c == d for _, a, b, c, d in results[28])
assert len(results[12]) == len(results[13]) == 16
print('\nChecks passed. Mean paired differences vs. bundled:')
for name, cpu, _, latency, _, heap in results[25]:
    print(f'{name}: CPU {cpu:+.3f} pp, P95 {latency:+.2f} ms, JS heap {heap:+.2f} MB')
conn.close()
