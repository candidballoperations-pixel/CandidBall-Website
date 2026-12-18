# CandidBall website

Open index.html directly in Chrome for a static preview.

- Set the square group photo and About text in content.js. Add the full HTTPS store link to the matching image in app.stores in content.js. A blank link displays the badge without making it clickable.
- Paste full https://www.tiktok.com/@username/video/123 URLs into videos in content.js. Save each cover as assets/123.jpg using the video ID in place of 123. The player loads only when clicked. Set the follow link in contacts.js.
- Edit contacts.js to change the footer bubbles on every page. Use email addresses, mailto: links or full https:// URLs. Empty values leave the labels inactive.
- Keep privacy-policy.html and terms.html in sync with the app’s legal text.

## Screenshots

Put PNG, JPG, JPEG, WebP, AVIF or GIF files in assets/screenshots/. Use names such as 1.png, 2.png and 10.png to set the order.

Run `python3 screenshots.py --preview` from this folder and open http://localhost:8000 in Chrome. Refresh after adding, removing or renaming screenshots. Press Control+C to stop.

For direct file preview or static hosting, run `python3 screenshots.py` after changing screenshots. Update the version after assets/screenshots.js?v= in index.html when publishing a new list. Include the generated assets/screenshots.js and the images when deploying. The published static site needs no Python server.
