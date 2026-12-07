import argparse
from collections import Counter
from pathlib import Path


def main():
    parser = argparse.ArgumentParser(
        description="Count storage read timeouts in a hardware event log."
    )
    parser.add_argument("log", type=Path, help="Path to the incident log")
    args = parser.parse_args()

    timeouts_by_path = Counter()
    timeouts_by_drive = Counter()

    try:
        with args.log.open(encoding="utf-8") as log:
            for line in log:
                fields = dict(
                    token.split("=", 1)
                    for token in line.split()
                    if "=" in token
                )
                if fields.get("event") != "read_timeout":
                    continue

                path = f"{fields['hba']}/{fields['port']}"
                timeouts_by_path[path] += 1
                timeouts_by_drive[fields["drive"]] += 1
    except (OSError, KeyError) as exc:
        parser.exit(1, f"Error reading incident data: {exc}\n")

    print("Read timeouts by path")
    for path, count in timeouts_by_path.most_common():
        print(f"  {path}: {count}")

    print("\nRead timeouts by drive")
    for drive, count in timeouts_by_drive.most_common():
        print(f"  {drive}: {count}")


if __name__ == "__main__":
    main()
