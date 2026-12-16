---
name: attaching-pr-screenshots
description: Use when local screenshots or images need to go into a GitHub pull request or issue description, since gh and the GitHub API cannot upload attachments, and the alternatives are dragging them in by hand, committing images, or third-party image hosts.
---

# Attaching PR screenshots

GitHub stores description images as `user-attachments` uploads, made only through a signed-in browser session. Drive the user's own Chrome (Claude in Chrome) to upload them through GitHub's editor: the result is what a drag-and-drop gives, the session never leaves the browser, and nothing is committed.

Don't upload with a script carrying the user's GitHub session cookie, commit images to the repo, or use a third-party host (their URLs are public even for private repos).

## Prerequisites

- The PR exists, and its description has a section listing the shots, one numbered item per image, for example `1. **Before a run:** …`.
- The images are local files named with that number first, `1-before-a-run.jpg`, `2-mid-run.jpg`, … GitHub uses the file name without its extension as the image's `alt`, which is how each image finds its item.
- Claude in Chrome is connected and signed in to GitHub. Load `navigate`, `find`, `file_upload`, `javascript_tool`, `computer` and `browser_batch` in one ToolSearch call.

## Steps

1. **Open the editor.** Navigate to the PR, click the description's `Show options` (the `…` menu), then `Edit comment`.
2. **Find the textarea and its file input.** The visible textarea whose value holds the shots section has an id such as `issue-1234567890-body`; its file input is `fc-` plus that id. Get the input's ref with `find` ("hidden file input … fc-issue-…-body").
3. **Put the cursor at the end**, so uploads land after the text:
   ```js
   const t = document.getElementById('issue-1234567890-body');
   t.focus(); t.setSelectionRange(t.value.length, t.value.length);
   ```
4. **Upload one file first** with `file_upload` (absolute Windows paths), to prove the path is accepted, then the rest in one call. Keep each call under 10 MB.
5. **Wait until no `Uploading` placeholder remains**, and list the `alt` of each `<img>` in the textarea to confirm every file arrived.
6. **Move each image under its item.** A blank line and a three-space indent keep it inside the list item:
   ```js
   let v = t.value; const imgs = {};
   v = v.replace(/\n*<img [^>]*alt="(\d+)-[^"]*"[^>]*>/g, (m, n) => { imgs[n] = m.trim(); return ''; });
   const i = v.indexOf('## Screenshots');
   const tail = v.slice(i).replace(/^(\d+)\. (\*\*.*)$/gm, (line, n) => imgs[n] ? `${line}\n\n   ${imgs[n]}\n` : line);
   t.value = (v.slice(0, i) + tail).replace(/\n{3,}/g, '\n\n').replace(/\s+$/, '\n');
   t.dispatchEvent(new Event('input', { bubbles: true }));
   ```
   Return a summary from the script (counts, alts), never the text itself: the browser tool withholds output that holds the attachment URLs.
7. **Save** with the form's `Update comment` button (scroll to it first).
8. **Verify from the command line**, with the URLs masked:
   ```bash
   gh pr view <n> --json body -q .body | sed -E 's#https://github.com/user-attachments/assets/[0-9a-f-]+#URL#g' | sed -n '/## Screenshots/,$p'
   ```
   Each item should be followed by its `<img … alt="<n>-…">`. Close the tab you opened.

## Common mistakes

| Mistake | Fix |
|---|---|
| Clicking the file input or the `Add files` button | It opens a native picker the agent can't use; pass the input's ref to `file_upload` |
| Uploading into the new-comment box | That box posts a comment; use the description's own editor |
| Saving before the uploads finish | An `Uploading …` placeholder gets saved; wait and check step 5 |
| Image at column 0 under a numbered item | It renders outside the list; indent it three spaces after a blank line |
| Rewriting the description with `gh pr edit` afterward from an old copy | It drops the images; edit from the live body |
