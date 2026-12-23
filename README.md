# Choice Concrete Ltd. — Surrey, BC

Multi-page static website for **Choice Concrete Ltd.**, a concrete contractor at
8572 148b St, Surrey, BC V3S 7E6 · **604-518-1774** · 5.0 stars on Google.

Business information (address, phone, hours, rating, review) comes from the
company's Google Business profile: https://maps.app.goo.gl/tphnk6mQuh4NbWh3A

## Pages

- `index.html` — home (hero, services overview, why-us, work, review, CTA)
- `services.html` — driveways, patios & walkways, foundations & footings, retaining walls, decorative concrete, removal & repairs
- `about.html` — company, process, service area
- `gallery.html` — photo gallery with lightbox
- `reviews.html` — Google rating and review
- `contact.html` — contact, hours, directions, quote checklist

## Build

`npm run build` (or `bash build.sh`) copies the site into `dist/` and downloads
the job photos into `dist/assets/`. Deployed on Vercel as a static project.

Photos are sourced via image search and downloaded at deploy time; replace the
URLs in `build.sh` with the company's own project photos when available.
