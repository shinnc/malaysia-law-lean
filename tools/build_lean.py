"""Run Lake and print measured elapsed time and the OS child RSS statistic."""

import resource
import subprocess
import sys
import time

started = time.monotonic()
run = subprocess.run(["lake", "build"], check=False)
usage = resource.getrusage(resource.RUSAGE_CHILDREN)
rss_mib = usage.ru_maxrss / (1024 * 1024 if sys.platform == "darwin" else 1024)
print(f"Lake exit {run.returncode}, {time.monotonic() - started:.2f} s wall,"
      f" {rss_mib:.1f} MiB maximum child RSS", flush=True)
raise SystemExit(run.returncode)
