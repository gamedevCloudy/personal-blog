+++
date = '2026-12-02T06:46:30Z'
title = 'A Simple Rice'
featured_image = "/images/a-simple-rice.webp"
images = ["/images/a-simple-rice.webp"]
+++

If you had asked me in 2020 what ricing a desktop was, I would have had no idea.
Thanks to my online friends - I was introduced to the world of customizations.

My setup has evolved over the years; this post covers my simple rice list.

## 1. [sketchybar](https://github.com/FelixKratz/SketchyBar)

I like a simple bar. I like less context. I like simple tools. Thus I have customised my bar to be less complex.

Here's what I have:

**Left:**
- workspace number
- pomodoro timer
- a caffeinate button (15 mins and 1 hr) for when I am away and my agent needs to work

![left island](/images/a-simple-rice-left.webp)

**Right:**
- battery
- date and day of week
- time

![right island](/images/a-simple-rice-right.webp)

I have little islands of data; it fits well on my work machine, which has a central notch.

## 2. Spotlight replacement

I had been using [Rustcast](https://github.com/MystikoLab/rustcast) for ~1 year. It recently went out of support. I realised this when I found a little bug and sent a patch.

I tried [nanolight](https://github.com/justrach/nanolight), which isn't actively maintained. I think it serves more as a demo for nano UI. And it lacks a clipboard util.

I have switched to ["Floe"](https://github.com/thaw-app/Floe) as per [unsecretised's](https://github.com/unsecretised) (maintainer of rustcast) recommendation. I think I can contribute back to it.

## 3. [aerospace](https://github.com/nikitabobko/AeroSpace)

Tiling window manager. Once I started using these - from [yabai](https://github.com/asmvik/yabai) to aerospace - I haven't looked back.

I have contributed to docs for both. I have been using these for over 2 years. Aerospace for the recent part.

I also want to try out a [niri](https://github.com/niri-wm/niri)-like wm - see if I like it.

Setup mapped by workspace:

1. personal browser
2. ghostty - up to 2 windows *(I spend the most time here)*
3. work browser
4. ide
5. personal browser in case of dual monitor

Most of my setup is optimized around my keyboard. Because I like not having to use a mouse, and mostly on a laptop I use the trackpad.

Pressing `opt+2` is way easier than alt+tabbing my way to the browser. I know where the windows consistently sit.

These are the basics. That's all I need.

# Optionals

## 4. terminal-based editor

**[helix](https://github.com/helix-editor/helix)**: `hx` - whenever I need to edit a temp or small file. I just `hx .env` for example.

**nvim**: I have gotten used to the vim navigation `hjkl` pretty well. I like it.

I did my zig learning in [nvim](https://github.com/neovim/neovim). I used a [nvchad](https://github.com/NvChad/NvChad) setup on my personal. I am trying [lazyvim](https://github.com/LazyVim/LazyVim) on mac.

## 5. [Ghostty](https://github.com/ghostty-org/ghostty)

- it works, I like the colors, better than default on macos

I have been using this since launch. Previously I used [Kitty](https://github.com/kovidgoyal/kitty).

For someone who's mostly in the terminal, it's nice to set it up.

## 6. [zsh](https://github.com/zsh-users/zsh)

It's the good default shell for osx.

## 7. [omz](https://github.com/ohmyzsh/ohmyzsh)

I used it for theming coupled with [p10k](https://github.com/romkatv/powerlevel10k) (lean + sparse).

## 8. 14pt

I think 12 or 10 is a bit too small; I prefer 14.

## 9. package managers

[bun](https://github.com/oven-sh/bun) - anything on npm I get via bun - good default - doesn't run post-install scripts.

[brew](https://github.com/Homebrew/brew) - ofc - since macos doesn't have one.

Apart from this, it's just the agents setup; I think that deserves its own post.
