#!/bin/bash
#command  option      pathToPlistFile             Key       Value
#Unless you specific defaults write create a value as a string.
defaults write ~/Desktop/com.coffee.demo9.plist comPany HuyaCraftCoffee

#command  option      pathToPlistFile           Key  dataType Value
defaults write ~/Desktop/com.coffee.demo9.plist cup -integer "12"

#command  option      pathToPlistFile           Key  dataType Value
defaults write ~/Desktop/com.coffee.demo9.plist drink -boolean "yes"

#command  option      pathToPlistFile           Key  dataType   Value
defaults write ~/Desktop/com.coffee.demo9.plist roast -string "morning blend"

#command  option      pathToPlistFile           Key  dataType Value
defaults write ~/Desktop/com.coffee.demo9.plist roast -string "morning blend"
#command  option      pathToPlistFile           Key  array   Value     Value     Value
defaults write ~/Desktop/com.coffee.demo9.plist food -array "Muffin" "Brownie" "Pop Tart"


#command  option      pathToPlistFile           Key    array   Value     Value     Value
defaults write ~/Desktop/com.coffee.demo9.plist tables -array -string "Wood" -integer "10" -boolean "yes"

defaults read ~/Desktop/com.coffee.demo9.plist