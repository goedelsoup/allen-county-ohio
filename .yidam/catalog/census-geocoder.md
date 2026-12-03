---
name: Census Geocoder
description: >-
  The Census Bureau's keyless service that takes a street address or a coordinate pair and
  returns the census geography holding it — county, county subdivision, incorporated place,
  tract and block. It is what this corpus asks when a postal address has to be turned into a
  jurisdiction, and for three months it was cited under two other sources' names.
type: api
obtained: true
retrieved: 2026-12-03
ttl_days: 365
location:
  - kind: url
    value: https://geocoding.geo.census.gov/
    description: >-
      The service root. Everything below is under `/geocoder/`; no key, JSON on `format=json`.
  - kind: url
    value: https://geocoding.geo.census.gov/geocoder/geographies/onelineaddress
    description: >-
      An address in, its geographies out. Parameters `address`, `benchmark`, `vintage`, `format`.
      A match carries `matchedAddress`, interpolated `coordinates`, the `tigerLine` it was placed
      on with a `side`, the address range of that line in `addressComponents`, and `geographies`.
  - kind: url
    value: https://geocoding.geo.census.gov/geocoder/geographies/coordinates
    description: >-
      A point in, its geographies out. Parameters `x` (longitude), `y` (latitude), `benchmark`,
      `vintage`, `format`. No address matching is involved, so there is no range and no side.
  - kind: url
    value: https://geocoding.geo.census.gov/geocoder/benchmarks
    description: >-
      The address-range benchmarks on offer; `/geocoder/vintages?benchmark=<name>` lists the
      geography vintages each one can be read against.
---

**What it is for here.** A postal address names a post town and says nothing about the
jurisdiction the ground is in, which is the argument of
[a postal address is not a municipality](../decisions/a-postal-address-is-not-a-municipality.yml).
This service is how the corpus gets from the one to the other: an address or a point goes in and
the township, the municipality if there is one, and the block come back.

**It places an address by interpolating along a street segment, not by finding a building.** Each
match names a TIGER line, a side of it and the range of house numbers that line carries, and the
coordinates returned are a position along that range. [verified] — the retrievals here. So the
answer is where the Bureau's address ranges put a number, which for a campus set back from the
road it is addressed on is the roadside and not the ground.

**Two choices are made on every request, and the answer can depend on both.** The `benchmark` is
the cut of address ranges and the `vintage` is the cut of boundaries they are read against. On
2026-12-03 the service offered four benchmarks — `Public_AR_Current`, `Public_AR_ACS2026`,
`Public_AR_LUCA` and `Public_AR_Census2020` — and under the last of them the vintages
`Census2020_Census2020` and `Census2010_Census2020`. [verified] — `/geocoder/benchmarks` and
`/geocoder/vintages`. `Public_AR_Current` is re-cut by the Bureau and does not stay what it was,
which is why this entry carries a one-year TTL where
[TIGERweb's 2020 service](tigerweb-census2020.md) carries five.

**What the corpus rests on it, re-run on 2026-12-03.** Five lookups, each against
`Public_AR_Current` and `Census2020_Current`:

    4240 Campus Dr, Lima 45804        Bath township, no place      block 390030113012040
    800 Ambrose Dr, Delphos 45833     Marion township, Delphos     block 390030140003029
    1760 N Eastown Rd, Lima 45807     American township, no place  block 390030109001002
    1441 N Cable Rd, Lima 45805       Lima city                    block 390030109001022
    40.674411, -83.918481             Auglaize township            block 390030115001041

All five are in Allen County. [verified] — the retrievals here. The first, second, third and
fifth are what the nodes citing this entry say. The fourth is not.

**1441 North Cable Road does not come back the way this corpus says it does.**
[The University of Northwestern Ohio](../corpus/organization/university-of-northwestern-ohio.yml)
states that the Bureau puts its address in unincorporated American Township, inside no
municipality, and three nodes state that the Ohio State Beauty Academy's address is in the same
block as the university's. On 2026-12-03 the address matched once, on a line whose right side
carries 1401–1499, in Lima city — county subdivision `3900343554`, place `3943554` — and in
block `390030109001022`, where the academy's address is in block `390030109001002`. The answer
was the same under `Public_AR_Current` with either current vintage and under
`Public_AR_Census2020` with `Census2020_Census2020`. [verified] — the retrievals here.

[open] Which of the two is wrong. The nodes date from 2026-08-31 and no request from that day is
kept, so it is not known whether the address was asked, or the institution's coordinates, or
whether the answer was read from [the landmark polygon](census-tiger-landmarks.md) the Bureau
draws for the campus, which is a different question from where the street address falls. The
nodes are not revised by this entry, and the university's `seated-in` edge still names the
landmark file as its source. It would close on a re-read of those statements against a
request that is written down.

**A misspelt street matched anyway.**
[CMS's provider file](cms-nursing-home-care-compare.md) spells Ambrose Drive `AMBOSE`. Asked for
`800 Ambose Dr` on 2026-12-03 the service returned the single match `800 AMBROSE DR, DELPHOS, OH,
45833`, the same one the correct spelling returns. [verified] — the retrievals here. That entry
says the geocoder has to be asked twice; on this day once was enough, and nothing here says what
it did in September.

**Why it is an entry of its own.** Eight links in the corpus were labelled *the Census geocoder*
and pointed at [the landmark files](census-tiger-landmarks.md), a ninth pointed at
[TIGERweb](tigerweb-census2020.md), and a tenth at the bare host with no entry behind it. Neither
entry is this service: the landmark file is a download that knows nothing about addresses, and
TIGERweb answers for a point and not for a house number. The links were re-pointed here on
2026-12-03, and the two structured edges whose prose already attributed them to the geocoder went
with them.
