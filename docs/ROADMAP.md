# Development Roadmap

This is a 'to do list' of features which are incomplete, in the works, or otherwise on my radar to add in the future. 

## Desired Features

Features which would improve the package

* RpgClocks, and circle/dot producers & fill-ins (i.e. for FitD skills): [#18](https://github.com/rpgtex/rpgtex/issues/18)
* Character sheet interface/class
* Encounter tables / random tables / dice tables: [#17](https://github.com/rpgtex/rpgtex/issues/17)
* Image pages with text wrapped around declared zones, and background/foreground layers: [#19](https://github.com/rpgtex/rpgtex/issues/19)
* A rpgdeck-maker, which automatically assembles card files into a deck meeting some criteria (`rpgdeck` can already gather `rpgcard` documents; the automatic selection is still to do)
* Translation & localisation: [#16](https://github.com/rpgtex/rpgtex/issues/16). The framework and the core strings are done; the dnd and scifi themes still have hard-coded text (the dnd legendary and mythic text is held in the older `\rpgstring...` commands), and languages in non-Latin alphabets need the font loading to be separated from the styling: [#22](https://github.com/rpgtex/rpgtex/issues/22)

## Internal Mechanics

Features which would improve the developer experience, but would not affect the user interface

* Optional, deferred: remove the old commercial fonts from the git history with `git filter-repo`
