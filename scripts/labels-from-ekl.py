"""Code labels from an EKOS ledger, for lakehouse-docs `--labels` (EKOS RFC 0298 R2).

Reads, on stdin, the output of
    ekos --project <p> ekl "FIND Object WHERE kind = 'ModelTable' RETURN table_name, columns"
(a header line, then `<table>\t<columns as JSON>` per row) and writes
{table: {column: {code: label}}} in lower case, for every column the application model lists
values for. A pipeline planned before its tests carried `meta.labels` gets its labels this way.
"""

import json
import sys


def main() -> int:
    out: dict[str, dict[str, dict[str, str]]] = {}
    for line in sys.stdin:
        table, _, cols = line.rstrip("\n").partition("\t")
        if not cols.startswith("{"):
            continue
        for column, facts in json.loads(cols).items():
            values = {k: v for k, v in (facts.get("values") or {}).items() if v}
            if values:
                out.setdefault(table.lower(), {})[column.lower()] = values
    json.dump(out, sys.stdout, indent=0, sort_keys=True)
    sys.stdout.write("\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
