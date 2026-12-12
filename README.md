# dlib-si-scripts

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Bash](https://img.shields.io/badge/Bash-and%20wget-4eaa25?logo=gnubash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Periodicals](https://img.shields.io/badge/periodicals-156-0a7bbb)](#periodicals)
[![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-fe5196?logo=conventionalcommits&logoColor=white)](CONTRIBUTING.md#commits)

**Whole periodicals from the [Digital Library of Slovenia](https://www.dlib.si),
one command each.** There is a script for each of 156 newspapers, magazines and
journals. It downloads every issue the library lists, as PDF and plain text.

## Quick start

```sh
git clone https://github.com/aljazmc/dlib-si-scripts.git
cd dlib-si-scripts
# save your cookies.txt here, see "Manual cookies"
./Analiza.sh
```

The issues of *Analiza* are now in the folder `Analiza`, as `PDF.<n>.pdf` and
`TEXT.<n>.txt`.

## Requirements

- Bash, the usual GNU tools and `wget`
- a `cookies.txt` with your session on dlib.si

## Manual cookies

The scripts download as your browser would, so they need its cookies of dlib.si,
saved as `cookies.txt` in the folder you run them from. Without that file they
stop before they download anything.

1. Install a browser extension that exports cookies in the Netscape format, such
   as *cookies.txt* for Firefox or *Get cookies.txt LOCALLY* for Chrome.
2. Open [www.dlib.si](https://www.dlib.si), log in if you have an account, and
   look at a search and an issue, so the site sets its cookies.
3. Export the cookies **of this site only** and save them as `cookies.txt`.

> [!WARNING]
> `cookies.txt` holds your session. Never share it. Git ignores it.

<details>
<summary>Without an extension</summary>

Press `F12` on dlib.si and find the cookies under *Storage* (Firefox) or
*Application* (Chrome). Write them to `cookies.txt`, one per line, after this
first line:

```
# Netscape HTTP Cookie File
www.dlib.si	FALSE	/	TRUE	0	SomeCookieName	SomeCookieValue
```

The seven fields are separated by **tabs**, not spaces:

| Field | Value |
| --- | --- |
| Domain | as shown, such as `www.dlib.si` or `.dlib.si` |
| Include subdomains | `TRUE` if the domain starts with a dot, else `FALSE` |
| Path | usually `/` |
| HTTPS only | `TRUE` if the cookie is marked *Secure*, else `FALSE` |
| Expires | a Unix timestamp in seconds, `0` for a session cookie |
| Name, value | as shown |

</details>

## Usage

Run the script of a periodical: `./SlovenskiNarod.sh`.

- **Run it again** to fetch what is missing. It downloads only the issues you
  don't have yet, and ends with a report such as `3 pdfs are missing`.
- **Take it anywhere.** A script needs no other file of this repository. Copy it
  to another folder, with `cookies.txt` next to it, and run it there.
- **Be patient.** Files come one at a time, and the largest periodicals take days:

| Periodical | Issues, up to |
| --- | --- |
| Slovenski Narod | 23,200 |
| Slovenec | 21,200 |
| Marburger Zeitung | 15,900 |
| Dogovori članki | 9,600 |
| Jutro | 9,100 |

*Novi Akordi* is sheet music: its script downloads Sibelius scores (`.sib`)
instead of text.

## Troubleshooting

| What you see | What to do |
| --- | --- |
| `Please extract the 'cookies.txt' …` | There is no `cookies.txt` in the folder you run the script from. |
| `There were some problems with downloading files from dlib.si` | The library answered with an error. Wait a little and run the script again. |
| Many files are missing, again and again | Your session has expired. Export a new `cookies.txt`. |
| A few files are missing, again and again | The library lists them, but probably doesn't have the files. |

## Periodicals

The name of the script is the title without spaces and punctuation: *Acta
Histriae* is `ActaHistriae.sh`. To add one, see
[Adding a periodical](CONTRIBUTING.md#adding-a-periodical).

<details>
<summary>All 156 periodicals</summary>

1551, Academica Turistica, Acrocephalus, Acta Agriculturae Slovenica, Acta Biologica Slovenica, Acta Carsologica, Acta Chimica Slovenica, Acta Ecclesiastica Sloveniae, Acta Geographica Slovenica, Acta Geotechnica Slovenica, Acta Histriae, Acta Hydrotechnica, Acta Medico Biotechnica, Advances in Business Related Scientific Research Journal, Advances in Production Engineering and Management, Akademija MM, Akademski Glas, Analiza, Andragoska Spoznanja, Angeljcek, Annales Series Historia et Sociologia, Annales Series Historia Naturalis, Anthropos, Arheoloski Vestnik, Arhitektov Bilten, Arhivi, Ars et Humanitas, Ars Mathematica Contemporanea, Asian Studies, Avtonomist, Blejske Delavnice iz Fizike, Bojevnik, Casopis za Kritiko Znanosti, Casopis za Zgodovino in Narodopisje, Cas, Central European Public Administration Review, CEPS Journal, Communio, Delavec, Delavske Novice, Delo 1928, Delo in Varnost, Delovni Zvezki Zavod za Makroekonomske Analize in Razvoj, Delo Zivljenje, De Musica Disserenda, Development Report, Didakta, Dignitas, Dileme, Dogovori Clanki, Domoljub, Druzboslovne Razprave, Drzavni Zakonik za Kraljevine in Dezele v Drzavnem Zboru Zastopane, Dynamic Relationships Management Journal, Economic and Business Review, Economic Issues, Edinost in Dialog, Ekonomija Plus, Ekonomski Izzivi, Ekonomsko Ogledalo, Elektrotehniski Vestnik Clanki, Evgenika, Farmacevtski Vestnik, Farmakon, Filozofski Vestnik, Fizika v Soli, Folia Biologica et Geologica, Gasilec, Geodetski Vestnik, Geografija v Soli, Geografski Obzornik, Geografski Vestnik, Geologija, Glasbena Mladina, Glasilo Drustva Ekonomistov Maribor, Glas Podzemlja, Glas, Glej Netopir, Gospodar in Gospodinja, Gospodar, Gospodarska Gibanja, Gostilnicar, Gozdarski Vestnik, Gradbeni Vestnik, IB Revija, Igra Ustvarjalnosti, Informatica Medica Slovenica, Informatica, International Journal of Euro Mediterranean Studies, Izzivi Managementu, Izzivi Prihodnosti, Javna Uprava, Jezikoslovni Zapiski, Jutro, Kakovostna Starost, Kinesiologia Slovenica, Klik, Kmetijske in Rokodelske Novice, Kronika, LIFE NarcIS, Linguistica, Literatura, Lovec, Management, Managing Global Transitions, Marburger Zeitung, Matematika v Soli, Mednarodna Revija za Javno Upravo, Natura Sloveniae, Moj Planet, Novi Akordi, Novi Cas, Obzornik za Matematiko in Fiziko, Obzornik Zdravstvene Nege, Organizacija, Pettauer Zeitung, Planinski Vestnik, Problemi Eseji, Problemi Literatura, Problemi Razprave, Problemi, Psiholoska Obzorja Clanki, Psiholoska Obzorja, Ptujcan, Revija za Univerzalno Odlicnost, Slavisticna Revija, Slovenec, Slovenski List 1896, Slovenski List 1937, Slovenski Narod, Slovenski Tednik, Socialist, Socialno Delo Mix, Sodobnost 1933, Sodobnost 1963, Strojniski Vestnik, Studia Mythologica Slavica, Tednik, Teorija in Praksa, Tim, Uporabna Informatika, Uprava, Uradni List Ljudske Republike Slovenije, Uradni List Socialisticne Republike Slovenije, Uradni Vestnik Mestne obcine Ptuj, Uradno Glasilo Slovenskih Obcin, Varstvo Narave, Ventil, Vestnik Instituta za Marksisticne Studije, Zbornik za Umetnostno Zgodovino, Zdravniski Vestnik, Zdravstveno Varstvo, Zgodovina v Soli, Zgodovina za Vse, Zgodovinski Casopis, Zgodovinski Zapisi

</details>

## License

The scripts are under the [MIT License](LICENSE). It doesn't cover the
periodicals: the terms of dlib.si and their publishers apply to them.
