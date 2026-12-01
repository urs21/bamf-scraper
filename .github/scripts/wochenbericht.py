"""Wochenbericht für den BAMF-Scraper.

Liest die RDS-Dateinamen im Repo (= an welchen Tagen Daten da sind) und
scrape_log.csv (= Retries je Lauf) und schreibt einen Text-Bericht auf stdout.
In GitHub Actions wird zusätzlich der Mail-Betreff nach $GITHUB_OUTPUT geschrieben.

Aufruf:  python3 .github/scripts/wochenbericht.py > bericht.txt
"""
import csv
import os
import re
import subprocess
from collections import defaultdict
from datetime import date, datetime, timedelta, timezone
from pathlib import Path

TAGE = 7
WOCHENTAGE = ["Mo", "Di", "Mi", "Do", "Fr", "Sa", "So"]


def rds_tage():
    """Tage, für die eine bamf_courses_YYYY-MM-DD_*.rds im Repo liegt."""
    try:  # im Workflow: Dateiliste aus git (RDS-Inhalte werden nicht heruntergeladen)
        namen = subprocess.run(["git", "ls-tree", "--name-only", "HEAD"],
                               capture_output=True, text=True, check=True).stdout.split()
    except (subprocess.CalledProcessError, FileNotFoundError):
        namen = [p.name for p in Path(".").glob("bamf_courses_*.rds")]
    tage = defaultdict(int)
    for n in namen:
        m = re.match(r"bamf_courses_(\d{4}-\d{2}-\d{2})_", n)
        if m:
            tage[date.fromisoformat(m.group(1))] += 1
    return tage


def log_eintraege():
    """Läufe aus scrape_log.csv, gruppiert nach Tag (UTC)."""
    pfad = Path("scrape_log.csv")
    tage = defaultdict(list)
    if pfad.exists():
        with pfad.open(newline="", encoding="utf-8") as f:
            for z in csv.DictReader(f):
                tag = datetime.strptime(z["zeitpunkt_utc"], "%Y-%m-%d %H:%M:%S").date()
                tage[tag].append(z)
    return tage


def main():
    heute = datetime.now(timezone.utc).date()
    zeitraum = [heute - timedelta(days=d) for d in range(TAGE, 0, -1)]  # die 7 Tage vor heute
    rds, log = rds_tage(), log_eintraege()

    zeilen, tage_ohne_daten, retries_gesamt, max_versuche = [], 0, 0, 1
    for tag in zeitraum:
        label = f"{WOCHENTAGE[tag.weekday()]} {tag:%d.%m.}"
        laeufe = log.get(tag, [])
        if rds.get(tag, 0) == 0:
            tage_ohne_daten += 1
            zeilen.append(f"{label}   KEINE DATEN")
            continue
        if not laeufe:
            zeilen.append(f"{label}   ja     (kein Protokolleintrag)")
            continue
        r = sum(int(l["retries"]) for l in laeufe)
        mv = max(int(l["max_versuche"]) for l in laeufe)
        letzter = laeufe[-1]
        retries_gesamt += r
        max_versuche = max(max_versuche, mv)
        zeilen.append(f"{label}   ja     {int(letzter['kurse']):>6}  {r:>7}  {mv:>13}  "
                      f"{float(letzter['dauer_min']):>5.1f} min")

    if tage_ohne_daten == 0 and retries_gesamt == 0:
        betreff = "BAMF-Scraper Wochenbericht: alles ok"
    else:
        teile = []
        if tage_ohne_daten:
            teile.append(f"{tage_ohne_daten} Tag(e) ohne Daten")
        if retries_gesamt:
            teile.append(f"{retries_gesamt} Retries")
        betreff = "BAMF-Scraper Wochenbericht: " + ", ".join(teile)

    repo = os.environ.get("GITHUB_REPOSITORY", "")
    server = os.environ.get("GITHUB_SERVER_URL", "https://github.com")

    print(f"BAMF-Scraper - Wochenbericht {zeitraum[0]:%d.%m.} bis {zeitraum[-1]:%d.%m.%Y}")
    print()
    print("Tag         Daten   Kurse  Retries  Max. Versuche  Dauer")
    print("\n".join(zeilen))
    print()
    print(f"Tage mit Daten: {TAGE - tage_ohne_daten}/{TAGE}")
    print(f"Retries gesamt: {retries_gesamt} (hoechstens {max_versuche} Versuche fuer eine Koordinate)")
    print()
    print("Erlaeuterung: Ein Retry heisst, der BAMF-Server hat eine Anfrage gesperrt")
    print("(HTTP 406, Anfrage-Limit) und der Scraper hat nach 60 s erneut gefragt.")
    print("Steigen die Retries ueber mehrere Wochen, hat das BAMF das Limit verschaerft;")
    print("dann die Pause (Sys.sleep) in 02_scrape_courses.R erhoehen.")
    if repo:
        print()
        print(f"Laeufe: {server}/{repo}/actions")

    ausgabe = os.environ.get("GITHUB_OUTPUT")
    if ausgabe:
        with open(ausgabe, "a", encoding="utf-8") as f:
            f.write(f"betreff={betreff}\n")


if __name__ == "__main__":
    main()
