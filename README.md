# NotePages and what it is about
**NotePages** is a plugin written for the open source note taking software Xournal++ (further mentioned as x++). The plugin adds empty pages for note taking, **Before** or **After** every document page. It is primarily meant for lecture slides, where it enables the user to view their document in two-page-mode **PairedPages**, having either the left **Before** or right **After** page be the note page.

X++ was written with graphics tablets in mind, to enable the user to take handwritten notes.  
Learn more about x++ [here](https://xournalpp.github.io/).
# Installation
After you have copied the project, open the Terminal in the folder 'notepages_xournalpp_plugin' and run the following command:
```
sudo cp -r NotePages/ $(flatpak info --show-location com.github.xournalpp.xournalpp | xargs -I{} find {} -type d -name "plugins" -print)
```

This will copy the **NotePages** plugin folder into your x++ plugin directory, that is if you installed via the Software store and **flatpak**.
# How to enable and use
If the **NotePages** plugin folder is located in the plugin directory of your x++ installation, it will appear in the x++ app.

1. In the **menu bar** navigate to the tab ‘Plugin > Plugin Manager’. Locate the plugin **NotePages** and enable it.
<p align="center">
  <img align="center" width="580" height="131" alt="Plugin_in_PluginManager" src="https://github.com/user-attachments/assets/90e98412-922c-40e8-ba19-a818fd42f73e" />
</p>

2. Under the tab **Plugins** two actions will appear, **Add note pages before** and **Add note pages after**.
<p align="center">
  <img align="center" width="272" height="123" alt="Successfull_Plugin_activation" src="https://github.com/user-attachments/assets/33533620-1ea7-4aaa-ba9f-9767018d811f" />
</p>

## How does it look like in use?
Slides to be altered
<p align="center">
<img width="1507" height="947" alt="Slides_pre_plugin_manipulation" src="https://github.com/user-attachments/assets/f1ddb1c2-e3f8-4d4b-b142-df9bc34d08ac" />

</p>

1. **NotePages** added before
<p align="center">
  <img width="1507" height="947" alt="Slides_NotePages_before" src="https://github.com/user-attachments/assets/0450c3ba-4d17-4e6c-a920-748008180ce8" />
</p>

2. **NotePages** added after
<p align="center">
  <img width="1507" height="947" alt="Slides_NotePages_after" src="https://github.com/user-attachments/assets/6f724fea-4c22-459d-80e9-eb35915fcdd8" />
</p>

The slides being used for the demo are found [here](https://www.researchgate.net/publication/397572923_Cat_Behavior_Biology_Lecture) -Author Kristina Madarang Stahl; Johns Hopkins University
# License
The same license that x++ is using applies `GNU General Public License v2.0`.

# General Issues

## Zoom issues within the Xournall++ app
If your pages have unusual zooming. Your zoom is set to -30% or zoom to fit is activated but you still see 1/5 of your page.  
Go to `Edit>Preferences>Zoom`. Uncheck the automatic detection and mess with the values to calibrate your displays DPI.
## Filename looks messed up after plugin use
The plugin assumes that your filename does not contain the string `_copy` anywhere but on the end of the filename exmp.  `FILENAME_copy.xompp`.
When the plugin manipulates your lecture slides, it creates a copy of the original and alters the copied file instead. The programming logic appends the FILENAME by the string `_copy` and later appends a count onto any subsequent FILENAMES that already contain the string  `_copy`. For this it searches for `_copy` and removes everything after it to add the copy count.
## Plugin disappeared from the Xournal++ installation
Your software store will likely use flatpak. Flatpak updates replace the entire application folder and with that any manual changes. Navigate to the installation section above and repeat the steps.
## The installation script did not work
If your x++ was installed somewhere else or you use a different operating system, you can start x++ and navigate into the Plugin Manager. The avaliable plugins will display the directory they are stored in. Copy the NotePages folder into that location.
