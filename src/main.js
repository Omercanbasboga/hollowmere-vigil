import { Story } from 'inkjs';

const out = document.getElementById('story');

const res = await fetch('./story.json');
const story = new Story(await res.text());

while (story.canContinue) {
  const p = document.createElement('p');
  p.textContent = story.Continue().trim();
  out.append(p);
}
