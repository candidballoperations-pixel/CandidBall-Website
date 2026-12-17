# CandidBall website

Open index.html directly in Chrome for a static preview.

- Set the banner path (for example, "assets/banner.jpg") and description in content.js. Leave room at the bottom right of the banner for the Nemibulla credit.
- Edit contacts.js to change the footer bubbles on every page. Use email addresses, mailto: links or full https:// URLs. Empty values leave the labels inactive.
- Keep privacy-policy.html and terms.html in sync with privacyandterm.swift.

## Screenshots

Put PNG, JPG, JPEG, WebP, AVIF or GIF files in assets/screenshots/. Use names such as 1.png, 2.png and 10.png to set the order. An empty folder shows five placeholders.

Run `python3 screenshots.py --preview` from this folder and open http://localhost:8000 in Chrome. Refresh after adding, removing or renaming screenshots. Press Control+C to stop.

For direct file preview or static hosting, run `python3 screenshots.py` after changing screenshots. Include the generated assets/screenshots.js and the images when deploying. The published static site needs no Python server.
