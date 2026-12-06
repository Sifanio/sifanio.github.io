function link(label, url) {
  const anchor = document.createElement('a');
  anchor.href = url;
  anchor.textContent = label;
  return anchor;
}

function enhanceLayout() {
  const content = document.querySelector('main#content-inner');
  if (content && !document.querySelector('.sifanio-skip')) {
    content.tabIndex = -1;
    const skip = link('跳到正文', '#content-inner');
    skip.className = 'sifanio-skip';
    document.body.prepend(skip);
  }

  const isHome = location.pathname === '/' || location.pathname === '/index.html';
  const hero = document.querySelector('#page-header.full_page #site-info');
  const posts = document.querySelector('#recent-posts');
  const showHome = Boolean(isHome && hero && posts);
  document.body.classList.toggle('sifanio-home', showHome);
  if (!showHome || hero.querySelector('.sifanio-hero-actions')) return;

  const summary = document.createElement('p');
  summary.className = 'sifanio-hero-summary';
  summary.textContent = '记录编程、数据分析，也分享原创短片。';

  const actions = document.createElement('div');
  actions.className = 'sifanio-hero-actions';
  actions.append(
    link('浏览文章', '#latest-posts'),
    link('研究生学习笔记', 'https://github.com/Sifanio/graduate-study/tree/main/notes'),
  );
  hero.append(summary, actions);

  const heading = document.createElement('h2');
  heading.className = 'sifanio-feed-heading';
  heading.id = 'latest-posts';
  heading.textContent = '博客文章';
  posts.prepend(heading);
}

enhanceLayout();
document.addEventListener('pjax:complete', enhanceLayout);