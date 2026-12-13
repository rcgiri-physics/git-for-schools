# Classroom posters

Four posters for the classroom wall. Print this page from the browser (**Ctrl+P**): each poster comes out on its own page, without the site's menus. Choose **A3** and **landscape** if your printer allows it; A4 works too. They are black and white, so any printer will do.

For a fifth poster, print the [command cheat sheet](../book/cheatsheet.md) at A3.

<section class="gfs-poster">
<h2>1. The commit cycle</h2>
<pre class="gfs-poster-art">
   edit  ──►  git status  ──►  git add  ──►  git commit -m "Add …"  ──►  git log
     ▲                                                                     │
     └──────────────────────  next idea  ◄───────────────────────────────┘
</pre>
<ul>
<li><b>One idea per commit.</b> Small commits are easy to read and easy to undo.</li>
<li><b>Run <code>git status</code> between every step.</b> It tells you what to do next.</li>
<li><b>Messages start with a verb</b> and say what and why: <i>Add festival dates to the notice</i>.</li>
</ul>
</section>

<section class="gfs-poster">
<h2>2. Three places for every change</h2>
<pre class="gfs-poster-art">
  working copy  ──git add──►  staging area  ──git commit──►  history
  (your files)                (the box)                      (snapshots)

  git diff            = working copy vs staging area
  git diff --staged   = staging area vs last commit
  git restore &lt;file&gt;  = throw away uncommitted edits
</pre>
<ul>
<li><b><code>git add</code> does not save history.</b> Only <code>git commit</code> does.</li>
<li>A commit is a <b>snapshot of the whole project</b>, with a message and a parent.</li>
</ul>
</section>

<section class="gfs-poster">
<h2>3. Merge conflict? Stay calm: 5 steps</h2>
<pre class="gfs-poster-art">
  &lt;&lt;&lt;&lt;&lt;&lt;&lt; HEAD
  Rivers flow down to the Terai      ← your side (the branch you are on)
  =======
  Rivers rush to the plains          ← their side (the branch you merge in)
  &gt;&gt;&gt;&gt;&gt;&gt;&gt; fix-spelling
</pre>
<ol>
<li><b>Read</b> <code>git status</code>: which files are <i>both modified</i>?</li>
<li><b>Open</b> the file and find the markers.</li>
<li><b>Decide</b> what the text should say: one side, the other, or both.</li>
<li><b>Delete</b> all three marker lines, then <code>git add &lt;file&gt;</code>.</li>
<li><b>Finish</b> with <code>git commit</code>. Lost? <code>git merge --abort</code> goes back.</li>
</ol>
</section>

<section class="gfs-poster">
<h2>4. Our team routine</h2>
<pre class="gfs-poster-art">
  git pull  ──►  git switch -c feature/7-gallery  ──►  commit, commit
      ▲                                                     │
      │                                                git push
  merge into main  ◄──  review + checks ✓  ◄──  pull request "Closes #7"
</pre>
<ul>
<li><b>Pull</b> at the start of every session.</li>
<li><b>Push rejected?</b> Pull first, fix any conflict, then push again.</li>
<li><b>Every change goes through a pull request</b> and someone else reviews it.</li>
<li>Comments are <b>specific, kind and actionable</b>.</li>
</ul>
</section>
