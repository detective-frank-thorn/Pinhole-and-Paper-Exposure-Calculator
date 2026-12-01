# Paper Exposure Lab: Bludit / Bludit PRO plugin

The app runs as a standalone HTML file on your server. It appears inside a normal Bludit page through an iframe, and a small plugin makes that iframe grow to fit the app, so there's no inner scrollbar. This keeps your theme's CSS and the app's CSS apart, and TinyMCE never has to hold any JavaScript. The setup is the same as Knife Bevel Calc.

Bludit PRO doesn't change any of this. If you have Backup Manager, **take a backup first.**

```
plugin/
├── tools/paper-exposure-lab/paper-exposure-lab.html   ← the app (copy of standalone/index.html)
├── bl-plugins/paper-exposure-lab-embed/               ← auto-height plugin
│   ├── languages/en.json
│   ├── metadata.json
│   └── plugin.php
├── embed-snippet.html                                 ← paste into the page
└── README.md
```

## Step 1: Upload the files

Copy `tools/` and `bl-plugins/` into your **Bludit root**, the folder that contains `index.php`, `bl-content/`, `bl-kernel/` and `bl-plugins/`. They merge with what's already there. If `tools/` already exists from Knife Bevel Calc, the new folder simply sits beside it.

Then make sure Apache can read them:

```bash
cd /var/www/<your-bludit-root>
sudo chown -R www-data:www-data tools/paper-exposure-lab bl-plugins/paper-exposure-lab-embed
sudo find tools/paper-exposure-lab bl-plugins/paper-exposure-lab-embed -type d -exec chmod 755 {} \;
sudo find tools/paper-exposure-lab bl-plugins/paper-exposure-lab-embed -type f -exec chmod 644 {} \;
```

**Check:** open `https://nickmakesthings.com/tools/paper-exposure-lab/paper-exposure-lab.html`. You should see the full app.

> Always link to the `.html` file itself. Bludit's `.htaccess` sends folder URLs to its own router, which returns a 404.

## Step 2: Activate the plugin

In the admin panel, go to **Plugins**, find **Paper Exposure Lab Embed** and click **Activate**. It has no settings, and it only touches iframes with `class="pel-embed"`.

## Step 3: Create the page

1. In the admin panel, choose **New content** and enter a title, such as *Pinhole & Paper Exposure Calculator*.
2. Switch to HTML. In TinyMCE, click **Source code** (`<>`). In the Markdown editor, paste directly.
3. Paste the contents of `embed-snippet.html`:

   ```html
   <iframe class="pel-embed" src="/tools/paper-exposure-lab/paper-exposure-lab.html?embed=1" title="Paper Exposure Lab" loading="lazy" allow="screen-wake-lock; autoplay" style="width:100%;height:2200px;border:0;"></iframe>
   ```

4. Under **Options**, set **Friendly URL** to `paper-exposure-calculator`. Set **Type** to *Static* for the menu, or *Published* for the blog feed.
5. **Save**, then view the page.

`?embed=1` tells the app it's inside your site. It hides its own name (your Bludit page title replaces it) and drops the phone's bottom time bar. It also opens source links in a new tab and reports its height to the plugin. When you switch between Expose and Develop, it asks the page to scroll back to the top of the app.

## Troubleshooting

| Symptom | Fix |
|---|---|
| The iframe shows your 404 page | The `src` must end in `paper-exposure-lab.html`. Check the path from Step 1. |
| The iframe disappears after saving | TinyMCE stripped it. Re-check **Source code**, or switch to the Markdown editor and paste again. |
| An inner scrollbar appears | The plugin isn't active, or TinyMCE dropped `class="pel-embed"`. Without the plugin the iframe falls back to a fixed 2200 px height. |
| The screen dims during a develop timer | Wake lock needs HTTPS and the `allow="screen-wake-lock"` attribute. Check that TinyMCE kept the attribute. |
| No beeps | Browsers only allow sound after a tap. The first Start tap unlocks audio. |
| X-Frame-Options or CSP errors | If Apache sends `X-Frame-Options DENY`, change it to `SAMEORIGIN`. |
| Bludit is in a subfolder | Prefix the path, e.g. `/blog/tools/paper-exposure-lab/paper-exposure-lab.html?embed=1`. |

## Updating

Replace `tools/paper-exposure-lab/paper-exposure-lab.html` with the new file. The Bludit page itself doesn't need to change. Hard-refresh your browser (Ctrl+Shift+R) if it still shows the old version.

For a full-screen version without the iframe, link straight to `/tools/paper-exposure-lab/paper-exposure-lab.html` (no `?embed=1`).
