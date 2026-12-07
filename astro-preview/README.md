# LTE mit Astro und Tailwind

Mit Node.js 22 oder neuer im Projektordner `npm install` und `npm run dev` ausführen. Für einen statischen Build `npm run build` ausführen. Cloudflare Pages kann anschließend den Inhalt von `dist/` ausliefern.

Die Mitgliederliste steht in `src/data/members.json`. Die Reihenfolge der Gruppen und Mitglieder entspricht ihrer Anzeige auf der Website. WuchiTV steht in der Clanleitung zuerst.

Tailwind wird ohne Preflight geladen. Der erste Einsatz ist in den Mitgliederkarten. Das bestehende CSS und JavaScript für Portal, Trailer und Galerie wurden übernommen.
