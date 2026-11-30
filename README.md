# MaRò Pizzeria

Benvenuti su MaRò Pizzeria. Sito ufficiale del locale in via Romagna 6/8, Palermo. Dominio: maropizzeria.it

## 🛠️ Tech Stack

- **Framework**: [Astro](https://astro.build/)
- **Styling**: [Tailwind CSS 4](https://tailwindcss.com/)
- **Icons**: [Lucide Astro](https://lucide.dev/)
- **Typography**: [Fontsource](https://fontsource.org/) (Playfair Display, Inter)
- **Hosting**: Vercel

## 🚀 Struttura del Progetto

- `src/data/site.ts`: dati del locale (indirizzo, orari, contatti, link menu, flag gallery). **Unico punto da aggiornare**: i campi vuoti nascondono automaticamente pulsanti e sezioni.
- `src/layouts/`: layout principale.
- `src/components/`: sezioni della home (Navbar, Hero, About, Specials, Gallery, Contact, Footer). La Gallery si attiva con `hasGallery: true`.
- `src/pages/`: pagine del sito.
- `public/frames/hero/` + `public/video/`: animazione dell'hero (scroll-scrub su desktop, video su mobile). Per sostituirla con un nuovo video: `scripts/extract-hero-frames.sh nuovo-video.mp4`, poi aggiornare `FRAME_COUNT` in `src/components/Hero.astro` col numero stampato. Tenere l'originale del video fuori dal repo: lo script sovrascrive `maro_video_bg.mp4` con una versione compressa.
- `public/images/`: logo (logo.png, logo.webp, logo-sm.webp) e foto (about.jpg, gallery/1..6.jpg).

## 🧞 Comandi principali

| Comando | Azione |
| :--- | :--- |
| `npm install` | Installa le dipendenze |
| `npm run dev` | Avvia il server di sviluppo su `localhost:4321` |
| `npm run build` | Compila il sito in `./dist/` |
| `npm run preview` | Anteprima della build |

## 👨‍💻 Developed by

Sito realizzato da [GO!Food Italia](https://gofood.it).
