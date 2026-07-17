# GIT Cheatsheet

- [GIT Cheatsheet](#git-cheatsheet)
  - [Resources](#resources)
  - [Create a New Repository](#create-a-new-repository)
  - [Checkout a Repository](#checkout-a-repository)
  - [Workflow](#workflow)
  - [Add \& Commit](#add--commit)
  - [Pushing Changes](#pushing-changes)
  - [Branching](#branching)
  - [Update \& Merge](#update--merge)
  - [Tagging](#tagging)
  - [Log](#log)
  - [Replace Local Changes](#replace-local-changes)
  - [Useful Hints](#useful-hints)

<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>

## Resources

- <http://rogerdudler.github.io/git-guide/>
- <https://think-like-a-git.net/>

<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>

## Create a New Repository

- create new directory
- open it
- perform `git init` to create a new git repository

<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>

## Checkout a Repository

- create working copy of a local repository by running -> `git clone /path/to/repository`
  - when using a remote server -> `git clone user@host:/path/to/repository`

<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>

## Workflow

your local repository consists of three "trees" maintained by Git:

1. WORKING DIRECTORY -> holds the actual files
2. INDEX -> acts as staging area
3. HEAD -> points to the last commit you've made

<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>

## Add & Commit

- You can propose changes (add it to the Index) using

```bash
# first step in the basic git workflow
git add <$FILENAME>
git add *
```

- To actually commit these changes use -> `git commit-m "Commit Message"`
- Now the file is committed to the HEAD, but not in your remote repository yet

<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>

## Pushing Changes

- Your changes are now in the HEAD of your local working copy.
- To send those changes to your remote repository -> `git push origin master`
- Change `master` to whatever branch you want to push your changes to

- If you have not cloned an existing repository and want to connect your repository to a remote server -> `git remote add origin <$SERVER>`
- Now you are able to push your changes to the selected remote server

<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>

## Branching

- Branches are used to develop features isolated from each other
- The `master` branch is the "default" branch when you create a repository
- Use other branches for development and merge them back to the master branch upon completion

- create a new branch named `feature_x` and switch to it using `git checkout -b feature_x`
- switch back to master -> `git checkout master`
- and delete the branch again -> `git branch -d feature_x`
- a branch is not available to others unless you push the branch to your remote repository -> `git push origin feature_x`

<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>

## Update & Merge

- To update your local repository to the newest commit, execute `git pull` in your working directory to fetch and merge remote changes
- To merge another branch into your active branch -> `git merge <$BRANCH>`
- in both cases Git tries to auto-merge changes. Sometimes this results in conflicts
  - you are responsible to merge those conflicts manually by editing the files shown by Git
  - after changing, you need to mark them as merged with `git add <$FILENAME>`
- before merging changes, you can also preview them by using
  - `git diff <$SOURCE_BRANCH> <$TARGET_BRANCH>`

<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>

## Tagging

- it's recommended to create tags for software releases
  - you can create a new tag name `1.0.0` by executing `git tag 1.0.0 1b2e1d63ff`
  - the `1b2e1d63ff` stands for the first 10 characters of the commit id you want to reference with your tag

<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>

## Log

- in its simplest form, you can study repository history using `git log`
- you can add a lot of paremeters to make the log look like what you want
  - to see only commits of a certain author -> `git log --author=bob`
  - to see a very compressed log where each commit is one line -> `git log --pretty=oneline`
  - to see an ASCII art tree of all branches -> `git log --graph --oneline --decorate-all`
  - to see only which files have changed -> `git log --name-status`

<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>

## Replace Local Changes

- you can replace local changes using -> `git checkout -- <$FILENAME>`
  - this replace changes in your working tree with the last content in HEAD
  - changes already added to the index will be kept
- if you instead want to drop all your local changes and commits, fetch the last history from the server and point your local master branc at it like this

```bash
git fetch origin
git reset --hard origin/master
```

<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>
<!------------------------------------------------------------------------------------------------------------------------------------------------------>

## Useful Hints

- built-in Git GUI -> `gitk`
- use colorful Git output -> `git config color.ui true`
- show log on just one line per commit -> `git config format.pretty oneline`
- use interactive adding -> `git add -i
