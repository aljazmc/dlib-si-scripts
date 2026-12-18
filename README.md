# dlib-si-scripts

[![license: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
[![Bash: + GNU wget](https://img.shields.io/badge/Bash-%2B%20GNU%20wget-4eaa25?logo=gnubash&logoColor=white)](#requirements)
[![source: dLib.si, Digital Library of Slovenia](https://img.shields.io/badge/source-dLib.si%2C%20Digital%20Library%20of%20Slovenia-c8102e)](https://www.dlib.si)
[![periodicals: newspapers · magazines · journals](https://img.shields.io/badge/periodicals-newspapers%20%C2%B7%20magazines%20%C2%B7%20journals-8a5a00)](#periodicals)
[![design: one standalone script per periodical](https://img.shields.io/badge/design-one%20standalone%20script%20per%20periodical-555555)](#usage)
[![downloads: PDF + plain text, or Sibelius scores](https://img.shields.io/badge/downloads-PDF%20%2B%20plain%20text%2C%20or%20Sibelius%20scores-0a7bbb)](#usage)
[![auth: your cookies.txt (Netscape format)](https://img.shields.io/badge/auth-your%20cookies.txt%20%28Netscape%20format%29-d97706)](#manual-cookies)
[![polite: waits 5–7 s between requests](https://img.shields.io/badge/polite-waits%205%E2%80%937%20s%20between%20requests-555555)](#usage)
[![language: Slovenian content](https://img.shields.io/badge/language-Slovenian%20content-005ce6)](#periodicals)
[![run: ./<Periodical>.sh](https://img.shields.io/badge/run-.%2F%3CPeriodical%3E.sh-333333?logo=gnubash&logoColor=white)](#usage)
[![platform: GNU/Linux](https://img.shields.io/badge/platform-GNU%2FLinux-fcc624?logo=linux&logoColor=white)](#requirements)
[![lint: ShellCheck](https://img.shields.io/badge/lint-ShellCheck-4b5563)](CONTRIBUTING.md)
[![Conventional Commits: 1.0.0](https://img.shields.io/badge/Conventional%20Commits-1.0.0-fe5196?logo=conventionalcommits&logoColor=white)](CONTRIBUTING.md#commits)
[![Last commit](https://img.shields.io/github/last-commit/aljazmc/dlib-si-scripts?logo=github&logoColor=white)](https://github.com/aljazmc/dlib-si-scripts/commits/main)

**Complete periodicals from the [Digital Library of Slovenia](https://www.dlib.si),
each with a single command.** The repository provides one script for each of 156
newspapers, magazines and journals. Each script downloads every issue the library
lists, as PDF and plain text.

## Quick start

```sh
git clone https://github.com/aljazmc/dlib-si-scripts.git
cd dlib-si-scripts
# save your cookies.txt here; see "Manual cookies"
./Analiza.sh
```

The issues of *Analiza* are then saved in the folder `Analiza`, as `PDF.<n>.pdf`
and `TEXT.<n>.txt`.

## Requirements

- Bash, the standard GNU utilities and `wget`
- a `cookies.txt` file containing your dlib.si session

## Manual cookies

The scripts download files as your browser would, so they require the browser's
dlib.si cookies, saved as `cookies.txt` in the folder they are run from. Without
that file, they exit before downloading anything.

1. Install a browser extension that exports cookies in the Netscape format, such
   as *cookies.txt* for Firefox or *Get cookies.txt LOCALLY* for Chrome.
2. Open [www.dlib.si](https://www.dlib.si), log in if you have an account, and
   open a search and an issue, so that the site sets its cookies.
3. Export the cookies **of this site only** and save them as `cookies.txt`.

> [!WARNING]
> `cookies.txt` contains your session. Never share it; git ignores it.

<details>
<summary>Without an extension</summary>

Press `F12` on dlib.si and locate the cookies under *Storage* (Firefox) or
*Application* (Chrome). Write them to `cookies.txt`, one per line, below this
header line:

```
# Netscape HTTP Cookie File
www.dlib.si	FALSE	/	TRUE	0	SomeCookieName	SomeCookieValue
```

The seven fields are separated by **tabs**, not spaces:

| Field | Value |
| --- | --- |
| Domain | as shown, for example `www.dlib.si` or `.dlib.si` |
| Include subdomains | `TRUE` if the domain starts with a dot, otherwise `FALSE` |
| Path | usually `/` |
| HTTPS only | `TRUE` if the cookie is marked *Secure*, otherwise `FALSE` |
| Expires | a Unix timestamp in seconds, `0` for a session cookie |
| Name, value | as shown |

</details>

## Usage

Run the script of the desired periodical, for example `./SlovenskiNarod.sh`.

- **Resumable.** Running a script again downloads only the issues that are not
  present yet, and ends with a report such as `3 pdfs are missing`.
- **Standalone.** A script depends on no other file in this repository. Copy it to
  any folder, place `cookies.txt` next to it, and run it there.
- **Rate-limited.** Files are downloaded one at a time, with a pause of 5–7
  seconds between requests, so the largest periodicals take days:

| Periodical | Issues (approx.) |
| --- | --- |
| Slovenski Narod | 23,200 |
| Slovenec | 21,200 |
| Marburger Zeitung | 15,900 |
| Dogovori članki | 9,600 |
| Jutro | 9,100 |

*Novi Akordi* is a sheet-music periodical; its script downloads Sibelius scores
(`.sib`) instead of plain text.

## Troubleshooting

| Symptom | Solution |
| --- | --- |
| `Please extract the 'cookies.txt' …` | There is no `cookies.txt` in the folder the script is run from. |
| `There were some problems with downloading files from dlib.si` | The library returned an error. Wait a moment and run the script again. |
| Many files remain missing after repeated runs | The session has expired. Export a new `cookies.txt`. |
| A few files remain missing after repeated runs | The library lists them but most likely does not hold the files. |

## Periodicals

Each script is named after the periodical's title, without spaces or
punctuation: *Acta Histriae* is `ActaHistriae.sh`. To add a periodical, see
[Adding a periodical](CONTRIBUTING.md#adding-a-periodical).

<details>
<summary>All 156 periodicals</summary>

1551, Academica Turistica, Acrocephalus, Acta Agriculturae Slovenica, Acta Biologica Slovenica, Acta Carsologica, Acta Chimica Slovenica, Acta Ecclesiastica Sloveniae, Acta Geographica Slovenica, Acta Geotechnica Slovenica, Acta Histriae, Acta Hydrotechnica, Acta Medico Biotechnica, Advances in Business Related Scientific Research Journal, Advances in Production Engineering and Management, Akademija MM, Akademski Glas, Analiza, Andragoska Spoznanja, Angeljcek, Annales Series Historia et Sociologia, Annales Series Historia Naturalis, Anthropos, Arheoloski Vestnik, Arhitektov Bilten, Arhivi, Ars et Humanitas, Ars Mathematica Contemporanea, Asian Studies, Avtonomist, Blejske Delavnice iz Fizike, Bojevnik, Casopis za Kritiko Znanosti, Casopis za Zgodovino in Narodopisje, Cas, Central European Public Administration Review, CEPS Journal, Communio, Delavec, Delavske Novice, Delo 1928, Delo in Varnost, Delovni Zvezki Zavod za Makroekonomske Analize in Razvoj, Delo Zivljenje, De Musica Disserenda, Development Report, Didakta, Dignitas, Dileme, Dogovori Clanki, Domoljub, Druzboslovne Razprave, Drzavni Zakonik za Kraljevine in Dezele v Drzavnem Zboru Zastopane, Dynamic Relationships Management Journal, Economic and Business Review, Economic Issues, Edinost in Dialog, Ekonomija Plus, Ekonomski Izzivi, Ekonomsko Ogledalo, Elektrotehniski Vestnik Clanki, Evgenika, Farmacevtski Vestnik, Farmakon, Filozofski Vestnik, Fizika v Soli, Folia Biologica et Geologica, Gasilec, Geodetski Vestnik, Geografija v Soli, Geografski Obzornik, Geografski Vestnik, Geologija, Glasbena Mladina, Glasilo Drustva Ekonomistov Maribor, Glas Podzemlja, Glas, Glej Netopir, Gospodar in Gospodinja, Gospodar, Gospodarska Gibanja, Gostilnicar, Gozdarski Vestnik, Gradbeni Vestnik, IB Revija, Igra Ustvarjalnosti, Informatica Medica Slovenica, Informatica, International Journal of Euro Mediterranean Studies, Izzivi Managementu, Izzivi Prihodnosti, Javna Uprava, Jezikoslovni Zapiski, Jutro, Kakovostna Starost, Kinesiologia Slovenica, Klik, Kmetijske in Rokodelske Novice, Kronika, LIFE NarcIS, Linguistica, Literatura, Lovec, Management, Managing Global Transitions, Marburger Zeitung, Matematika v Soli, Mednarodna Revija za Javno Upravo, Natura Sloveniae, Moj Planet, Novi Akordi, Novi Cas, Obzornik za Matematiko in Fiziko, Obzornik Zdravstvene Nege, Organizacija, Pettauer Zeitung, Planinski Vestnik, Problemi Eseji, Problemi Literatura, Problemi Razprave, Problemi, Psiholoska Obzorja Clanki, Psiholoska Obzorja, Ptujcan, Revija za Univerzalno Odlicnost, Slavisticna Revija, Slovenec, Slovenski List 1896, Slovenski List 1937, Slovenski Narod, Slovenski Tednik, Socialist, Socialno Delo Mix, Sodobnost 1933, Sodobnost 1963, Strojniski Vestnik, Studia Mythologica Slavica, Tednik, Teorija in Praksa, Tim, Uporabna Informatika, Uprava, Uradni List Ljudske Republike Slovenije, Uradni List Socialisticne Republike Slovenije, Uradni Vestnik Mestne obcine Ptuj, Uradno Glasilo Slovenskih Obcin, Varstvo Narave, Ventil, Vestnik Instituta za Marksisticne Studije, Zbornik za Umetnostno Zgodovino, Zdravniski Vestnik, Zdravstveno Varstvo, Zgodovina v Soli, Zgodovina za Vse, Zgodovinski Casopis, Zgodovinski Zapisi

</details>

## License

The scripts are released under the [MIT License](LICENSE). The license does not
cover the periodicals, which are subject to the terms of dlib.si and of their
publishers.
