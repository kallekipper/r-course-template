# [Course name]: R data analysis with an AI agent

<!-- Instructor: replace everything in [square brackets] before publishing. -->

In the first part of the course, you worked in RStudio on your own laptop. Now you continue in **GitHub Codespaces**, a computer in the cloud. It has the same **R** and **RStudio**, plus two new things:

- an **AI agent** (OpenCode with a free model) that you work with on your analysis
- **Git**, which keeps save points of your work

Nothing needs to be installed. A browser is enough.

You get your **own private copy** of this repository. Your work stays yours: only you can see it.

------------------------------------------------------------------------

## Before the first codespace class (about 15 minutes)

### 1. Create a GitHub account

If you already have one, start at point 3.

1.  Go to <https://github.com/signup> and create an account.
2.  **Verify your email address.** GitHub sends you a code. Without a verified email you can't create a codespace.
3.  **Set a longer idle timeout.** GitHub → your avatar (top right) → **Settings** → **Codespaces** (left menu) → **Default idle timeout**: type `90` → **Save**. Why: GitHub doesn't count work in RStudio as activity. With the default 30 minutes, your codespace can stop while you're working. Do this **before** step 3: the setting applies only to codespaces created after it.

### 2. Make your own copy of this repository

1.  Go to the course template, <https://github.com/kallekipper/r-course-template> (the link is also in Moodle). At the top of that page, click the green **Use this template** button → **Create a new repository**.
2.  **Owner:** your own account. **Repository name:** e.g. `r-course-yourname`.
3.  **Choose Private.** GitHub preselects *Public*, so change it. Your work should be visible only to you.
4.  Click **Create repository**. You're now on *your* copy. Check two things: the address shows your username, and the repository name has a **Private** label next to it.

### 3. Open your workspace (codespace)

1.  On **your** repository page: **Code** (green button) → **Codespaces** tab → **Create codespace on main**.
2.  A new browser tab opens. The first start takes **5–10 minutes**. Wait until the message **"Finishing up"** has disappeared completely.

### 4. Open RStudio

1.  At the bottom of the window, open the **Ports** tab.
2.  In the row **RStudio IDE (8787)**, click the globe icon (**Open in Browser**). RStudio opens in a new tab.
3.  Keep both tabs open. The first tab is your codespace, the second is RStudio. You'll work mainly in RStudio.
4.  Open the project: in RStudio's **Files** tab (bottom right), click `r-course.Rproj` and answer **Yes**. RStudio restarts briefly, and a **Git** tab appears in the top-right pane. You need to do this only once: RStudio remembers the project.

### 5. Start the AI agent

1.  In RStudio: **Tools → Terminal → New Terminal**.

2.  Type `opencode` and press Enter.

3.  Below the input box you should see **Build** and a model name, e.g. **Big Pickle**.

4.  Try it. Type:

    ```         
    Which files are in this project? Explain in two sentences what the data in the data folder is about.
    ```

### 6. Bring your work from your laptop

The course data is already in `data/`. Bring only **your own scripts**.

1.  In RStudio's **Files** tab (bottom right), open the `scripts` folder.
2.  Click **Upload** → **Choose File** → select a script from the course folder on your laptop → **OK**. Repeat for each script. Alternatively, upload a zip file of several scripts: RStudio unpacks it automatically.
3.  Open a script and run it, to check that it works here too.
4.  Save the scripts in Git: your first **commit and push**. See [Saving your work with Git](#saving-your-work-with-git).

From now on, work **only in the codespace**. Your laptop copy stays as it is and is no longer updated.

If something doesn't work, see [**Troubleshooting**](#troubleshooting) below.

### What's different from RStudio on your laptop

- RStudio runs **in a browser tab**. Some keyboard shortcuts belong to the browser. For example, `Ctrl+W` closes the **browser tab**, not the file. Use the small **×** on the file's tab instead. If you close the RStudio tab by mistake, open it again from **Ports** (step 4). Nothing is lost.
- Files are in the cloud, not on your laptop. To get a file onto your laptop, use **Files → More → Export…**.

------------------------------------------------------------------------

## Every class

**Start**

1.  Go to <https://github.com/codespaces> and open your **existing** codespace. Don't create a new one each time: it would start from scratch and use up your free storage.
2.  Open RStudio from the **Ports** tab (as in step 4).

**End**

1.  Save your files (**File → Save All**).
2.  **Commit and push** your work (see [Saving your work with Git](#saving-your-work-with-git)).
3.  Stop the codespace: <https://github.com/codespaces> → **⋯** next to it → **Stop codespace**. Closing the browser tab is **not** enough: the codespace keeps running and uses up your free hours.

**Push at the end of every class.** GitHub deletes a codespace that hasn't been used for 30 days, together with anything that wasn't pushed. Pushed work is safe on GitHub, and a new codespace brings it back.

------------------------------------------------------------------------

## Working with the agent

The agent can read and change files in your project and run commands, but only after asking you. **You are responsible for the result.** In the oral exam you'll need to explain every line of your work.

The agent is a good **coding partner**, but **not the authority on statistics**: the instructor is. Free models often miss subtle points in interpreting results. Check its interpretations, and ask in class when in doubt.

Good habits:

- **Ask it to explain, not just to do.** "Explain what this code does line by line" is often more useful than "write the code".
- **Work in small steps.** One question or task at a time.
- **Read what it changed before you continue.** See the Git section below.
- **Run the code yourself in RStudio** and check that the results make sense.
- When the agent asks **Permission required**, read the command before allowing it.

Useful keys and commands in OpenCode:

| Key / command | What it does |
|----|----|
| `Tab` | Switch between **Plan** (only suggests) and **Build** (makes changes) |
| `Esc` `Esc` | Stop the agent (press `Esc` **twice**) |
| `Ctrl+C` | Also stops the agent, but **if the agent is idle, it closes OpenCode**. To get back, type `opencode --continue` |
| `/undo` | Undo the agent's last step, including file changes |
| `/models` | Choose another model if the current one isn't available |
| `/new` | Start a new conversation |
| `/exit` | Quit OpenCode |

**Privacy:** the free models may use what you type to improve their services. **Never type personal data, passwords, or anything confidential.** The course data is public.

------------------------------------------------------------------------

## Saving your work with Git {#saving-your-work-with-git}

Git keeps **save points** (commits) of your project. With an agent, it's your safety net.

All of this happens in RStudio's **Git** tab (top-right pane).

| When | What to do in the Git tab |
|----|----|
| **Before** asking the agent for a bigger change | **Commit** your current state, so you have a save point |
| **After** the agent changed something | Click **Diff** to see exactly what changed (green = added, red = removed) |
| The agent made a mess | Select the file → **More → Revert…** to go back to the last commit |
| At the end of each class | **Commit**, then **Push** (green arrow up). This sends your work to GitHub, where it's safe |

**To commit:** tick **Staged** next to the changed files → **Commit** → write a short message describing what you did (e.g. *Descriptive statistics for age and income*) → **Commit** → close.

Your commit history (on GitHub: your repository → **Commits**) shows how your work developed. You may be asked about it in the oral exam.

------------------------------------------------------------------------

## Installing a package {#installing-a-package}

The course packages are already installed. If you need another one, ask the agent or do it yourself in the R console. Either way, the steps are the same (here for the package `janitor`):

1.  `renv::install("janitor")` installs it into your project. When the agent does this, it asks **Permission required**: read the command, then allow it.
2.  Add `library(janitor)` at the top of the script that uses it.
3.  `renv::snapshot()` records the package in `renv.lock`, your project's list of packages.
4.  **Check:** the **Git** tab shows `renv.lock` as modified. If it doesn't, run `renv::snapshot()` yourself. Do this check even if the agent says it has run the snapshot: agents sometimes skip a step and still report it as done.
5.  **Commit** `renv.lock` together with your script, and **push**.

Without steps 2–5 the package isn't recorded, and it will be missing if your codespace is ever created anew.

If something goes wrong:

- **The installation fails**, e.g. with messages about missing system libraries or `sudo`: stop and ask the instructor. Don't let the agent try workarounds.
- **Other packages behave strangely after an installation:** `renv::restore()` puts back the versions recorded in `renv.lock`.

------------------------------------------------------------------------

## Homework

[Homework instructions and deadlines are in Moodle.]

**Submit in Moodle:**

1.  Your **script** or **R Markdown file**. To download it: RStudio's **Files** tab → tick the file → **More → Export…**.
2.  A short **AI use note** (see the template below).

**AI use note template** (copy into a text file and fill in):

```         
Homework: [number]
Model(s) used: [e.g. Big Pickle]

1. What did I ask the agent to do? (main prompts, in short)
2. What did I write or change myself?
3. How did I check that the code and the results are correct?
4. What did I not understand at first, and how did I find out?
```

**Oral exam:** you'll be asked to explain your code and results, and how you worked with the agent. Make sure you can explain **every line** you submit.

------------------------------------------------------------------------

## Free usage

GitHub gives you **60 hours a month** in this workspace for free, which is enough for the course. No payment method is needed. Without one, nothing can ever be charged, and the codespace just stops when the free hours run out.

To make the hours last:

- **Stop** the codespace after each class.
- Use only **one** codespace for the course.
- If GitHub offers a choice of machine size, choose **2-core**.

Your usage: GitHub → your avatar → **Settings → Billing and licensing → Usage**.

------------------------------------------------------------------------

## Troubleshooting {#troubleshooting}

| Problem | What to do |
|----|----|
| No **Create codespace** button | Sign in to GitHub and verify your email address |
| Your repository shows **Public** instead of **Private** | On your repository page: **Settings** → **General** → at the very bottom (**Danger Zone**), **Change visibility** → **Make private**, and confirm |
| Reopening your codespace shows **"Setting up your codespace"** for more than 5 minutes | Close that tab. Go to <https://github.com/codespaces>, click **⋯** next to your codespace → **Open in browser** |
| RStudio suddenly shows a **404** error | Your codespace stopped because GitHub thought it was idle. Nothing is lost. Go to <https://github.com/codespaces>, open your codespace, then RStudio from **Ports**. In the terminal, `opencode --continue` brings back your conversation. To make it happen less often, see step 1, point 3 |
| RStudio shows **"One second, just getting your codespace ready"** for a long time | The workspace is still being set up. Wait until "Finishing up" has disappeared in the first tab. If it still hangs: in the first tab, open a terminal (menu ☰ → **Terminal → New Terminal**), type `rserver`, press Enter, then reload the RStudio tab |
| **Push** asks for a username or password/token | **File → Quit Session…** → **Start New Session**, then push again |
| `opencode: command not found` | The setup isn't finished yet. Wait a minute and open a new terminal |
| **Model is unavailable** / **Upstream request failed** / **free usage exceeded** | The free model is busy or its free limit is used up. Press `Esc` twice, type `/models`, choose another free model, then try again |
| OpenCode disappeared, and the terminal shows a prompt like `rstudio@...$` | Type `opencode --continue` and press Enter. You're back in your last conversation |
| Pasting with `Ctrl+V` doesn't work in the terminal | Right-click → **Paste**, or `Ctrl+Shift+V`. If the browser asks for clipboard access, allow it |
| `there is no package called '…'` | If the package is in `renv.lock`, run `renv::restore()`. Otherwise install it: see [Installing a package](#installing-a-package) |
| A script from your laptop can't find a file | Use paths relative to the project folder, e.g. `read.csv("data/file.csv")`, not `C:/Users/...` |
| Anything else | Take a screenshot and [contact the instructor: email / Moodle forum] |
