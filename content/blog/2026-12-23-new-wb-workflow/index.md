---
title: "Meet the new white balancing workflow"
author: "Yannic Meyer & István Kovács"
slug: meet-new-wb-workflow
date: 2026-12-23
lede: 00-lede.jpg
lede_author: "Yannic Meyer"
tags:
  - features
  - white balance
  - color calibration
  - howto
---

Two modules in darktable's early pipeline have an opinion about the light's color in your scene: _white balance_ and _color calibration_. Their interaction can be hard to follow, because what happens between them (and inside the modules in between) is fairly involved.

This post tells the story of how we got here, why the new mode is worth switching to, and gives practical, opinionated advice on how to white balance in darktable. If you just want the quick tips, [scroll down](#how-to-white-balance). If you want to understand the setup: buckle up.

## What even is "white"?

"White" turns out to be three different things:  
* **Physically**, a white surface simply reflects back the light that falls on it without changing the reflected spectrum. So a "white" wall under a warm (yellowish) lamp genuinely reflects yellowish light. 
* **Perceptually**, your brain quietly discounts the lamp and still sees the wall as white; that's color constancy (which your camera can't do). 
* And then there's your **judgment**: even if your eyes and brain don't completely neutralize the yellowish tint of a warmly lit, white wall, you still *assume* it is white.  

White balancing is the bridge between what the sensor measured and what you perceive or assume about colors of objects.

## How we got here: what each module wants

To understand the setup, it helps to know what each module along the raw pipeline (up to color calibration) actually needs.

![Diagram: what each early-pipeline module needs from the data](01-modules.svg)

- _White balance_ scales the raw sensor readings, before _demosaic_, in the camera's own color space, so that a gray surface under the scene's light comes out as R=G=B (an untinted gray).
- _Highlight reconstruction_ and _demosaic_ work best when neutral surfaces are already neutral: they rebuild clipped highlights and interpolate the color filter array assuming balanced channels. Tinted neutrals throw them off and can leave you with tinted highlights.
- _Input color profile_ turns camera RGB into darktable's working space (linear Rec.2020, balanced for D50) with a matrix. That matrix is built for data balanced to the camera's reference white (D65, a standard ~6500 K daylight white), so it works best when it's fed exactly that.
- _Color calibration_ is meant for perceptually accurate white balancing: reproducing the colors correctly as one would have seen them under a given lighting. It does a perceptually accurate chromatic adaptation, in a space modeled on human cone response (CAT16 by default). It wants well-defined data plus the *true* scene light.

_White balance_ and _color calibration_ can each be set to a different illuminant. When they are, something that's neutral after _white balance_ comes out tinted after _color calibration_.

## Ancient history: _white balance_ did all the work

![Diagram: the ancient workflow with only white balance active](02-wb-only.svg)

In darktable's youth, the _white balance_ module was the whole story. You set it (or trust the camera's measurement baked into the Exif data) to scale the raw red, green and blue channels so that a gray in your scene reads as R=G=B. 

This approach does the job and the _white balance_ module offers the familiar temperature/tint controls you may know from other programs. But it also comes with some tradeoffs: **Making the *whites* neutral is only part of adapting an image to its light: different lighting conditions change *every* color in a scene in their own way, not just the grays.** Scaling raw channels doesn't account for that, so [saturated colors can drift](https://discuss.pixls.us/t/color-calibration-for-any-white-balance-pr-merged/61958/150). 

Also it assumes the light's color lies on a specific curve of colors: the Planckian locus below 4000 K and the CIE daylight locus above it. Around the 4000 K transition point between the two this leads to slight inconsistencies when adjusting the temperature, and the concept is limiting for unusual sources (more on this [here](https://discuss.pixls.us/t/introducing-color-calibration-module-formerly-known-as-channel-mixer-rgb/21227)).

## _color calibration_ enters the stage

![Diagram: color calibration added, with white balance pinned to a D65 reference](03-cc-enters.svg)

In December 2020, darktable 3.4 introduced _color calibration_. Its idea: instead of only neutralizing the whites, predict how the whole scene would look under a different light, using proper models of human color perception. That is a far more accurate approach compared to classic white balance. 

Having two modules that both work on balancing the colors creates one problem: they must not both correct at once, or you double-correct. The workflow that shipped with _color calibration_ solved this by pinning the _white balance_ module to a fixed camera reference (D65) and let _color calibration_ do the real work.

This keeps the _input color profile_ happy: its matrix gets exactly the D65-referenced data it expects. But it comes at a cost: because _white balance_ is no longer balancing for the *scene*, _highlight reconstruction_ and _demosaic_ don't get scene-neutral data they need to properly perform. In effect this can lead to highlights being reconstructed with a tint they shouldn't have.

**And there's the issue of user expectations**: people expect to balance their whites in a module called _white balance_ — but this workflow asks them to do it in _color calibration_! And _color calibration_ doesn't offer the temperature/tint sliders they may know from other programs. It offers temperature control when it deems it appropriate (falling back to hue/chroma if not) and omits the tint slider altogether. This is for good reasons, as [its author considers the classic tint control flawed](https://discuss.pixls.us/t/introducing-color-calibration-module-formerly-known-as-channel-mixer-rgb/21227). But this whole setup has confused users ever since.

## Keeping the pipeline happy: "as shot to reference"

![Diagram: the "as shot to reference" workflow](04-pipeline-happy.svg)

To get the best of both worlds (scene-neutral data for the early modules *and* D65 reference data for the _input color profile_'s matrix) darktable gained a mode called **as shot to reference**.

_White balance_ applies the camera's *as-shot* white balance (the one it measured when you pressed the shutter) so scene grays are (hopefully) neutral from the start and stay neutral through _highlight reconstruction_ and _demosaic_. To still feed _input color profile_ the camera reference (D65) its matrix needs, a hidden "late correction" swaps the applied multipliers for the reference ones just before the matrix. This in effect will tint neutral surfaces in most lighting conditions. _Color calibration_, set to *as shot in camera*, reads the white balance measurement from the Exif and finally turns grays, gray.

Every early module finally gets what it wants. **But many users still don't get what they might want**: white balancing in a module called _white balance_, using the familiar temperature/tint controls.

## New workflow: white balancing in _white balance_

![Diagram: the new 5.8 workflow, with white balance driving color calibration](05-new-workflow.svg)

The new workflow introduced in 5.8 allows for setting the white balance in the module _white balance_ using temperature/tint sliders, ensuring scene grays are neutral for _highlight reconstruction_ and _demosaic_, making _input color profile_ happy by swapping in the camera reference (D65) multipliers. The final, perceptually accurate white balancing is then applied in _color calibration_, remote-controlled from the sliders in _white balance_.

This looks far more complex then using the workflow is in practice: **You can now simply set your white balance in the module called _white balance_, with the temperature and tint sliders you might be used to from other progams, while still having _color calibration_ doing the more robust color transformations.**

This is possible because _white balance_ and _color calibration_ have learned to work together: _color calibration_ gains a new illuminant setting _from the white balance module_, which allows white balance to tell color calibration what to do.

An added benefit compared to the previous workflow is that you can control the white balance in the early part of the pipeline, too, instead of relying on the cameras measurment, that was used between white balance and input color profile with the approach "as shot to reference".

There is also a new checkbox _prepare data for color calibration_. This is necessary for some special cases and workflows. You will want to leave this on for most cases. Turn it off only if you want to use the _white balance_ module alone, with _color calibration_ disabled as then the data shouldn't be prepared for a module that isn't doing the balancing.

Advanced edits with masking for mixed lighting will still work by using multiple instances of _color calibration_ (if you want, driving the first instance through the white balance module). Existing edits are left as they were; the previous workflows aren't broken by this change. 

(For anyone familiar with the previous workflow: setting the _white balance_ module to as shot with _prepare data for color calibration_ ticked reproduces exactly the old "as shot to reference" behavior outlined in the last section.)

## How to white balance?

All this technical background can be daunting. Don't let it put you off: **use the workflow that feels right for you**. White balancing using only the _white balance_ module, white balancing in _color calibration_, or the new synced setup where you drive _color calibration_ from _white balance_; these are all valid, and for most images they land in a similar place.

**Want some advice?**

- **Stick to the new default.** Leave _color calibration_ in *from the white balance module* and do the work in the _white balance_ module. This also gets you the temperature and tint sliders you may know from other tools.
- **Pick a neutral.** If there's a gray or white patch in the frame (or you shot a gray card), use the _white balance_ picker on it. That gives you a trustworthy starting point in one click.
- **Fine-tune by hand.** Nudge temperature and tint until the image looks right.
- **Weird light? Use _color calibration_.** Set it to *custom* and dial in a color via its hue and chroma to correct against. Strongly colored or non-daylight sources (deep shade, sodium street lamps, colored LED lighting) fall outside what the temperature/tint approach can reach. Note: Setting _color calibration_ to anything but "from white balance module" will disable the temperature/tint controls in the white balance module. 
- **Mixed light? Use masked instances of _color calibration_.** When a single white balance can't cover the whole frame (daylight through a window and a warm lamp in the same room) use multiple masked _color calibration_ instances.

The technically correct approach is to white balance *as if* the scene were lit by a neutral white light first (turning physical grays, gray), and apply any creative coloring afterwards (say, warming the highlights of a sunset in _color balance rgb_). But even that isn't strictly necessary: you can absolutely use white balance to color your edit however you like, just know that you'll pay some price in color accuracy with this.

**And if you already have a way that works for you — _white balance_ only, or _color calibration_ with _hue_ and _chroma_ — keep it. Nothing here forces a change.**

*Note: The documentation of the new workflow for [darktables manual](https://docs.darktable.org/usermanual/stable/en/) is still under construction. This article will be updated with links once it is in place.*
