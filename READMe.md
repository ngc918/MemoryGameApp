# Project 4 - Memory Game

Submitted by: Nicolas Gonzalez

Memory Game is an app that use multiple tiles with different amounts to choose from. The goal is to match the corresponding mathcing tiles and clear the board. If you manage to match the tiles, they will disappear and you will earn points. However, if you manage to mismatch any tiles you will lose out on points.

Time spent: 36 hours spent in total

## Required Features

The following **required** functionality is completed:

- [X] App loads to display a grid of cards initially placed face-down:
  - Upon launching the app, a grid of cards should be visible.
  - Cards are facedown to indicate the start of the game.
- [X] Users can tap cards to toggle their display between the back and the face: 
  - Tapping on a facedown card should flip it to reveal the front.
  - Tapping a second card that is not identical should flip both back down
- [X] When two matching cards are found, they both disappear from view:
  - Implement logic to check if two tapped cards match.
  - If they match, both cards should either disappear.
  - If they don't match, they should return to the facedown position.
- [X] User can reset the game and start a new game via a button:
  - Include a button that allows users to reset the game.
  - This button should shuffle the cards and reset any game-related state.
 
The following **optional** features are implemented:

- [X] User can select number of pairs to play with (at least 2 unique values like 2 and 4).
  * (Hint: user Picker)
- [X] App allows for user to scroll to see pairs out of view.
  * (Hint: Use a Scrollview)
- [X] Add any flavor you’d like to your UI with colored buttons or backgrounds, unique cards, etc. 
  * Enhance the visual appeal of the app with colored buttons, backgrounds, or unique card designs.
  * Consider using animations or transitions to make the user experience more engaging.

The following **additional** features are implemented:

- [ ] List anything else that you can get done to improve the app functionality!

## Video Walkthrough

<div>
    <a href="https://www.loom.com/share/2523775eb05e4b72af65f521ac8f2486">
    </a>
    <a href="https://www.loom.com/share/2523775eb05e4b72af65f521ac8f2486">
      <img style="max-width:300px;" src="https://cdn.loom.com/sessions/thumbnails/2523775eb05e4b72af65f521ac8f2486-ce3fea3a0dc8cbbc-full-play.gif#t=0.1">
    </a>
  </div>

## Notes

Describe any challenges encountered while building the app.
- Was running into issues using actual images during this project which I couldn't figure out, so used emoticons instead
- Loading different card quantity options
- Flipping animations on the cards

## License

    Copyright 2025 Nicolas Gonzalez

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

        http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
