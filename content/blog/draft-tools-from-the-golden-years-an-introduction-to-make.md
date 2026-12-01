+++
title = "GNU Make for web developers #1 - An introduction"
draft = true

[taxonomies]
categories = ["software-development"]
tags = ["gnu-make", "tools-from-the-golden-years"]

[extra]
image = "/images/blog/software/empowered-by-gnu.svg"
+++
/---


## GNU Make, a 42 year young tool I use every day in web development

Every day?, well every day I'm at work at least.

In the modern world of web development tools come and go and are often obsolete in only a few years... except [GNU Make](https://www.gnu.org/software/make/) that is.
GNU is older than everything else I work with, it's even older than me but has somehow has stood the test of time.

Since I love using Make and (will) use it in examples in other posts I'd thought I should give a very basic introduction.

## What exactly does Make do?

.. NOT old Exists for a long time....Which is good!

Make is a tool that can be used to automate generating files or just run commands. 
Make was originally intended to generate files by compiling C files but it can be used to generate any kind of file.

For example I - being a web developer - never compile C files, what do a lot though is:

---/


## Why this blog?, 
Being a web developer there many tasks (besides writing actual code) that have to be carried out almost every day, for example:

- I have to download install vendor libraries (using a package manager such as PHP's composer or Javascripts npm)
- I need to run tests, analyzers, linters
- I have to compile  or transpile assets
- I have to run database migrations 
- I have to boot my (often containerized) development environment
- I have to build deployable artefacts like Docker images or tarballs
- I have to deploy the applications to an acceptance or production environment

This isn't even all but it's that that are a lot of 'I have to's...' 
Did I say I?, no actually _I_ don't have to do much anymore because of all of the above tasks and more have been automated using GNU Make.

If you find yourself still having to do all of this in a manual fashion keep reading!

## Why Make is good at orchestrating testing and building web projects
Most of today's web projects have different languages for frontend and backend each with their own specific build and test tools.
Getting to a deployable end result requires quite some tasks to be carried out. 

I was looking for a way to execute all of the tasks above in a predictable automated fashion preferably with a single entry point.

While this could be done with a (number of) shell scripts Make has an advantage over shell scripts.
It wraps shell commands in  built in way figure out dependencies or 'pre-requisites' in Make speak.  

Make (which uses the shell as it's scripting language) is able to tie everthing together and figure out what (not) to do and in what order.
E.g: if vendor libraries have already been installed this step could be skipped.   

Make is better at handling dependencies

both on dev and ci

What I wanted was having to worry about only a very limited set of commands for all of the above. 
Most of them aren't things you need to execute directly but mostly a requirement of some other command.
Make is very good in glueing all kinds of scripts and their requirements together.


## But Make is very old, how can it still be useful?

Yes Make is very old. I was really surprised when I found out how old it really was, 
I knew it was from #backinthedays but [according to wikipedia](https://en.wikipedia.org/wiki/Make_(software))
it first occured in April 1976!
At the moment of writing that's exactly __42(!)__ years ago (and still going strong).

The seventies really were [the Golden Years](https://www.youtube.com/watch?v=JUuRGRcY9O0) of Unix 

a few years after [the dawn of time](https://en.wikipedia.org/wiki/Unix_time))!

## Warning:
Probably due to it's age the Make syntax isn't the most obvious user friendliest thing in the world. 
But then again we also use regex or Webpack.

<blockquote class="twitter-tweet" data-lang="nl"><p lang="en" dir="ltr">i&#39;ve said it before and i&#39;ll say it again, the beautiful thing about make is what is left unsaid, as in everything is a dependency so you can be the opposite of verbose if you do it right</p>&mdash; jessie frazelle (@jessfraz) <a href="https://twitter.com/jessfraz/status/978805451503652865?ref_src=twsrc%5Etfw">28 maart 2018</a></blockquote>
<script async src="https://platform.twitter.com/widgets.js" charset="utf-8"></script>

## What does Make even do?
Make was (and still is) meant to compile C source files. 
However it can be used for many other applications too.
That said it's important to keep in mind it's original purpose.

What make does is running shell commands.
In case you wonder why would I need a tool to run shell commands if I already have a shell?

Well what makes make powerful is how it can orchestrate a (large) amount of separate calls in a specific order.

Especially with containers Make is a great fit since it's very good at abstracting the boiler plate of running containers.

Even while most of these actions run in containers there are always difference between
host operating systems, mainly Linux and OSX in my case.
Make is capable of adapting to various environments in a simple but effective way: setting variables containing paths,
    command flags etc. 

## The anatomy of a Make target

A make goal consists of a target, optional 
[pre-requisites](https://www.gnu.org/software/make/manual/html_node/Prerequisite-Types.html) and 
[recipe](https://www.gnu.org/software/make/manual/html_node/Recipe-Syntax.html) 
consisting of one or more
 [rules](https://www.gnu.org/software/make/manual/html_node/Rules.html)

Where a target is a file that should be created.
    The pre-requisites are other files that should be created first in order to create the target
    The rule is a 
     
The are declared as follows:     

```makefile
a-target: a-prerequisite
    a-rule 
```


Alternatively it's also possible to run commands that do not result in a target.
These are called [Phony targets](https://www.gnu.org/software/make/manual/html_node/Phony-Targets.html).
Phony targets can be used to run tests, clean actions etc.

```makefile
.PHONY: logs
logs:
    tail -f /var/log/some.log
```

## How I started using Make the wrong way
When I got into using (Docker) containers back in 2015 I Discovered GNU Make via [Jessie Frazelle](https://twitter.com/jessfraz).
However I initially started using Make mainly as a dumb task runner (`PHONY` galore) whereas it was meant to create files.

*Phony??*

Phony or more specific a 'Phony' target means that the target is not a file that Make should create, example: 
```makefile

.PHONY: do-something
do-something:
    shell-command
```	

Using `.PHONY` is almost like a code smell to me now. It has it's purpose but in many cases it's better to use real target or [empty targets](https://www.gnu.org/software/make/manual/html_node/Empty-Targets.html)

## Any *Empty* target?

Assuming the package manager creates some file upon succesful installation, let's say `vendor/installed.json` use that instead as target.
So instead of:

```makefile
.PHONY: ```makefile
install-dependencies:
	some-package-manager install
```

```makefile
`vendor/installed.json`:
	some-package-manager install
```

Or, if the package manager doesn't create/update a file that tells if the installation was successful create an empty target, let's say: `vendor-libs/.installed`

```makefile
vendor-libs/.installed:
	some-package-manager install
	touch $@
```

In the above example a file is touched after succesful installation of vendor libs *(make sure to ignore this file in version control!)*.
What's the funky `$@`?, That's an 
[automatic variable](https://www.gnu.org/s/make/manual/html_node/Automatic-Variables.html) which refers to the target so in this case it says: `touch vendor-libs/.installed`

The nice thing about this setup is that make can use the timestamp of `vendor-libs/.installed` to determine if `vendor-libs` are still up to date.
For example let's say the package manager has a lock file named `vendor-libs/packages.lock` (in version control) in which it stores the version of libraries that should be installed.
This lock file also has a timestamp and Make can compare this with the timestamp of `vendor-libs/.installed`.
In case `packages.lock` is newer than `vendor-libs/.installed`, `vendor-libs/.installed` should be *'remade'* as Make calls it.
This requires `packages.lock` to be a pre-requisite of `vendor-libs/.installed`:

```makefile
`vendor/installed.json`: `packages.lock`
	some-package-manager install
```

*Note: If the pre-requisite does not exist Make will attempt to create it and will search for a target to create. 
If there's no such target it will fail!*

Now assuming `packages.lock` does exist (e.g: as a result of a manual package version update) and it is newer than `vendor/installed.json` Make will remake `vendor/installed.json`
This is called *'dependency resolving'* and it works recursively too. Make is able to resolve a whole graph of dependencies from multiple targets and start remaking from the bottom up.

A typical use case for me is

 - Run unit tests, depends on:
 	- install vendor libs including test runner
 		- pull or build Docker image in which test run
 			- pull base image my  
 	- decrypt config
 		- cache decryption password
 		etc...

 
Make will use the timestamps on the f


## The power of dependency resolving.
...overlooked

Dependency (or pre-requisites as Make likes to call them) resolving might be the single most powerful feature of make.
...Make will create a graph of 
 


## Syntax
...does not win a prize, cryptical  



## Debugging
...--debug, silent


## Example

A very common scenario


...keep discovering


----------------------------- Next post

## Advanced, running things in parallel
Depending on the resources available Make can execute it's targets more efficiently by running them in parallel (using the `-j` argument)

```bash
make -j --output-sync=recurse target-1 target-2 (... target-n) 
```

The `--output-sync=recurse` buffers the output created by a given target until it has finished.
In most cases this is what you want because mixed output from multiple targets is pretty unreadble.



Make isn't really good in Idempotency

--- 
Tnx Jessie, Jan
