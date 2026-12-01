# Handoff: English site for Silver Lining Clinic

Branch: `english-site-rebuild`. Kept in `.claude/` so GitHub Pages never publishes it.

## Ground rules (from the owner)
- Keep `CNAME` intact (`en.silverlining.clinic`).
- Get approval before pushing, merging, deploying, or changing any domain/DNS settings.
- No prices or promotions in public copy (price/promotion popups come later, after content approval).
- Use only confirmed channel and video URLs. No ranking promises, no guaranteed results or blanket session counts.
- Say "dermatology clinic", never call the doctors dermatologists.
- GLP-1 medicines by ingredient name only (tirzepatide, semaglutide).
- Photos from the Korean site (silverlining.clinic) may be used.

## Decided
- Final URL: `https://en.silverlining.clinic/`. `silverlining.clinic/eng` will redirect there.
- WhatsApp: +82-10-8617-8111 (`821086178111` in the JS).
- Email: silverliningclinic.staff@gmail.com. Phone: +82-32-858-8111. KakaoTalk: pf.kakao.com/_WVcxdn.

## What exists
- `index.html`: the single long page, with inline CSS and JS.
  - Sections: `#top`, `#treatments`, `#doctors`, `#face-neck-lifting`, `#skin-quality`, `#body-contouring`, `#weight-wellness`, `#your-visit`, `#short-stays`, `#location` (`#directions`, `#hours`), `#book`, `#videos`, `#faq`.
  - Each treatment card has its own id. The FAQ items have ids starting `faq-`.
  - Includes MedicalClinic and FAQPage JSON-LD, Open Graph tags, canonical and hreflang.
  - Booking form builds a `mailto:` link in the browser (no server). The email address is the only required field.
  - Review mode: 22 `data-review` items are outlined on localhost or with `?review=1`. Use `?review=0` to hide them.
- `assets/`: compressed photos (about 300 KB) and `og-image.jpg`.
- `robots.txt`, `sitemap.xml`.
- `.claude/serve.ps1` and `.claude/launch.json`: local preview at http://localhost:8080. Neither Python nor Node is needed.
  - The `-Lan` option lets phones on the same Wi-Fi connect. It needs `netsh http add urlacl url=http://+:8080/` plus a firewall rule, both as admin, once per PC.

## Tested
- Every anchor lands with its heading below the sticky header (desktop and mobile).
- Mobile menu: focus trap, Escape returns focus, closes when a link is picked.
- Skip link works.
- Form validation works, including concern preselection.
- WhatsApp message is prefilled.
- All external links returned 200.
- YouTube titles verified via oEmbed.
- Still to do: test on a real phone (WhatsApp, KakaoTalk, mailto).

## Go-live steps (each needs owner approval)
1. Merge `english-site-rebuild` into `main` and push.
2. DNS: change the `en` CNAME from `silverlining.clinic` to `silverliningclinic.github.io` (nameserver kns.kornet.net).
3. In GitHub, go to Settings → Pages: confirm the custom domain, wait for the certificate, then turn on Enforce HTTPS.
4. Set up a 301 redirect from `silverlining.clinic/eng` to the English site. Add a reciprocal hreflang tag and a link on the Korean site.
5. Submit the sitemap in Google Search Console.

## Open questions for the owner
1. Dr. Rick's line reads "Board-certified specialist (Family Medicine)". Keep it?
2. Does Dr. Shin consult in English?
3. Exact names to confirm:
   - LISW (and the area it treats)
   - Re2O (the brochure shows "Re20")
   - CellREDM
   - Reju-N
   - TripleBody
   - Ti-Wave
4. Is Gold PTT offered year-round? It only appears in the promotion flyer.
5. Wording for exosomes, and for stem cell/PRP (skin, IV, scalp). These are regulated in Korea.
6. Which body areas is Juvelook Glam used for?
7. Can short-stay visitors without Korean insurance get vaccinations?
8. Do patients get a written quote before treatment?
9. What ID should visitors bring, and which payment methods are accepted (including foreign cards)?
10. What follow-up is offered after a visitor leaves Korea?
11. Does airport bus 6777 stop at Songdo Hillstate 5-danji? What is a typical taxi time from the airport?
12. Can phone staff help in English?
13. Address: the brochure says 205호, the Korean site says 201~205호. The page uses 201–205.
14. Is there a lunch break?
15. Official logo as SVG (the header mark is an approximation).
16. Postal code and map coordinates for the structured data.
17. Compliance review of the copy under Korean medical-advertising rules.

## Later ideas
- Dedicated pages: lifting (Oligio XM/Shurink/XERF), skin boosters, Silline FLEX, pigmentation/melasma, crew and layover guide.
- Reddit: transparent participation as the clinic, linking to anchors only when relevant.
