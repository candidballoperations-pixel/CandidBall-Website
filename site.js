const credit = '<span class="credit">Powered by Nemibulla <svg aria-hidden="true" width="16" height="20" viewBox="0 0 16 20"><path fill="#ffce38" stroke="currentColor" stroke-linejoin="round" d="M10 1 1 12h6l-1 7 9-11H9Z"/></svg></span>';
const brand = '<a class="brand" href="index.html"><img src="assets/AppIcon.png" width="36" height="36" alt="">CandidBall</a>';
document.querySelector('header').innerHTML = brand + `
<nav aria-label="Main"><a href="index.html#about">About</a><a href="index.html#screenshots">In action</a><a class="contact" href="#contact">Contact ↗</a></nav>`;
document.querySelector('footer').innerHTML = `
<div class="row">${brand}<div id="links"></div></div>
<div class="row bottom"><nav aria-label="Legal"><a href="privacy-policy.html">Privacy Policy</a><a href="terms.html">Terms &amp; Conditions</a></nav>${credit}</div>`;
// Keep .html links for direct file previews. GitHub Pages serves clean paths.
if (location.protocol !== 'file:') {
  function cleanPath(url) {
    url.pathname = url.pathname.replace(/\/index\.html$/, '/')
      .replace(/\/(terms|privacy-policy)\.html$/, '/$1');
    if (url.hash === '#about') url.hash = '';
    return url;
  }
  for (const link of document.querySelectorAll('a[href^="index.html"], footer a[href$=".html"]')) {
    link.href = cleanPath(new URL(link.href)).href;
  }
  const current = cleanPath(new URL(location.href));
  if (current.href !== location.href) history.replaceState(null, '', current.href);
}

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

const about = document.querySelector('#about');
if (about) {
  about.style.setProperty('--photo', 'url("' + app.aboutPhoto + '")');
  const description = about.querySelector('p');
  app.description.split(/\*\*(.+?)\*\*/g).forEach((text, index) => {
    if (index % 2 === 0) {
      description.append(text);
    } else {
      const emphasis = document.createElement('strong');
      emphasis.textContent = text;
      description.append(emphasis);
    }
  });
  const stores = document.querySelector('.stores');
  for (const store of app.stores) {
    if (!store.image) continue;
    const badge = new Image();
    badge.src = store.image;
    badge.alt = store.alt;
    const url = store.link.trim();
    if (/^https:\/\//i.test(url)) {
      const link = document.createElement('a');
      link.href = url;
      link.append(badge);
      stores.append(link);
    } else {
      stores.append(badge);
    }
    stores.hidden = false;
  }
  document.querySelector('.follow').href = contacts.TikTok;
  const clips = document.querySelector('.clips');
  for (const url of app.videos) {
    const match = url.match(/^https:\/\/(?:www\.)?tiktok\.com\/[@][^/]+\/video\/(\d+)(?:[/?#]|$)/);
    if (!match) continue;
    const number = clips.childElementCount + 1;
    const card = document.createElement('div');
    const play = document.createElement('button');
    play.className = 'poster';
    play.setAttribute('aria-describedby', 'player-note');
    play.textContent = 'Play TikTok ' + number;
    const portrait = new Image();
    portrait.alt = '';
    portrait.loading = 'lazy';
    portrait.onerror = () => portrait.remove();
    portrait.src = 'assets/' + match[1] + '.jpg';
    play.prepend(portrait);
    const link = document.createElement('a');
    link.href = url.split(/[?#]/)[0];
    link.textContent = 'Open video ' + number + ' on TikTok ↗';
    play.onclick = () => {
      const player = document.createElement('iframe');
      player.title = 'CandidConvos TikTok ' + number;
      player.allow = 'autoplay; fullscreen';
      player.src = 'https://www.tiktok.com/player/v1/' + match[1] + '?autoplay=1';
      play.hidden = true;
      play.after(player);
      player.focus();
    };
    card.append(play, link);
    clips.append(card);
  }
  const showcase = document.querySelector('#showcase');
  const choices = [...showcase.querySelectorAll('.choices button')];
  const panels = choices.map(button => document.getElementById(button.getAttribute('aria-controls')));
  let active = 0;
  function showPanel(index) {
    active = (index + panels.length) % panels.length;
    panels.forEach((panel, i) => {
      panel.hidden = i !== active;
      choices[i].setAttribute('aria-pressed', String(i === active));
    });
    // Stop playback when leaving the videos and restore the original covers.
    if (document.querySelector('#watch').hidden) {
      clips.querySelectorAll('iframe').forEach(player => {
        player.previousElementSibling.hidden = false;
        player.remove();
      });
    }
  }
  function selectPanel(index) {
    showPanel(index);
    history.replaceState(null, '', '#' + panels[active].id);
  }
  choices.forEach((button, i) => button.onclick = () => selectPanel(i));
  showcase.querySelectorAll('[data-step]').forEach(button => {
    button.onclick = () => selectPanel(active + Number(button.dataset.step));
  });
  function followHash() {
    const index = panels.findIndex(panel => '#' + panel.id === location.hash);
    if (index < 0) return;
    showPanel(index);
    showcase.scrollIntoView();
  }
  document.querySelectorAll('header a[href$="#screenshots"]').forEach(link => {
    link.addEventListener('click', event => {
      if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
      event.preventDefault();
      selectPanel(panels.findIndex(panel => '#' + panel.id === link.hash));
      showcase.scrollIntoView();
      choices[active].focus({preventScroll:true});
    });
  });
  window.addEventListener('hashchange', followHash);
  followHash();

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
}
