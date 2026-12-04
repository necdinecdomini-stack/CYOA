S.I.D. CASE PLAYER

To play: open index.html in a browser (double-click it). Progress saves automatically
in that browser; "Start the case again" at the bottom wipes it.

Files:
  index.html         the player (story, notebook tab, case board tab, locker box)
  ink.js             the Ink engine
  story.js           the compiled story
  violin.ink         the story source, for editing in Inky
  images/            put the pictures here, named as in IMAGE_PROMPTS.md
  images.html        picture checklist: style, every picture's prompt, copy buttons, done/to do
  images.js          the picture descriptions used by both pages
  IMAGE_PROMPTS.md   one prompt per picture

After editing violin.ink in Inky:
  File > Export story.js only... and save it over story.js in this folder.
  Keep the tags the player reads:
    # image: name     # note: text     # question: n     # input: locker_guess
  Inky's own preview can't show the notebook, case board or text box. Test those here.

PUTTING IT ON GITHUB PAGES
  1. Make a public repository, e.g. ink-games.
  2. Upload the contents of this folder into a subfolder, e.g. stolen-violin/
     (Add file > Upload files, drag the files and the images folder in).
  3. Settings > Pages > Source: Deploy from a branch > main, / (root) > Save.
  4. After a minute the case is at:
     https://YOUR-NAME.github.io/ink-games/stolen-violin/
  Each new case gets its own subfolder in the same repository.
  To add pictures later, upload them into stolen-violin/images/ and the page picks them up.
