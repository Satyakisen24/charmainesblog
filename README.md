# Charmaine's Blog Content & Media Backup

This repository contains a full, offline backup of the website **www.charmainesblog.com** (currently hosted on Wix). 

## Backup Directory Structure

- `html/` - Raw HTML pages fetched directly from the live Wix website.
  - `index.html` - Home page content
  - `plans.html` - Charmaine's Vision and Robbie Williams connection details
  - `services-8.html` - Books, music lyrics, and movie packages
  - `elvis-presley.html` - Elvis Presley dedication page
- `markdown/` - Human-readable, searchable Markdown copies of the website text content, organized page-by-page.
  - `home.md`
  - `plans.md`
  - `services-8.md`
  - `elvis-presley.md`
- `pdfs/` - Local backup copies of all downloadable books, channeled guides, and celebrity psychic readings.
  - `clairvoyants_manual.pdf` (Clairvoyant's Manual, channeled by God Aliza)
  - `new_age_bible_story_full.pdf` / `new_age_bible_story_standalone.pdf` (The New Age Bible, The Story)
  - `new_age_bible_book1.pdf` / `book3.pdf` / `book4.pdf` (The New Age Bible Books 1-4)
  - `lottery_winnings_karmically.pdf` (How to win lottery prize winnings karmically)
  - `spell_protection_guide.pdf` (The Complete Guide to Spell Protection)
  - `new_age_bible_clairvoyant_manual_wolf.pdf` (The New Age Bible Clairvoyant Manual Wolf)
  - `songs.pdf` (Channeled songs and music)
  - `newspaper_car.pdf` (Little bit of Petrol and a whole lot of Steam - Channeled by Elvis)
  - `readings_david_robbie.pdf` (Readings for David / Robbie Williams)
  - `readings_ricky_martin.pdf`
  - `readings_donald_trump.pdf`
  - `readings_candy_man.pdf`
  - `readings_pauline_hanson.pdf`

---

## Restoring or Hosting on GitHub Pages

If you ever wish to migrate this website away from Wix and host it directly as a free static website on GitHub Pages:
1. Reconstruct a clean modern HTML design using the backed-up text from the `markdown/` folder.
2. Place the code files (`index.html`, `styles.css`, `main.js`) in the root directory of this repository.
3. Keep the `pdfs/` directory in the repository to serve the downloads directly.
4. Point your domain `www.charmainesblog.com` to GitHub Pages by configuring a custom domain in your GitHub repository settings and setting up the corresponding CNAME/A records with your domain registrar.
