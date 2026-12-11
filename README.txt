Data Source: BAMF-NAvI, BAMF

VARIABLE OVERVIEW
=================

stoId – Identifier of the course location.
traegerId – Identifier of the course provider.
name – Name of the provider organisation.
strasse – Street address of the organisation.
plz – Postal code.
ort – City or municipality.
ags – Eight-digit official municipality-level regional code.
id – Identifier of an individual course offer; may change when offer characteristics change.
kennung – Stable course identifier; one course may have multiple offer IDs.
beginn – Planned or actual course start date.
ende – Planned course end date.
istTeilzeit – Indicates whether the course is part-time.
wochenstunden – Number of course hours per week.
kursartId – Course type, stored as categorical text labels.
istFuerWiederholer – Indicates whether the course is open to repeat participants.
unterrichtszeitenId – Teaching time of day, stored as categorical text labels.
hatKinderaufsicht – Indicates whether childcare is provided.
barrierefreiBitsum – Bit field encoding up to seven accessibility-related features; individual bit meanings are undocumented.
istInPlanung – Indicates whether the course is listed as planned.
aktuellerAbschnittId – Identifier of the current course section.
hatUnterbrechungen – Indicates whether the course has planned interruptions.
freiePlaetze – Number of available places.
maxTeilnehmer – Maximum number of participants.
x – Projected UTM X coordinate of the course location.
y – Projected UTM Y coordinate of the course location.
scraping_time – Date and time of data collection.
scrape_datum – Calendar date of the scraping observation.
scrape_woche – ISO calendar week of the scraping observation.
scrape_wochentag – Day of the week of the scraping observation.
beginn_woche – ISO calendar week of the course start date.
tage_bis_beginn – Days between scraping date and course start date.
anteil_frei – Share of available places relative to maximum capacity.
plaetze_belegt – Estimated number of occupied places.
ags_bl – Federal-state component of the official regional code.
ags_kreis – District-level component of the official regional code.
bundesland – Federal state assigned using the regional code.
bundesland_kurz – Abbreviated federal-state code.
ist_geisterkurs – Indicator for courses never observed as running and more than 14 days overdue.
kursart_gruppe – Grouped classification of course types based on kursartId.

NOTE:
Variables marked as derived are generated during data preparation.
kursartId and unterrichtszeitenId contain categorical text labels,
not numerical identifiers. barrierefreiBitsum is a bit field;
the meanings of individual bits are not documented.
