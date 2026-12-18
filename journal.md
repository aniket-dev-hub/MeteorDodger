### Session 1 - December 17
I was blindly looking at the screen of the Godot IDE, thinking whether what to make, but then came an idea, to make a game of dodging meteors. Now...what shall it include?...a spaceship (the player)...meteors...and a space like background...then what....I started scrolling through the `GDScripts guides` and started deciding what functions will I be requiring in this game.

I segmentized the game into three parts and made individual motion and action decisions for all three parts....which were:
1. the player - moving through x-axis
2. the meteor - showered through y-axis
3. the background - the static space background

This helped me learn a lot about creating logics and developing games by myself without relying entirely on AI generated codes...

## player.gd
created player.gd to work on the motion of the player.....started with simple keyboard controlled player movement with built-in object and shapes of Godot....like the `ColorRect`, or `Sprite2D`. I played with value and changed functions' parameters to see what happens to my player's motion or size.

## node_2d.tscn to game.tscn
Meanwhile I was also looking at gdscript guides...and altering my codes...also saw how a game directory should be organized...so i renamed the scene as `game.tscn`. But something was off so I deleted everything and remade everything again properly like naming the scene as game.tscn including main game script (`game.gd`), `player` and `background` in it. I again started with `player.gd` which i attached to player gave it a `rectangular shape` and `cyan color` and a `size of 60x20 pixels` and positioned it at the bottom center of the screen

## meteor.gd
after finishing up with the player.gd initial code I set up the meteor motion and placeholder...meanwhile I was also setting up the `game.gd` and added up `preload function` with `meteor.tscn` scene which contained the `meteor.gd` script....


I altered the values and function many time.. most of the time went on reading and learning gdscript functions their work and applications, it's sequence in coding, etc.

## assets designing
until now i was using already made built-in `shapes` or `placeholders` or `sprite2d` of godot....but after completing the first playable version of the game, I thought of designing my own assets using `LibreSprite`. The screenshots of the game, it's directory history and assets are in the repo in folders named : `assets` & `screenshots`.

## bugs
1. `player.gd` was still extending 'ColorRect' after I changed Player to `Area2D`, so I changed it to `extends Area2D`.
2. used `.size` on 'Area2D' and got a parser error, so i replaced it with 'halfwidth = 33` for clamping.
3. meteors were invisible, cause I forgot to add `add_child(m)` after `instantiate()`.
4. got an error `Nonexistent function 'inGroup'` because I didn't noticed properly that is_in_group() is a built-in function
5. got game.tscn locked due to some issue caused by Onedrive so, changed it's director to another drive.

## Session 2 - Journal & Readme (18th December)
started writing the journal of the entire journey and finishing up the readme for other peers to play with the game and source code.
