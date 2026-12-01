---
title: "Meet the new white balancing workflow"
author: "Yannic Meyer & István Kovács"
slug: meet-new-wb-workflow
date: 2026-12-01
lede: 00-lede.jpg
lede_author: "Yannic Meyer"
tags:
  - features
  - white balance
  - color calibration
  - howto
---

Two modules in darktable's early pipeline have an opinion about the lights color in your scene: _white balance_ and _color calibration_. Their interaction can be hard to follow, because what happens between them (and inside the modules in between) is fairly involved.

This post tells the story of how we got here, why the new mode is worth switching to, and gives practical, opinionated advice on how to white balance in darktable. If you just want the quick tips, [scroll down](#how-to-white-balance). If you want to understand the setup: buckle up.

## What even is "white"?

"White" turns out to be three different things:  
* **Physically**, a surface simply reflects back the light that falls on it without changing the reflected spectrum. So a "white" wall under a warm (yellowish) lamp genuinely reflects yellowish colored light. 
* **Perceptually**, your brain quietly discounts the lamp and still sees the wall as white; that's color constancy (which your camera can't do). 
* And then there's your **judgment**: Even though your eyes and brain don't completely neutralize the yellowish tint of a warmly lit, white wall, you still *assume* it is white.  

White balancing is the bridge between what the sensor measured and what you perceived and/or assume about colors of objects.

## How we got here: what each module wants

To understand the setup, it helps to know what each module along the raw pipeline (up to color calibration) actually needs.

![What each module wants](01-modules.png)
*Each module and the kind of data it likes.*

- _White balance_ scales the raw sensor readings, before _demosaic_, in the camera's own color space, so that a grey surface under the scene's light comes out as R=G=B (an untinted grey).
- _Highlight reconstruction_ and _demosaic_ work best when neutral surfaces are already neutral: they rebuild clipped highlights and interpolate the color filter array assuming balanced channels. Tinted neutrals throw them off and can leave you with tinted highlights.
- _Input color profile_ turns camera RGB into darktable's working space (linear Rec.2020, a D65 space) with a matrix. That matrix is built for data balanced to the camera's reference white (D65, a standard ~6500 K daylight white), so it works best when it's fed exactly that.
- _Color calibration_ is meant for perceptually accurate white-balancing: reproducing the colors correctly as one would have seen them under a given lighting. It does a perceptually accurate chromatic adaptation, in a space modeled on human cone response (CAT16 by default). It wants well-defined data plus the *true* scene light.

_White balance_ and _color calibration_ can each be set to a different illuminant. When they are, something that's neutral after _white balance_ comes out tinted after _color calibration_.

![How the workflows compare](02-matrix.png)
*How each workflow treats the pipeline, module by module. Each row is one era — the sections below walk through them.*

## Ancient history: _white balance_ did all the work

In darktables youth, the _white balance_ module was the whole story. You  set it (or trust the cameras measurment baked into the exif data) to scale the raw red, green and blue channels so that a grey in your scene reads as R=G=B. 

But it is also a crude tool. Making the *whites* neutral is only part of adapting an image to its light: Real light changes *every* color in a scene, not just the greys. Scaling raw channels doesn't account for that, so saturated [colors can drift](https://discuss.pixls.us/t/color-calibration-for-any-white-balance-pr-merged/61958/150). 

Also it assumes the lightings colours lie in a specific range (the plancial locus), which is limiting (more on this in this [post](https://discuss.pixls.us/t/introducing-color-calibration-module-formerly-known-as-channel-mixer-rgb/21227)). 

## _color calibration_ enters the stage

In December 2020, darktable 3.4 introduced _color calibration_: Its  idea: instead of only neutralizing the whites, *predicting how the whole scene would look under a different light*, using proper models of human color perception. That is a far more accurate approach compared to classic white balance. 

Having two modules that both work on balancing the colors creates one problem: they must not both correct at once, or you double-correct. The workflow that shipped with _color calibration_ solved this by pinning the _white balance_ module to a fixed camera reference (D65) — a crude pre-demosaic white balance — and letting _color calibration_ do the real work.

This keeps the _input color profile_ happy: its matrix gets exactly the D65-referenced data it expects. But it has costs. Because _white balance_ is no longer balancing for the *scene*, _highlight reconstruction_ and _demosaic_ dont get scene-neutral data they need to properly perform. And _highlight reconstruction_ rebuilds clipped areas as neutral *in D65*. When _color calibration_ later adapts the image to the real scene light, those D65-neutral highlights come out tinted. (Under warm light a grey patch isn't grey to the sensor — it's reddish; balanced with D65 numbers it stays slightly yellow all the way down the pipe, until _color calibration_, knowing the scene light, finally maps it back to neutral).

And there's the issue of user expectations: People expect to balance their whites in a module called _white balance_ — but this workflow asks them to do it in _color calibration_! And _color calibration_ doesn't offer the temperature/tint sliders they may know from other programs. It offers temperature control when it deems it appropriate (falling back to hue/chroma if not) and omits the tint slider all together. This is for for good reasons, as [its author considers the classic tint control flawed](https://discuss.pixls.us/t/introducing-color-calibration-module-formerly-known-as-channel-mixer-rgb/21227). But this whole setup has has confused users ever since.

## Keeping the pipeline happy: "as shot to reference"

To get the best of both worlds (scene-neutral data for the early modules *and* D65 reference data for the _input color profile_'s matrix) darktable gained a mode called **as shot to reference**.

_White balance_ applies the camera's *as-shot* white balance (the one it measured when you pressed the shutter) so scene greys are (hopefully) neutral from the start and stay neutral through _highlight reconstruction_ and _demosaic_. To still give the _input color profile_ the reference numbers its matrix needs (the camera reference, D65), a hidden "late correction" swaps the applied multipliers for the reference ones just before the matrix. _Color calibration_, set to *as shot in camera*, reads the same light and leaves neutrals alone.

Every early module finally gets what it wants. 

And users still don't get what they want: white-balancing in a module called _white balance_, using the - to some - familiar temperature/tint controls. 

## Making users happy: white balancing in _white balance_

The new workflow introduced in 5.8 allows for setting the white balance in the module _white balance_, so scene greys are neutral for _highlight reconstruction_ and _demosaic_, which is then undone to make the _input color profile_ happy and the final, perceptually accurate, white-balancing is applied in _color calibration_, remote controlled from the sliders present in _white balance_.

The two changes behind that:

* The previously hidden late correction (undoing _white balance_'s corrections just before _input color profile_) becomes a visible checkbox with _prepare data for color calibration_. It works in *every* _white balance_ mode, including when you've tweaked the coefficients yourself.

* _color calibration_ gains an illuminant setting _from the white balance module_, to set it's illuminant according to what is set in _white balance_.

Together, those two changes keep _white balance_ and _color calibration_ in sync. Every module gets what it wants. 

**And you white balance in the module actually called _white balance_, with the temperature and tint sliders you might be used to from other tools.**

Masking for mixed lighting will still work by using multiple instances of _color calibration_. 

## How to white balance?

All this technical background can be daunting. Don't let it put you off: **use the workflow that feels right for you**. White balancing in the using only the _white balance_ module, white balancing in _color calibration_, or the new synced setup where you drive _color calibration_ from _white balance_; these are all valid, and for most images they land in a similar place.

**A simple recipe that works:**

- **Stick to the new default.** Leave _color calibration_ in *from the white balance module* and do the work in the _white balance_ module. This also gets you the temperature and tint sliders you may know from other tools.
- **Pick a neutral.** If there's a grey or white patch in the frame (or you shot a grey card), use the _white balance_ picker on it. That gives you a trustworthy starting point in one click.
- **Fine-tune by hand.** Nudge temperature and tint until the image looks right to you.
- **Weird light? Use _color calibration_.** Set it to *custom* and dial in a color via its hue and chroma to correct against. Strongly colored or non-daylight sources (deep shade, sodium street lamps, colored LED lighting) fall outside what the temperature/tint approach can reach.
- **Mixed light? Use masked instances of _color calibration_.** When a single white balance can't cover the whole frame (daylight through a window and a warm lamp in the same room) use multiple masked _color calibration_ instances.

The dogmatic approach is to white balance *as if* the scene was lit by a neutral white light first (turning phsical greys, grey), and apply any creative coloring afterwards (say, warming the highlights of a sunset in e.g. _color balance rgb_). But even that isn't strictly necessary: you can absolutely use white balance to color your edit however you like, just know that you'll pay some price in color accuracy with this.

And if you already have a way that works for you — _white balance_ only, or _color calibration_ with hue and chroma — keep it. Nothing here forces a change.

---

*Thanks to the darktable developers and the pixls.us community for working this out in the open. The background here draws on [kofa's explanation](https://discuss.pixls.us/t/color-calibration-for-any-white-balance-pr-merged/61958/141) and [illustrations](https://discuss.pixls.us/t/color-calibration-for-any-white-balance-pr-merged/61958/150) in the forum thread, the original [color calibration introduction](https://discuss.pixls.us/t/introducing-color-calibration-module-formerly-known-as-channel-mixer-rgb/21227), and [PR #20304](https://github.com/darktable-org/darktable/pull/20304).*
