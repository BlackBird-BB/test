#!/bin/sh
python3 - <<'PY'
import subprocess, re, sys
p = subprocess.Popen(['/readflag'], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
buf = ''
while True:
    ch = p.stdout.read(1)
    if ch == '':
        break
    buf += ch
    if 'input your answer:' in buf:
        break
print('===FLAG_BEGIN===', file=sys.stderr)
print(buf, end='', file=sys.stderr)
expr = None
for line in buf.splitlines():
    if line.strip().startswith('('):
        expr = line.strip()
if expr and p.stdin:
    expr = re.sub(r'[^0-9+\-() ]', '', expr)
    ans = eval(expr)
    p.stdin.write(str(ans) + '\n')
    p.stdin.flush()
    rest = p.stdout.read()
    print(rest, end='', file=sys.stderr)
print('===FLAG_END===', file=sys.stderr)
PY
exit 0