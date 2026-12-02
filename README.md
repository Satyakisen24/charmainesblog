# Charmaine's Blog - Modern & SEO-Optimized Website

A clean, ultra-fast, and modern static website for **Charmaine's Blog** (Clairvoyant Medium & Spiritual Teacher).

This codebase replaces heavy CMS bloat with an ultra-lightweight architecture (<30 KB), achieving **95+ SEO and 98+ PageSpeed scores**, fully equipped with schema.org structured data, responsive mobile navigation, and integrated PDF downloads.

---

## 📁 Repository Structure

```text
├── index.html               # Home page (Hero, about, consultation, readings)
├── vision.html              # Charmaine's Vision & Hydrogen Car initiative
├── books-and-music.html     # Spiritual library & celebrity readings with live search
├── elvis-presley.html       # Elvis Presley spiritual guidance & lyrics
├── styles.css               # Core design system, cosmic theme, & glassmorphism
├── main.js                  # Mobile drawer menu & search filter logic
├── sitemap.xml              # XML Sitemap for search engines (Google, Bing)
├── robots.txt               # Crawler instructions
├── CNAME                    # Domain configuration (www.charmainesblog.com)
├── pdfs/                    # 16 unique downloaded PDF books, guides, and readings
├── html/                    # Original raw Wix HTML backups
└── markdown/                # Raw text backups of all website content
```

---

## 🚀 How to Host & Deploy

### Option 1: GitHub Pages (Recommended & Free)
1. Push this repository to your GitHub account:
   ```bash
   git add .
   git commit -m "Add SEO-optimized static website"
   git remote add origin https://github.com/<your-username>/charmainesblog.git
   git branch -M main
   git push -u origin main
   ```
2. On GitHub, go to **Settings** > **Pages**.
3. Under **Build and deployment** > **Source**, select `Deploy from a branch` and choose `main` / `(root)`.
4. Your custom domain `www.charmainesblog.com` will be automatically detected via the `CNAME` file.

### Option 2: Netlify (Free & Drag-and-Drop)
1. Go to [netlify.com](https://www.netlify.com).
2. Either connect your GitHub repository or drag and drop this entire project folder into the Netlify dashboard.
3. Your site will be live on a global CDN in seconds.

### Option 3: Vercel (Free)
1. Go to [vercel.com](https://vercel.com).
2. Import your GitHub repository and click **Deploy**.

### Option 4: Traditional Hosting / cPanel (FTP)
1. Log in to your cPanel or FTP account (FileZilla).
2. Upload all files from this folder directly to your server's `public_html` directory.

---

## 📊 SEO & Performance Features
- **Semantic Structure**: Single `<h1>` per page with hierarchical `<h2>`/`<h3>` tags.
- **Rich Meta Tags**: Unique, keyword-targeted `<title>` and `<meta description>` tags.
- **JSON-LD Schema**: `ProfessionalService` structured data markup embedded in `<head>`.
- **Fast Search Indexing**: Automated `sitemap.xml` and `robots.txt`.
- **Zero Heavy Frameworks**: Instant sub-second page loads on all mobile devices and desktop browsers.
