# Schimbă funcția butoanelor de pe telecomanda LG: orice buton face treaba altuia, reversibil

![Un deget apasă o telecomandă lângă titlul Remap LG TV](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · **Română**

Remap LG Remote pune un buton de pe telecomanda LG Magic Remote să facă treaba altui buton. Alexa, Netflix sau orice alt buton pe care nu îl folosești primește o funcție de care ai nevoie, de exemplu OK, când butonul OK s-a stricat. Merge pe un televizor LG webOS **cu root**, de pe un PC cu Windows, iar **Undo.bat** redă fiecărui buton funcția lui veche.

**Folosit pe:** LG 50QNED80 (webOS 25, versiunea 10.3.2), cu telecomanda Magic Remote MR24

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Leave a tip" height="46"></a>
</p>

**De ce asta**

- **Orice buton poate deveni OK**: util când butonul OK s-a tocit
- **Fără coduri de căutat**: apeși ambele butoane pe telecomandă
- **O singură anulare pentru tot**: **Undo.bat** redă fiecărui buton funcția veche

> [!NOTE]
> **Versiune timpurie (0.1), testată pe un singur televizor.** Rulează întâi cu `-Simulate`.

## Când te ajută

- **Un buton s-a uzat.** OK merge doar dacă apeși foarte tare sau deloc. Îi muți funcția pe un buton nefolosit și păstrezi telecomanda.
- **Apeși mereu un buton din greșeală.** Pui butonul Alexa sau Netflix să facă ceva inofensiv.
- **Un buton e prost așezat.** Dai aceeași funcție și unui al doilea buton, mai aproape de deget.

Alegi ambele butoane apăsându-le pe telecomandă, deci nu trebuie să știi niciun cod.

E de vină butonul sau televizorul? Probabil butonul, dacă săgețile, Home și volumul răspund normal, bateriile noi nu schimbă nimic, iar OK merge când apeși foarte tare. Merită întâi să cureți în jurul lui (vezi [FAQ](#faq)).

## Ce s-a testat

| Configurație | Stare |
|---|---|
| LG 50QNED80, webOS 10.3.2, telecomandă MR24, cu CleanYourTV instalat | Butonul Alexa trimite OK. Simularea, instalarea, starea și anularea. |
| Pornirea după ce televizorul a fost scos din priză | Încă netestată |
| OK cu cursorul pe ecran | Neconfirmat. Televizorul folosește acolo alt cod, vezi [FAQ](#faq). |
| Alte perechi, de exemplu Rakuten TV care face treaba lui Home | Testate doar pe un televizor simulat |
| Televizor simulat | Alegerea prin apăsarea ambelor butoane, două butoane deodată, simularea, starea, anularea și păstrarea regulilor făcute de alte unelte |
| Alte televizoare, telecomenzi LG și versiuni webOS | Netestate. Unealta se oprește dacă nu găsește ce îi trebuie. |
| Televizoare LG fără root | Nu funcționează |

## Ce face

| Pas | Ce se schimbă |
|---|---|
| Ascultă | Apeși butonul pe care vrei să îl schimbi |
| Întreabă | Apeși Enter pentru OK sau **P** și apoi butonul a cărui funcție o vrei |
| Schimbă funcția | De atunci înainte, televizorul primește codul celui de-al doilea buton |
| O păstrează | Un script mic de pe televizor o pune la loc la fiecare pornire, după aproximativ un minut |

Butonul schimbat își pierde funcția veche. Celelalte butoane și regulile făcute de alte unelte rămân neatinse. Poți schimba mai multe butoane: rulezi unealta câte o dată pentru fiecare.

Sunt două limite: OK nu poate fi schimbat, pentru că nu ai mai putea selecta nimic, iar unealta trebuie să poată auzi butonul. Nu schimba nici Power și Back, ca să poți oricând să oprești televizorul și să te întorci.

## Cerințe și dependențe

| Ce | Obligatoriu? | De unde îl iei |
|---|---|---|
| Televizor LG webOS **cu root** | Da | Caută-ți modelul pe [CanI.RootMy.TV](https://cani.rootmy.tv/), apoi urmează [ghidul webosbrew](https://www.webosbrew.org/rooting/). Rootarea are riscurile ei. |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) cu SSH Server pornit | Da | Pe televizor: Homebrew Channel → Settings → **SSH Server**, apoi repornești televizorul |
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | Da | Unealta folosește componenta prin care CleanYourTV interceptează butoanele. Componenta nu e inclusă aici. |
| Windows 10 sau 11, cu PowerShell 5.1 și OpenSSH Client | Da | Incluse în Windows. Dacă lipsește `ssh`: Setări → Sistem → Caracteristici opționale. |
| Televizorul și PC-ul în aceeași rețea | Da | |
| Conexiune la internet | Doar la descărcare | |

## Pornire rapidă

![Patru pași: deschizi Start.bat, apeși butonul, îi alegi noua funcție, anulezi](images/steps.png)

1. Pornește televizorul și caută-i adresa IP în setările de rețea.
2. Extrage tot ZIP-ul. Nu rula nimic direct din arhivă.
3. Deschide **Start.bat** și scrie adresa IP.
4. Când îți cere, apasă de două-trei ori butonul pe care vrei să îl schimbi.
5. Apasă Enter ca să facă treaba lui OK. Pentru orice altceva, scrie `P`, apasă Enter, apoi apasă butonul a cărui funcție o vrei.
6. Încearcă-l pe televizor.

## Anulare

Deschide **Undo.bat** și scrie adresa IP. Toate butoanele schimbate merg imediat ca înainte. Dacă nu ai PC-ul la îndemână, rulează asta pe televizor, ca root:

```sh
sh /var/lib/webosbrew/init.d/70-remap-lg-remote undo
```

Componenta de interceptare rămâne încărcată până la repornirea televizorului, dar fără regulile acestei unelte.

## Linie de comandă

```powershell
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Learn
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773 -Simulate
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773,1086=ok
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Undo
```

- `-Learn`: arată codurile butoanelor apăsate în următoarele 15 secunde
- `-Map`: `button=code`, separate prin virgulă. În exemplu, Rakuten TV face treaba lui Home, iar Alexa pe a lui OK. O nouă rulare se adaugă la cea dinainte.
- `-Simulate`: arată ce ar seta `-Map`
- `-Key`: calea cheii SSH, dacă nu e în locul implicit

Codurile văzute pe telecomanda MR24. Ale tale pot fi altele, așa că verifică-le cu `-Learn`:

| Buton | Cod |
|---|---|
| Alexa | 1086 |
| Rakuten TV | 1044 |
| Home | 773 |
| Săgeată dreapta | 106 |
| OK, când navighezi cu săgețile | 28 |
| OK, cu cursorul pe ecran | 272 |

## Folosire cu Claude Code, Codex sau alt AI din terminal

[`AGENTS.md`](AGENTS.md) îi explică agentului cum să lucreze în siguranță pe televizor. Codex îl citește automat, iar Claude Code îl încarcă prin `CLAUDE.md`. În orice altă unealtă, cere-i să citească întâi `AGENTS.md`.

> Citește AGENTS.md. Televizorul meu LG cu root e la 192.168.1.50. Ajută-mă să pun un buton de pe telecomandă să facă treaba altuia și întreabă-mă înainte să schimbi ceva.

## Față de alte programe

| Unealtă | Mărime | Cum alegi butonul |
|---|---|---|
| **Remap LG Remote** | **0,5 MB, plus CleanYourTV** | **Îl apeși pe telecomandă** |
| [LG Input Hook 1.5.1](https://github.com/Simon34545/lginputhook) | 2,9 MB | Îi cauți codul într-un jurnal |

Verificat pe 30 decembrie 2026. LG Input Hook merge fără CleanYourTV și poate și să dezactiveze un buton sau să ruleze o comandă.

## Alternative

| Unealtă | E mai bună dacă vrei |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | Un buton care deschide o aplicație sau o intrare, ales dintr-un meniu de pe televizor. Meniul nu are acțiunea OK. |
| [LG Input Hook](https://github.com/Simon34545/lginputhook) | O aplicație pe televizor care dezactivează un buton, îl înlocuiește sau rulează o comandă, fără CleanYourTV |

Televizorul e și lent? [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv) eliberează memoria, tot pe televizoare LG cu root.

## FAQ

**Pot schimba butonul Netflix, Alexa sau Prime Video?** Da, dacă unealta aude butonul când îl apeși. Până acum, pe un televizor real a fost schimbat doar butonul Alexa.

**Butonul OK de pe telecomanda LG nu mai merge. Îl curăț întâi?** Da. Scoate bateriile și curăță în jurul rotiței cu un bețișor umezit cu alcool izopropilic. Dacă nu ajută, mută funcția pe alt buton.

**Merge fără root?** Nu. LG nu lasă aplicațiile obișnuite să schimbe ce trimite un buton.

**Poate strica televizorul?** Nu modifică firmware-ul sau partițiile de sistem. Încarcă o componentă în serviciul LG care citește telecomanda, cât timp televizorul e pornit. Dacă serviciul se închide de două ori la scurt timp după aceea, scriptul renunță, iar telecomanda rămâne cum a făcut-o LG. Componenta dispare la anulare sau la o repornire fără script.

**Noul meu buton OK nu dă clic unde e cursorul.** Televizorul folosește codul 28 cu săgețile și 272 cu cursorul, iar un buton poate trimite doar unul dintre ele. Apasă întâi o săgeată, apoi butonul.

**După ce pornesc televizorul, butonul are încă funcția veche.** Scriptul pornește la aproximativ un minut după televizor. Ieșirea din standby nu e o repornire.

**Apare "Button already has another rule"?** CleanYourTV sau altă unealtă folosește butonul acela. Scoate regula de acolo, apoi încearcă din nou.

## Contribuie

Deschide un [issue](../../issues) cu modelul televizorului, versiunea webOS, modelul telecomenzii (de exemplu MR24) și codurile găsite. Nu posta parole sau chei SSH.

Ai o întrebare sau o idee? Scrie în [Discussions](../../discussions).

## Licență

[PolyForm Noncommercial 1.0.0](LICENSE). Gratuit pentru folosire necomercială. Pentru folosire comercială, anunță întâi printr-un [issue](../../issues). Proiect independent, fără legătură cu LG, Amazon, Rakuten sau proiectul webosbrew. Îl folosești pe propria răspundere.

Componenta de interceptare, [inputhookpp](https://github.com/sundermann/inputhookpp) (GPL-3.0), vine cu CleanYourTV. Aici nu e nici inclusă, nici modificată.

Bannerul folosește două poze de pe Pixabay ([poza principală](https://pixabay.com/photos/remote-control-isolated-cut-out-hand-2116231/), [mâna cu degetul mare ridicat](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)), care rămân sub [licența Pixabay](https://pixabay.com/service/license-summary/).
