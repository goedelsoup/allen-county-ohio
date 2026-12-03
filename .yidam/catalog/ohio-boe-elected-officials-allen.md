---
name: Ohio county elected officials lookup — Allen County
description: >-
  The Ohio boards of elections' own roster of every elected official of a county, with party
  and with the exact day each term begins and ends. It is the first source in this corpus that
  dates a present-day office holding to the day, and the first that covers the county's elected
  offices as a set rather than one at a time. It is indexed by voting precinct, not by county,
  and the county's whole roster is the union of its eighty-eight precinct pages.
type: dataset
obtained: true
retrieved: 2026-09-09
ttl_days: 180
location:
  - kind: url
    value: https://lookup.boe.ohio.gov/vtrapp/allen/cnm.aspx?task=voter&prsid=0004__1
    description: One precinct's ballot of offices, with holder, party, term start and term end
  - kind: url
    value: https://lookup.boe.ohio.gov/vtrapp/<county>/cnm.aspx?task=voter
    description: >-
      The same application for any Ohio county — `putnam`, `auglaize`, and the other eighty-five.
      **This entry's name is narrower than the source it describes**, and is kept because dozens of
      nodes cite it. It is an ASP.NET form: GET the page, POST back with `cmbDistrictCat` set to a
      district type, then POST again with `btnsubmit`, carrying `__VIEWSTATE`,
      `__VIEWSTATEGENERATOR` and `__EVENTVALIDATION` and a cookie jar. `X3` returns a whole county's
      officials in one response — 754 KB for Putnam — and `8` returns its school boards. A
      `cmbDistName` filter appears after the first postback and lists the districts by name.
  - kind: url
    value: https://lookup.boe.ohio.gov/vtrapp/allen/cnm.aspx?task=voter&prsid=NNNN__1
    description: >-
      The same page for any precinct. Allen County's precincts are 0001 through 0088; 0089 and
      above return an empty page. The union of the eighty-eight is the county's whole roster.
      **Precincts 0005 through 0027 are the City of Lima's**, three or four to each of its seven
      wards, and are the only pages that carry the city's own offices.
      **It refuses a default client.** A request without a browser user agent is answered 403 with
      an "Ohio Secretary of State's Office Website Maintenance" page that is not maintenance; the
      same URL with an ordinary browser user-agent string returns the roster.
---

**It answers the same question two ways and the answers differ.** Queried precinct by precinct,
Allen County's roster carries nine boards of education; queried by district type it carries twelve,
adding Columbus Grove, Pandora-Gilboa and Waynesfield-Goshen, whose districts hold ground here and
whose boards no Allen precinct ballots. Neither view is wrong: the first lists what an elector votes
on and the second lists the boards of every district in the county. A reader who takes either for
the other gets a true sentence about the wrong thing.

**It renders the same person differently in different counties.** The fifteen members of those three
boards appear on the Allen roster and on the Putnam and Auglaize rosters, and eight of the fifteen
are spelled identically. Angie Basinger on one page is Angela Lynn Basinger on another; Kevin Ewing
is Kevin D Ewing. There is no identifier on a holder, so joining people across counties is a string
match on a name the source does not stabilise.

**It closes the corpus's largest structural gap.** Before it, the `office` class held two instances —
[the sheriff](../corpus/office/allen-county-sheriff.yml) and the mayor of Lima — against the nine
elected county offices Ohio gives every county. This source names all nine, with the holder, the
party and the term dates of each. [verified]

**Nine offices, one party.** Every one of the nine county officers and all four common pleas judges
is recorded (R). [verified] The corpus does not read that as a fact about the county's voters
without an election return beside it; see [the returns](openelections-ohio.md).

**Its term dates are day-precision and they are not uniform**, which is the part a roster of names
would have hidden:

      commissioners     1/1/2023–12/31/2026 · 1/2/2025–1/1/2029 · 1/3/2025–1/2/2029
      auditor           3/13/2023–3/7/2027
      the other seven   1/6/2025–12/31/2028, except the treasurer at 9/1/2025–9/2/2029
      judges            six-year terms, three of the four beginning in February

Three consecutive days in January for three commissioners looks like a data-entry artifact and is
not one: [the statute](ohio-revised-code.md) assigns the first, second and third day of January to
distinguish the seats. The auditor's March date is statutory in the same way. Both were read here
before the statute was read, and the statute predicted both.

**It reaches far past the county, and the corpus reads only part of it.** The roster is organized
from the President down: federal offices, statewide executives, the Supreme Court, the court of
appeals, state legislators, county officers, municipal officers, township trustees and school
boards. This corpus takes from it the officers whose constituency is smaller than the state and
includes this county's ground, and records the rest here rather than as nodes. [verified]

The statewide and national officers it names, recorded once and not as nodes because they are
identical for all eighty-eight Ohio counties: Donald J. Trump as President; Bernie Moreno and Jon
Husted (appointed) as United States Senators; Mike DeWine as Governor, Dave Yost as Attorney
General, Keith Faber as Auditor of State, Frank LaRose as Secretary of State and Robert Sprague as
Treasurer of State; Sharon L. Kennedy as Chief Justice with Justices Megan E. Shanahan, Joseph T.
Deters, Daniel R. Hawkins, Jennifer Brunner, Pat Fischer and Pat DeWine; and Kristie Reighard on
the State Board of Education. [verified]

**One party, with a single exception, and the exception is statewide.** Every officer on this
roster whose constituency includes Allen County and is smaller than Ohio is recorded (R) — nine
county officers, six judges of two county courts, four appellate judges, a state senator and a
state representative. The only (D) anywhere on it is Justice Jennifer Brunner, elected statewide.
[verified] The corpus does not read that as a fact about this county's voters without an election
return beside it; see [the returns](openelections-ohio.md).

**What it does not carry.** No prior holders, so it dates the current term and not the beginning of
service — [the sheriff](../corpus/office/allen-county-sheriff.yml) has held office since 2017 and
appears here with a term beginning in 2025. Both are true and they answer different questions. It
gives no biography, no age, no district, and nothing about appointed officials — meaning offices
that are filled by appointment rather than election, of which this county has many and this roster
none. That is a different thing from an *elective* office whose sitting holder arrived by
appointment, and the roster is explicit about those; see below.

## What one precinct page is, and what it is not

**The URL is keyed to a precinct, and the earlier reading of this source did not know that.** The
page named above is the ballot of one precinct: it lists the offices the voters of that precinct
choose, and no others. Precinct 0004 votes for the President, the county offices, the Delphos city
offices, the Marion Township offices and the Delphos school board — forty-four offices out of the
hundred and one this county holds. Everything the first reading concluded from it was true, and it
was a quarter of the roster.

**The whole roster is the union of eighty-eight pages.** Retrieved by walking `prsid` from `0001`
to `0092`; the first eighty-eight carry offices and the last four return an empty page, which is
how the precinct count was established rather than assumed. Deduplicating on the office name and
the hidden `hid_office` code the page carries gives:

      class of government          offices  seats  held  vacant  appointed
      townships                         24     48    48       0          1
      villages                          15     52    47       5         25
      cities (Lima, Delphos)            13     21    21       0          6
      school boards and the ESC         10     50    50       0          7
      county offices and courts         21     22    22       0          0
      state and federal                 18     25    23       2          1
      ---------------------------------------------------------------------
      total                            101    218   211       7         40

**It marks how a sitting officer arrived.** A holder who was appointed to fill a vacancy carries
`*Appointed*` beside the name, and forty of the two hundred and eleven seated officers do.
[verified] It also prints unfilled seats in the holder's place, as `1 Vacant Seat` or `2 Vacant
Seats` with the term the seat would run — so a seat nobody holds is a row and not an absence, which
is the only reason the vacancies above can be counted at all.

**One thing in it is wrong on its face and one thing that looked wrong is a value.** Delphos's
president of council is given a term commencing `1/1/2204`, which is a typo and is recorded rather
than repaired. [verified] Five holders — an Amanda trustee, a Monroe trustee, the Bath and Perry
fiscal officers and one Supreme Court justice — are given `Commences: n/a` against a real expiry,
and **that field is not missing: it marks a holder who won an unexpired term.** The four township
ones are exactly the four people who won an unexpired term at the November 2025 election, with no
fifth of either kind, and the justice holds a two-year term in a six-year office. [verified] —
[the seat-by-seat join](../corpus/measure/who-won-and-who-sits.yml). The corpus still prints no
commencement date for those five, because the roster does not know when a partial term was taken
up; it now says what the blank means. See
[a blank field may be a value](../decisions/a-blank-field-may-be-a-value.yml).

**Read twice, ten days apart, and one seat moved.** On 30 August the roster showed 211 of 218 seats
held and 40 holders appointed; on 9 September it shows 210 held and 39 appointed. The difference is
one seat on the governing board of the educational service centre, which Walter W. Paxson held by
appointment to a term running to 31 December 2027 and which now reads `1 Vacant Seat`. [verified] —
the two readings. Nothing in the roster says why, and no other seat in the county changed. **The
source is dated to the minute** — `The Elected Official Information was last updated:` at the head
of every page — so a reading of it is a reading of a day and not of a term.
