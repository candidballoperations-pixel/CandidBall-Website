const credit = '<span class="credit">Powered by Nemibulla <svg aria-hidden="true" width="16" height="20" viewBox="0 0 16 20"><path fill="#ffce38" stroke="currentColor" stroke-linejoin="round" d="M10 1 1 12h6l-1 7 9-11H9Z"/></svg></span>';
const brand = '<a class="brand" href="index.html"><svg width="36" height="36" viewBox="0 0 40 40" aria-hidden="true"><circle cx="20" cy="20" r="19" fill="#5565ef"/><path fill="white" d="M21 4 Q21 19 36 19 Q21 21 19 36 Q19 21 4 21 Q19 19 21 4"/></svg>CandidBall</a>';
document.querySelector('header').innerHTML = brand + `
<nav aria-label="Main"><a href="index.html#about">About</a><a href="index.html#screenshots">Screenshots</a><a class="contact" href="#contact">Contact ↗</a></nav>`;
document.querySelector('footer').innerHTML = `
<div class="row">${brand}<div id="links"></div></div>
<div class="row bottom"><nav aria-label="Legal"><a href="privacy-policy.html">Privacy Policy</a><a href="terms.html">Terms &amp; Conditions</a></nav>${credit}</div>`;
for (const [label, value] of Object.entries(contacts)) {
  const href = value.trim();
  const target = /^(https?:\/\/|mailto:)/i.test(href) ? href :
    /^[^@\s:]+@[^@\s]+$/.test(href) ? 'mailto:' + href : '';
  const link = document.createElement(target ? 'a' : 'span');
  link.textContent = label;
  if (target) link.href = target;
  else link.title = 'Contact details coming soon';
  document.querySelector('#links').append(link);
}

const banner = document.querySelector('.banner');
if (banner) {
  if (app.banner) {
    const image = new Image();
    image.src = app.banner;
    image.alt = 'CandidBall';
    banner.replaceChildren(image);
  }
  banner.insertAdjacentHTML('beforeend', credit);
  document.querySelector('#about p').textContent = app.description;
  const gallery = document.querySelector('.gallery');
  const shots = screenshotPaths.length ? screenshotPaths : Array(5).fill('');
  for (const [index, src] of shots.entries()) {
    const alt = 'Screenshot ' + String(index + 1).padStart(2, '0');
    const card = document.createElement('div');
    if (src) {
      const image = new Image();
      image.src = src;
      image.alt = alt;
      card.append(image);
    } else {
      card.innerHTML = '<div class="phone"><svg width="44" height="44" viewBox="0 0 40 40" fill="none" stroke="currentColor" stroke-width="2"><rect x="4" y="5" width="32" height="30" rx="6"/><circle cx="14" cy="15" r="3"/><path d="m5 29 8-6 5 4 9-10 9 9"/></svg></div>';
      card.firstChild.append(alt);
    }
    gallery.append(card);
  }
  const [prev, next] = document.querySelectorAll('button');
  const cards = Array.from(gallery.children);
  const count = cards.length;
  if (count < 2) {
    prev.parentElement.hidden = true;
    prev.hidden = next.hidden = true;
  } else {
    // Keep enough copies on either side for swipes and wide screens.
    const copies = Math.ceil(5 / count);
    const start = copies * count;
    const colors = cards.map(card => getComputedStyle(card).backgroundColor);
    cards.forEach((card, i) => card.style.backgroundColor = colors[i]);
    function duplicate() {
      return cards.map(card => {
        const copy = card.cloneNode(true);
        copy.setAttribute('aria-hidden', 'true');
        return copy;
      });
    }
    for (let i = 0; i < copies; i++) {
      gallery.prepend(...duplicate());
      gallery.append(...duplicate());
    }

    let current = 0;
    let timer;
    function step() {
      return gallery.children[1].getBoundingClientRect().left -
        gallery.children[0].getBoundingClientRect().left;
    }
    function center() {
      gallery.scrollTo({ left: (start + current) * step(), behavior: 'instant' });
    }
    function settle() {
      clearTimeout(timer);
      const index = Math.round(gallery.scrollLeft / step()) - start;
      current = ((index % count) + count) % count;
      // Jump to the identical view in the middle once scrolling stops.
      if (index !== current) center();
    }
    gallery.addEventListener('scrollend', settle);
    gallery.addEventListener('scroll', () => {
      clearTimeout(timer);
      timer = setTimeout(settle, 180);
    });
    function move(direction) {
      settle();
      const index = Math.round(gallery.scrollLeft / step());
      gallery.scrollTo({ left: (index + direction) * step() });
    }
    prev.onclick = () => move(-1);
    next.onclick = () => move(1);
    new ResizeObserver(center).observe(gallery);
    center();
  }
}
