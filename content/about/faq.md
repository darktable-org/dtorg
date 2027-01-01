---
Title: faq
Date: 2017-09-20T16:18:43-06:00
author: smn
wordpress_id: 1536
lede: lede-faq.jpg
lede_author: <a href="https://jo.dreggn.org/home/">jo</a>
weight: 1
menu: "footer"
---

- [New Users](#faq-new-users)
- [General](#faq-general)
- [Linux](#faq-linux)
- [Flatpak](#faq-flatpak)
- [Windows](#faq-windows)
- [Mac](#faq-mac)
- [Very Old Versions](#faq-old-versions)

## <a name="faq-new-users"></a>New Users<a href="#faq-new-users" class="anchor" title="Link to this FAQ section">¶</a>

### <a name="faq-getting-started"></a>How do I get started?<a href="#faq-getting-started" class="anchor" title="Link to this FAQ entry">¶</a>
Take a look at the [resources page](https://www.darktable.org/resources/) where we aggregate useful links for learning darktable. 

### <a name="faq-lightroom"></a>Is darktable a free Lightroom alternative?<a href="#faq-lightroom" class="anchor" title="Link to this FAQ entry">¶</a>
Yes and no. Darktable is an alternative to Lightroom the same way any other raw editor is, since it edits raw files, but it would be a mistake to think it's a direct replacement. Other than both being raw editors with photo library management, and looking somewhat similar, they have very little in common. While Lightroom aims at making raw processing accessible to anyone, regardless of technical skills, darktable is a powerful and flexible raw processing toolbox that leaves the user in charge of their workflow and provides a level of control that few others can match, often by exposing the full power of the underlying algorithms to the user. This also means that the initial learning curve can be steep, since very little workflow and tool knowledge can be transferred from other programs.

### <a name="faq-presets"></a>Is darktable compatible with presets from other programs?<a href="#faq-presets" class="anchor" title="Link to this FAQ entry">¶</a>
No. Presets (what darktable calls styles) are specific to the program that created them. It can, however, use LUTs in several different formats, so that may be a solution if cross-program compatibility is needed.

### <a name="faq-import-edits"></a>Can darktable import edits from other programs?<a href="#faq-import-edits" class="anchor" title="Link to this FAQ entry">¶</a>

Only from Lightroom, and only in part. darktable can read ratings, color labels, tags, GPS data and some basic edits from Lightroom's XMP sidecar files. The manual lists [what is supported](https://docs.darktable.org/usermanual/stable/en/overview/sidecar-files/sidecar-import/).

Do not expect darktable's starting point to look like the Lightroom edit though. The programs are fundamentally different. Treat imported edits as a starting point, or discard the history and start over. 

We have [a blog post](https://www.darktable.org/2024/12/howto-in-5.0/) to help you figure out how to do the equivalents of Lightroom actions in darktable. Also take a look at [this how-to guide](https://www.darktable.org/2025/12/darktable-5.4-beginner-workflow/) and consider [our collection of resources](https://www.darktable.org/resources/). 

### <a name="faq-dcp"></a>Does darktable support DCP camera profiles?<a href="#faq-dcp" class="anchor" title="Link to this FAQ entry">¶</a>
No, only ICC profiles are supported. And this is unlikely to change, since DCPs are intended for a fundamentally different processing pipeline. If this is important to you, we recommend you try [RawTherapee](https://rawtherapee.com/) or [ART](https://artraweditor.github.io/) instead.

### <a name="faq-camera-support"></a>Is my camera supported?<a href="#faq-camera-support" class="anchor" title="Link to this FAQ entry">¶</a>
Please see the [camera support page](/resources/camera-support/).

### <a name="faq-file-support"></a>My camera is supported, but darktable can't open the photos<a href="#faq-file-support" class="anchor" title="Link to this FAQ entry">¶</a>
Some file formats are not supported, as are some compression options for otherwise-supported formats. The camera support page has a full list.

### <a name="faq-initial-look"></a>Why doesn't the raw image look like the JPEG?<a href="#faq-initial-look" class="anchor" title="Link to this FAQ entry">¶</a>
This is explained [in the manual](https://docs.darktable.org/usermanual/stable/en/overview/workflow/process/#why-doesnt-the-raw-image-look-like-the-jpeg).

### <a name="faq-default-modules"></a>Why are all those modules applied by default to my raw files?<a href="#faq-default-modules" class="anchor" title="Link to this FAQ entry">¶</a>
Unlike with a JPEG, the data stored in a raw file is not suitable for display and must be processed first. This is something all raw editors do, but they usually hide the process from the user, while darktable shows everything it does. Another difference is that while darktable does barely more than the minimum required to show something reasonable on the screen, other editors tend to also apply some combination of contrast curves, saturation, sharpness and even LUTs. This minimal processing is also why the image is flatter and less colorful than what you may be used to.

While some of the default modules can be considered optional in certain situations, as a beginner you should treat them all as required until you fully understand their purpose.

### <a name="faq-very-dark"></a>No, I mean my images are **very** dark, not just dull<a href="#faq-very-dark" class="anchor" title="Link to this FAQ entry">¶</a>

There are two common reasons for this:

* **You used exposure compensation on your camera.** By default, darktable assumes you use the camera's exposure compensation to expose to the right (ETTR) and reverses this with (_compensate camera exposure_) in the exposure module. An image shot at +1 EV is darkened by 1 EV, and an image shot at -1 EV is brightened by 1 EV. If you want to keep the brightness you chose when taking the photo, turn this option off.

* **Your camera was set to a dynamic range, highlight preservation or HDR mode.** In these modes the camera deliberately underexposes the raw file to protect the highlights and brightens its own JPEG. Since version 5.4, darktable detects many of these modes on Canon, Fujifilm, Nikon, Olympus and Pentax cameras and compensates for them automatically using _highlight preservation mode_ in the exposure module.

Both options are in the [exposure](https://docs.darktable.org/usermanual/stable/en/module-reference/processing-modules/exposure/#module-controls) module and are explained in the manual. If the image is still too dark, adjust the _exposure_ slider in the same module.

Furthermore darktable doesn't reproduce the camera's tone curve, so the image may still look different from the JPEG.

### <a name="faq-grey-interface"></a>Why is the interface so flat and grey?<a href="#faq-grey-interface" class="anchor" title="Link to this FAQ entry">¶</a>
The default theme has been carefully designed to limit certain optical illusions that affect how brightness, contrast and saturation are perceived. Changing to a darker theme, in particular, can lead to images that are too dark or over-saturated. The manual [explains why](https://docs.darktable.org/usermanual/stable/en/module-reference/utility-modules/darkroom/color-assessment/) and describes how to [edit in a controlled environment](https://docs.darktable.org/usermanual/stable/en/overview/workflow/process/#edit-in-a-controlled-environment). You can change the theme in [preferences > general](https://docs.darktable.org/usermanual/stable/en/preferences-settings/general/).

### <a name="faq-rename-files"></a>How do I rename files on my hard disk?<a href="#faq-rename-files" class="anchor" title="Link to this FAQ entry">¶</a>

Image renaming is not a core feature included in darktable. Use your file manager (or the command line) or the _rename images_ Lua script. It renames the selected images together with their XMP sidecar files and keeps darktable's library up to date. The manual explains [how to enable it](https://docs.darktable.org/usermanual/stable/en/lua/using-lua-scripts/#enabling-scripts), and the available options are described in the [script's documentation](https://docs.darktable.org/lua/stable/lua.scripts.manual/scripts/contrib/rename_images/).

Don't rename already imported files in your file manager, as darktable will no longer find them. If you want to use another program anyway, remove the images from darktable's library first (_remove_, not _delete_), rename them together with their XMP files, and then import them again.

### <a name="faq-filemanager"></a>Will you add file manager capabilities in the future?<a href="#faq-filemanager" class="anchor" title="Link to this FAQ entry">¶</a>
No.

### <a name="faq-moduleorder"></a>How do I change the order in which modules are applied to an image?<a href="#faq-moduleorder" class="anchor" title="Link to this FAQ entry">¶</a>
See the [user manual](https://docs.darktable.org/usermanual/stable/en/darkroom/pixelpipe/the-pixelpipe-and-module-order/#changing-module-order) for more details.

### <a name="faq-modules"></a>Modules? What modules?<a href="#faq-modules" class="anchor" title="Link to this FAQ entry">¶</a>
darktable's interface is organised into modules. You can find a full list [in the manual](https://docs.darktable.org/usermanual/stable/en/module-reference/overview/).

### <a name="faq-import"></a>How do I open images? I only see a grey canvas.<a href="#faq-import" class="anchor" title="Link to this FAQ entry">¶</a>
You have to import a single image or a film roll (directory) using the [import module](https://docs.darktable.org/usermanual/stable/en/module-reference/utility-modules/lighttable/import/) on the left side of the lighttable.

### <a name="faq-filter"></a>Ok, I imported some images, but I still don't see anything, though after importing a single image it is shown in darkroom mode.<a href="#faq-filter" class="anchor" title="Link to this FAQ entry">¶</a>

They are probably hidden by a filter, for example one that only shows certain star ratings.

* **Reset the filters:** Click the reset button of the [collection filters](https://docs.darktable.org/usermanual/stable/en/module-reference/utility-modules/shared/collection-filters/) module, or use the _filter preferences_ button in the [top panel](https://docs.darktable.org/usermanual/stable/en/overview/user-interface/top-panel/). By default, images with any star rating and any color label are shown.
* **Check the collection:** Make sure the folder you imported is selected in the [collections](https://docs.darktable.org/usermanual/stable/en/module-reference/utility-modules/shared/collections/) module.

If this keeps happening with newly imported images, check the _initial rating_ in the [import](https://docs.darktable.org/usermanual/stable/en/module-reference/utility-modules/lighttable/import/) module. Images imported with a rating outside your current filter are hidden right away.

### <a name="faq-wb-error"></a>Why do I get an error in the White Balance or Color Calibration module?<a href="#faq-wb-error" class="anchor" title="Link to this FAQ entry">¶</a>

Both the _white balance_ and the _color calibration_ module are correcting the white balance of your image. Mismatches in their setup can cause warnings to pop up. 

In the default scene-referred workflow, the two modules work together: you set the white balance in _white balance_, and _color calibration_ uses that setting to perform the final, perceptually accurate color adaptation. The warning that white balance is applied twice appears if _color calibration_ uses a different illuminant while _prepare data for color calibration_ is unchecked in _white balance_. You may see this in edits from older versions, or if you enable _color calibration_ yourself in a workflow that isn't scene-referred.

To fix it, choose one of these options. This may change the look of existing edits.

* **Use both modules in tandem (recommended):** Check _prepare data for color calibration_ in _white balance_ and set the illuminant in _color calibration_ to _from the white balance module_. Then adjust the white balance in the _white balance_ module. This is the default for new edits using a scene-referred workflow. 
* **Set white balance in _color calibration_:** Check _prepare data for color calibration_ in _white balance_, then adjust the illuminant in _color calibration_.
* **Use only _white balance_:** Set the illuminant in _color calibration_ to _same as pipeline (D50)_, or turn that module off if you don't need its other functions. Make sure that _prepare data for color calibration_ is unchecked in _white balance_.

If the warning says that white balance is _not prepared for color calibration's illuminant_, check _prepare data for color calibration_.

See [this blog post](https://www.darktable.org/2026/12/meet-new-wb-workflow/) for how the two modules work together and which approach suits which situation.

### <a name="faq-save"></a>How do I save my changes?<a href="#faq-save" class="anchor" title="Link to this FAQ entry">¶</a>
You don't have to. Everything you do is immediately saved. You can just quit darktable and go on editing later. Once you are done you have to *export* your final image using the export module.

### <a name="faq-scene-referred"></a>I keep seeing the terms display-referred and scene-referred. What do they mean?<a href="#faq-scene-referred" class="anchor" title="Link to this FAQ entry">¶</a>
The manual has [a short explanation](https://docs.darktable.org/usermanual/stable/en/overview/workflow/process/#scene-referred-workflow-a-new-approach).

[This article](https://pixls.us/articles/darktable-3-rgb-or-lab-which-modules-help/) explains them in more detail and the reasons behind darktable moving to a scene-referred workflow. Note that it was written for darktable 3.0, so some of the specific recommendations for which modules to use are no longer relevant.

Elle Stone has an article [here](https://ninedegreesbelow.com/photography/display-referred-scene-referred.html) that explains them in a more general way.

### <a name="faq-docs"></a>This confuses me. Is there a manual?<a href="#faq-docs" class="anchor" title="Link to this FAQ entry">¶</a>
Yes, [here](https://docs.darktable.org/usermanual/stable/en/). You might also want to read through the [blog section](/blog/) of this website.

### <a name="faq-forums"></a>I have read the manual and I'm still confused. Where can I get more help?<a href="#faq-forums" class="anchor" title="Link to this FAQ entry">¶</a>
The best place is the [Pixls.us discussion forum](https://discuss.pixls.us/). There you can get help with both editing and technical issues. It is also a good place to get help with other open-source graphics software.

There are also a number of video tutorials. You can find a list of some of them at the bottom of the [resources page](/resources/).

## <a name="faq-general"></a>General<a href="#faq-general" class="anchor" title="Link to this FAQ section">¶</a>

### <a name="faq-spelling"></a>So, I have seen a bunch of different ways to spell *darktable*. Which one is right?<a href="#faq-spelling" class="anchor" title="Link to this FAQ entry">¶</a>
There is only one way, and that is "darktable". All lower case, in one word, except when starting a sentence.

### <a name="faq-contact"></a>What's the best way to contact the developers/report bugs?<a href="#faq-contact" class="anchor" title="Link to this FAQ entry">¶</a>
For issues/bugs, please use [GitHub Issues](https://github.com/darktable-org/darktable/issues). For more general help and discussion there's the [discuss.pixls.us](https://discuss.pixls.us/) forum. For fast discussions and short questions it's best to visit us in one of the IRC or Matrix channels, which are listed on the [contact page](/contact/).

### <a name="faq-log"></a>How do I create a log for a bug report?<a href="#faq-log" class="anchor" title="Link to this FAQ entry">¶</a>
You can generate a log by starting darktable from a terminal with the appropriate option. `-d common` covers most cases; for performance issues, add `-d perf` as well (`-d common -d perf`). See the manual for all [logging options](https://docs.darktable.org/usermanual/stable/en/special-topics/program-invocation/darktable/) and for [general instructions](https://docs.darktable.org/usermanual/stable/en/special-topics/program-invocation/invocation-per-os/) on running darktable from a terminal. Close darktable before running the command.

To make the log as useful as possible:

* **Keep it short and reproducible.** Find the shortest sequence of actions that reproduces the issue, then start darktable, do only what is needed to trigger the problem, and close it. When providing the log, list the steps one by one, starting from launching darktable, so that others can repeat them.
* **Describe exactly when the problem occurs**, e.g. "the image turns black as soon as I enable the module *diffuse or sharpen*, about one minute after starting". This helps to match the problem to the corresponding lines in the log.

Note: The log can contain file and folder names, so check it for private information before sharing it publicly.


#### Detailed instructions per OS:

**Linux and macOS** 

These commands create a log file named `darktable-log.txt` in your home directory using the `-d common` logging set. Running a command again overwrites the previous log.

* Linux, distribution package or snap: `darktable -d common > ~/darktable-log.txt 2>&1`
* Linux, Flatpak: `flatpak run org.darktable.Darktable -d common > ~/darktable-log.txt 2>&1`
* Linux, AppImage: open a terminal in the folder containing the AppImage and run `./Darktable-<version>-x86_64.AppImage -d common > ~/darktable-log.txt 2>&1` (adjust to match your AppImages filename)
* macOS: `/Applications/darktable.app/Contents/MacOS/darktable -d common > ~/darktable-log.txt 2>&1`

<a name="faq-windows-logs"></a>**Windows:** 

Open the Command Prompt (cmd) and run:

`"%ProgramFiles%\darktable\bin\darktable.exe" -d common`

The log is automatically written to 

`%USERPROFILE%\Documents\Darktable\darktable-log.txt` 

You can paste this path into the address bar of File Explorer to open it directly. 

Each session is appended to this file, so delete or rename the old one first to get a log that only contains the problem in question.


### <a name="faq-multiple-computers"></a>How can I use darktable on multiple computers?<a href="#faq-multiple-computers" class="anchor" title="Link to this FAQ entry">¶</a>
There is no built-in support for sharing darktable's database and settings across multiple computers. Some possible setups on how to use darktable on multiple computers are available in the [manual](https://docs.darktable.org/usermanual/stable/en/special-topics/multiple-computers/).

### <a name="faq-deprecated-module"></a>My favourite module has been removed from darktable. What happened and can I get it back?<a href="#faq-deprecated-module" class="anchor" title="Link to this FAQ entry">¶</a>
Occasionally an old module may be deprecated and become unavailable for new edits. However, this only happens if there are quality or technical issues with that module and a suitable replacement is available. They still work in old edits, but can't be added to new ones. 

See [the manual](https://docs.darktable.org/usermanual/stable/en/darkroom/processing-modules/deprecated/) for details and a workaround. But there are good reasons for why modules are deprecated, so you're encouraged to use the replacements instead.

### <a name="faq-sigill"></a>darktable crashes with SIGILL. What's up?<a href="#faq-sigill" class="anchor" title="Link to this FAQ entry">¶</a>
Due to the large number of mathematically intense operations which the Image Operators (IOPs) perform, the minimum requirement for an x86 CPU to run darktable is one which supports SSE2. If your CPU does not support SSE2 more than twenty years after the feature's introduction, then it really is time to upgrade. Please see [the Wikipedia page](https://en.wikipedia.org/wiki/SSE2) for more details on SSE2-capable CPUs.

### <a name="faq-tethering"></a>I attached and turned on my camera, but it doesn't show up in darktable, what's wrong?<a href="#faq-tethering" class="anchor" title="Link to this FAQ entry">¶</a>
If the camera in question is supported by `libgphoto2`, then the most likely cause is that some other process is blocking the device.

If you're using **Linux**, check that your desktop environment hasn't auto-mounted it.

On **macOS**, a system process called `ptpcamerad` (`PTPCamera` on older versions) may claim the camera before darktable can. Quit all other apps that may access the camera, such as Photos, Preview or the camera manufacturer's software, and reconnect the camera. If that doesn't help, try restarting your Mac.

If the camera is still blocked, you can try the following workaround, which has [worked for some users](https://discuss.pixls.us/t/how-to-tethering-on-macos-15-x/49673). Run this command in the Terminal and leave it running while you use the camera in darktable. It has to run continuously because macOS restarts the process whenever it is stopped. Press Ctrl+C to end it.

```
    while true; do killall -9 ptpcamerad 2>/dev/null; sleep 1; done
```

On **Windows** the situation is a little more complicated. libgphoto2 doesn't work with the default Windows drivers used for connecting them via USB. For tethering to work (in general for libgphoto2 and libusb to work):

* Use [this program](http://zadig.akeo.ie/) to install USB driver on Windows for your camera
* Follow [the description](https://github.com/pbatard/libwdi/wiki/Zadig).
* When you run it, replace the current Windows camera driver with WinUSB driver.
* Start darktable after replacing the driver.

In rare cases that might break other software accessing the camera though! If you experience this, you can roll back, and remove the WinUSB driver following [this description](https://github.com/pbatard/libwdi/wiki/FAQ#Help_Zadig_replaced_the_driver_for_the_wrong_device_How_do_I_restore_it) – but then your camera won't work with darktable.

### <a name="faq-external-deps"></a>So, darktable uses gphoto2 for tethering. Are there any more third-party projects influencing what works in darktable?<a href="#faq-external-deps" class="anchor" title="Link to this FAQ entry">¶</a>
Yes, there are two libraries we heavily rely on:

* **exiv2** is used for reading metadata from image files. If something isn't shown correctly in the [image information](https://docs.darktable.org/usermanual/stable/en/module-reference/utility-modules/shared/image-information/) panel on the left side then please check with the command line tool `exiv2` and report any problems upstream on [their bug tracker](https://github.com/Exiv2/exiv2/issues) – there isn't much we can do to fix those things ourselves.

* **lensfun** provides correction data for many lenses. If your camera or lens is missing or wrongly detected, see [the manual](https://docs.darktable.org/usermanual/stable/en/module-reference/processing-modules/lens-correction/#lensfun-correction-data).

### <a name="faq-translation-missing"></a>Why is darktable not available in my language?<a href="#faq-translation-missing" class="anchor" title="Link to this FAQ entry">¶</a>
darktable's user interface is translated by volunteers. To avoid shipping a half-translated interface, a translation is only included in a release if it is complete enough (see the [translators' guide](https://github.com/darktable-org/darktable/blob/master/doc/TRANSLATORS.md)). Every release adds and changes a lot of strings, so a translation that was included in an earlier version can fall below that threshold and be left out of a release.

The best way to get your language back is to help translate it. The [translators' guide](https://github.com/darktable-org/darktable/blob/master/doc/TRANSLATORS.md) explains how to get started.

If you don't mind some untranslated strings, you can also install an incomplete translation yourself:

1. Download the translation for your language (`<lang>.po`, e.g. `es.po` for Spanish) from the [po folder](https://github.com/darktable-org/darktable/tree/master/po) of the darktable repository.
2. Compile it into a `.mo` file: open it in e.g. [Poedit](https://poedit.net/) and save it (**File > Save**), which creates `<lang>.mo` next to the `.po` file. Alternatively, on the command line: `msgfmt -o darktable.mo <lang>.po`
3. Rename the file to `darktable.mo` and copy it into the `locale` folder of your darktable installation, under `<lang>/LC_MESSAGES/` (create the folders if it doesn't exist):
    * **Windows:** `%ProgramFiles%\darktable\share\locale\<lang>\LC_MESSAGES\`
    * **macOS:** `/Applications/darktable.app/Contents/Resources/share/locale/<lang>/LC_MESSAGES/`
    * **Linux:** `<install-prefix>/share/locale/<lang>/LC_MESSAGES/`, e.g. `/usr/share/locale/...` or `/opt/darktable/share/locale/...`
4. Start darktable and select your language in the preferences.

Note that the file may be removed or overwritten when you update darktable, so you might have to repeat these steps after an update.

The Flatpak and AppImage versions can't be modified this way, because their installation folder is read-only. Instead, put the `<lang>/LC_MESSAGES/darktable.mo` folder structure into a folder of your choice and tell darktable to look there with the `--localedir` option:

For example, with the file at `~/.darktable-locale/<lang>/LC_MESSAGES/darktable.mo`, start darktable with:

* **Flatpak:** `flatpak run org.darktable.Darktable --localedir ~/.darktable-locale`
* **AppImage:** `./darktable-<version>.AppImage --localedir ~/.darktable-locale`

## <a name="faq-linux"></a>Linux<a href="#faq-linux" class="anchor" title="Link to this FAQ section">¶</a>

### <a name="faq-red-borders"></a>After updating my system I suddenly see red borders and giant buttons everywhere!<a href="#faq-red-borders" class="anchor" title="Link to this FAQ entry">¶</a>
darktable uses GTK3 to create its GUI. We make heavy use of styling to change the look to what you are used to. Unfortunately there were several incompatible changes in the past with how GTK3 handles that. As a result darktable needs to be compiled for the same version of the library as what it's being used with later. Otherwise you risk GTK3 not supporting the stylesheet darktable uses. When you see those red borders that's exactly what's happening.

* If you compiled darktable yourself make sure to remove both the installed files as well as your build/ folder before re-compiling.
* If you use your system's official darktable package you should file a bug report against the distribution and ask them to build a new package.

## <a name="faq-flatpak"></a>Flatpak<a href="#faq-flatpak" class="anchor" title="Link to this FAQ section">¶</a>

### <a name="faq-flatpak-locations"></a>Where are the darktable files in flatpak?<a href="#faq-flatpak-locations" class="anchor" title="Link to this FAQ entry">¶</a>

In `~/.var/app/org.darktable.Darktable`. 

The configuration and cache directories are listed [in the manual](https://docs.darktable.org/usermanual/stable/en/preferences-settings/config-directory/).

### <a name="faq-flatpak-terminal"></a>How do I start darktable from terminal?<a href="#faq-flatpak-terminal" class="anchor" title="Link to this FAQ entry">¶</a>

Use `flatpak run org.darktable.Darktable` and append any options, e.g. `-d perf`. See [the manual](https://docs.darktable.org/usermanual/stable/en/special-topics/program-invocation/invocation-per-os/) for other programs such as `darktable-cltest`.

### <a name="faq-flatpak-ai"></a>Does the Flatpak support darktable's AI features?<a href="#faq-flatpak-ai" class="anchor" title="Link to this FAQ entry">¶</a>
Yes, as of November 2026 the Flatpak release of darktable does include darktable's AI features. 

## <a name="faq-windows"></a>Windows<a href="#faq-windows" class="anchor" title="Link to this FAQ section">¶</a>

darktable is developed for Linux, but it was ported to build on Windows. The [MSYS2](https://www.msys2.org/) UCRT environment is used to compile the program. Nightly builds are performed on GitHub to ensure the program builds under Windows against the current master code. If you experience problems, please check the next few known issues below specific to the Windows port. If you don't find your answer or believe that you have found a new bug, please report it through our [bug tracking](https://github.com/darktable-org/darktable/issues) system.

### <a name="faq-windows-smart-screen"></a>An error message prevents darktable from installing or starting on Windows<a href="#faq-windows-smart-screen" class="anchor" title="Link to this FAQ entry">¶</a>

Windows may show an error message preventing you from installing or running darktable. Depending on the error message this may be due to either SmartScreen or Smart App Control. This is because our Windows builds aren't currently signed with a trusted code-signing certificate.

* If it says "Windows protected your PC", this is SmartScreen. Click "More info", then "Run anyway".
* If it says "Part of this app has been blocked", that it can't verify the signature of a .dll, or that one or more .dll files contain an error, this is Smart App Control. You can turn it off under Settings > Privacy & security > Windows Security > App & browser control > Smart App Control settings.

More information here:

* [GitHub issue #22032](https://github.com/darktable-org/darktable/issues/22032)
* [Smart App Control FAQ](https://support.microsoft.com/en-us/windows/smart-app-control-frequently-asked-questions-285ea03d-fa88-4d56-882e-6698afdb7003)

### <a name="faq-windows-issues"></a>Other known Windows issues<a href="#faq-windows-issues" class="anchor" title="Link to this FAQ entry">¶</a>

* OpenCL will speed up the processing in darktable. Sometimes Windows 11 preinstalls an OpenCL Compatibility app and it causes faults in darktable. Uninstall the OpenCL Compatibility from Windows or start darktable using:  `darktable --disable-opencl`

* Windows 11 Pro security blocks installs. To resolve, go to Windows Security > App & browser control > Exploit Protection Settings > Force Randomization and set the Force Randomization for images (Mandatory ASLR) to "Off", and reboot Windows.

### <a name="faq-windows-locations"></a>Install file locations<a href="#faq-windows-locations" class="anchor" title="Link to this FAQ entry">¶</a>

The install of darktable creates the following folders:

* Program files: `%ProgramFiles%\darktable\`
* Configuration (darktablerc), databases, backups, styles: `%LOCALAPPDATA%\darktable\`

See [the manual](https://docs.darktable.org/usermanual/stable/en/preferences-settings/config-directory/) for more information on the configuration directory. 

### <a name="faq-windows-opencl"></a>How does the OpenCL support in darktable work on Windows?<a href="#faq-windows-opencl" class="anchor" title="Link to this FAQ entry">¶</a>
The Windows port of darktable fully supports OpenCL with all the performance benefits, assuming you have a GPU with appropriate OpenCL drivers installed. Popular NVIDIA and AMD GPUs are working fine, but please note that in some cases the default drivers which are installed/updated by Windows Update do not necessarily contain the OpenCL driver. The best solution is typically to install the driver directly from the GPU manufacturers (like [NVIDIA drivers](http://www.nvidia.com/Download/index.aspx?lang=en-us) or [AMD drivers](http://support.amd.com/en-us/download)), and check the OpenCL support in the driver first.

* You can always run an OpenCL test by launching `%ProgramFiles%\darktable\bin\darktable-cltest.exe` from a command line window, this will give you detailed information on your current OpenCL status.

### <a name="faq-windows-print"></a>I cannot see the Print module in the Windows version. How can I print my images?<a href="#faq-windows-print" class="anchor" title="Link to this FAQ entry">¶</a>
Printing on Windows was introduced in darktable 5.8. Versions prior to 5.8 do not support printing on Windows. 

### <a name="faq-windows-config"></a>I read in the manual about changing some configuration setting, which supposed to be located in the user config directory. Where is the config file in the Windows version?<a href="#faq-windows-config" class="anchor" title="Link to this FAQ entry">¶</a>
The configuration file of darktable is located at `%LOCALAPPDATA%\darktable\darktablerc`. Close darktable before you edit it, as your changes may otherwise be overwritten. Any text editor will do, including Notepad.

### <a name="faq-windows-language"></a>I have started darktable and its user interface is Finnish/Italian/Urdu/etc. How can I change the language of the user interface to English?<a href="#faq-windows-language" class="anchor" title="Link to this FAQ entry">¶</a>
By default darktable uses your operating system's language and if a localization is available in that language it will start using that localization for the user interface. You can override that and switch to an English user interface in multiple ways:

* You can change the _interface language_ in [preferences > general](https://docs.darktable.org/usermanual/stable/en/preferences-settings/general/) and restart darktable. If you can't find the setting because you don't understand the current language, start darktable once with `darktable --conf ui_last/gui_language=C` and then select English in the preferences.
* You can launch darktable using the command line `darktable --conf ui_last/gui_language=C`
* You can change the darktable shortcut in the Start Menu and append `--conf ui_last/gui_language=C` to the Target field
* You can change this setting in the configuration file itself. Open with an editor the configuration file of darktable `%LOCALAPPDATA%\darktable\darktablerc`, find the line `ui_last/gui_language=` and modify it to `ui_last/gui_language=C`. Please use a text editor which can handle Unix line endings, like Notepad++ or similar

### <a name="faq-windows-unicode"></a>I export my image with a filename which contains some non-English characters, and it's not working perfectly, what can I do?<a href="#faq-windows-unicode" class="anchor" title="Link to this FAQ entry">¶</a>
Windows handles path names very differently than Unix-like systems. One of the biggest challenges of porting to Windows was making sure that path and file name handling works both on original Unix-like operating systems and also on Windows. While we have tested the Windows port with various Unicode path and file names, it still can happen that it won't work in all cases, mostly due to external libraries used by darktable. In such cases you can fall back using plain ASCII characters in path and file names, but please also file a [bug report](https://github.com/darktable-org/darktable/issues).

### <a name="faq-windows-bugs"></a>I was working with darktable and it suddenly just crashed! What should I do?<a href="#faq-windows-bugs" class="anchor" title="Link to this FAQ entry">¶</a>
Don't panic, sometimes it happens. If you can reproduce the crash, please file a [bug report](https://github.com/darktable-org/darktable/issues), and send the so called "backtrace" file as well. You can find the location of this backtrace file in the folder where the crash dialog indicates. A [log of the crash](#faq-log) can also help to find the cause.

### <a name="faq-windows-terminal"></a>I have started Darktable and a terminal window appeared alongside the program. How do I get rid of it?<a href="#faq-windows-terminal" class="anchor" title="Link to this FAQ entry">¶</a>
This is a known problem on versions of Windows too old to support the standards targeted by Darktable. But don't worry: everything will still work fine, and there is a workaround to hide the window: Start the program through a hidden PowerShell terminal. 

Caveat: This fix will *not* apply when launching from the *right-click menu* of a file or folder, nor from other applications like GIMP.

To apply the workaround you have to edit the program's shortcuts, which are used to start Darktable. 

1. Find the locations of darktable's shortcuts:
    * By default they are in the start menu and (if enabled during setup) on the desktop.
    * The Start Menu entry can be found by searching for darktable in the Start Menu, right-clicking the entry, and selecting *Explore*. Common locations are:
        * `%ProgramData%\Microsoft\Windows\Start Menu\Programs\darktable`
        * `%AppData%\Microsoft\Windows\Start Menu\Programs\darktable`
3. Edit the shortcut: 
    * Choose a shortcut to edit. Right-click on it, select *Properties*, and in the new window edit the value of *Target* by copying and pasting the following:
    * Add at the beginning: `%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe -WindowStyle Hidden -command "& '`
    * Add at the end: `' *>&1"`
    * If you installed for all users and to the default location the complete line look like this: `%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe -WindowStyle Hidden -command "& 'C:\Program Files\darktable\bin\darktable.exe' *>&1"`
    * Only if you had installed it in a custom location, and only if there are apostrophes (**'**) in that location's path that's already present in the *Target* field: edit the path, ignoring the new additions, doubling each of the apostrophes (**''**). If you're unsure, it likely means that you can ignore this step.
    * Click *Apply* and close the *Properties* window.
    * This may change the shortcuts icon to the powershell icon. To change this right-click the shortcut once more, click _Change Icon..._, in the opening window choose _browse_ to navigate to darktable's install-location, enter the subfolder "bin" and choose _darktable.exe_ as source of the icon. 
4. To ensure your custom shortcut persists when updating to a new version *rename* the shortcut to something else (for example, "Darktable Launcher"). 
5. Replace all other shortcuts with the modified one. After testing it, you can safely delete the old ones. To replace the Quick Launch shortcut, drag one of the others onto the bar.

After this, simply start Darktable from the new shortcuts from now on. When updating to a new version, to avoid confusion, check the option "*Don't create a Start Menu folder*" which will stop it from recreating the simpler shortcuts on top of yours.

## <a name="faq-mac"></a>Mac<a href="#faq-mac" class="anchor" title="Link to this FAQ entry">¶</a>

darktable is developed for Linux, but it was ported to build on Mac. If you experience problems, please check the next few known issues below specific to the Mac port. If you don't find your answer or believe that you have found a new bug, please report it through our [bug tracking](https://github.com/darktable-org/darktable/issues) system.

### <a name="faq-mac-intel"></a>Why is there no official release for Intel Macs?<a href="#faq-mac-intel" class="anchor" title="Link to this FAQ entry">¶</a>

[Homebrew](https://brew.sh/), which is used to build darktable for Mac through our GitHub actions, has [discontinued support](https://brew.sh/2026/09/13/homebrew-7.0.0/) for Intel Macs, so there are no current releases for Intel Macs. The last version released for Intel Macs was [5.6.1](https://github.com/darktable-org/darktable/releases/tag/release-5.6.1). Community-built versions for Intel Macs are often available on the [forum](https://discuss.pixls.us/c/software/darktable/19). Please note that these builds are unofficial and not supported by the darktable project.

### <a name="faq-mac-security"></a>macOS says that darktable can't be opened or is damaged<a href="#faq-mac-security" class="anchor" title="Link to this FAQ entry">¶</a>

This doesn't mean that your download is broken. macOS blocks darktable because our builds aren't notarized by Apple. The [install page](https://www.darktable.org/install/#macos) explains how to allow darktable to run, depending on the error message.

