# Changelog

## 1.2.19

Reported by Check Myspeed. Thank you.

- Fix: right-clicking a targeted or focused NPC offered "Invite to guild". Tabard's menu entries now only appear for players.

## 1.2.18

Asked for by Lithimis on CurseForge. Thank you.

- The Members, Former and Bans lists sort by up to three columns. Click a header to sort by it as before; shift-click another to add it as the second sort, and one more as the third. Shift-click a column that is already in the sort to flip its direction. So rank, then highest level, then name is: click Rank, shift-click Level twice. Names break whatever ties are left. With more than one column in the sort, each shows 1, 2 or 3 beside its arrow.
- The Members list remembers its sort between sessions. Opening it from a class or level bar on the Overview still lists the highest levels first, and your own sort comes back when you pick another filter.
- The column headers have a tooltip that says how sorting works.
- Level and Raids are a little wider, Joined and Last online a little narrower, to make room for the number.

## 1.2.17

- The login card is taller. Level-ups take up to three lines, four names on each, so it names twelve before "and N more" (it named four and the line was cut short). It shows up to 14 lines before "and N more in the log" (8 before), and the lines have a little more room. A quiet login still gets a short card.

## 1.2.16

- Fix: nicknames disappeared. A nickname is kept on a person's main, and it was only looked for there, so it vanished from every character of theirs when another character became the main. One way that happened: after the realm's name changed, the empty ledger that was started grouped the characters of people who run Tabard again, sometimes under another main, and 1.2.15 kept that main when it joined the ledgers. Nothing was deleted; the nickname was still on the old main. It is now read from all of a person's characters, the one set or cleared last, so those nicknames are back and a change of main no longer loses them.
- Nicknames have been shared between officers since 1.2.0, but one set by an officer whose main for that person differs from yours only showed on that one character. It shows on all of them now.
- Fix: after picking a rank from Promote or Demote on the member card (or pressing Remove), the "Promote Name to Rank" button was drawn through the Promote, Demote, Remove and Ban buttons. Those are hidden while it shows, and it is as wide as the row so longer names fit.

## 1.2.15

- Fix: "Since your last visit" said "After your next login this lists what changed while you were away" (or that nothing had changed) when people had joined and left. Three causes:
  - Tabard files a guild's records under the guild and realm name, and on WoW Forever the realm's name changed (and now comes back empty). Each time, Tabard quietly started an empty ledger beside the old one: no history, no join dates, no last visit. The first roster read now recognises the older records as the same guild (same name, mostly the same people) and folds them into one ledger, and a later rename carries the ledger along. It prints one line when it does. The originals are kept in the saved file for 30 days.
  - The time of your last visit was written when you logged out, and on Forever the game no longer says which guild you are in by then, so it was only ever written on a /reload. It is now stamped with every roster read.
  - Someone who left while you were away was only recorded after two roster reads, and the second could come minutes after the login report had already said "nothing has changed". Tabard now asks for the second read ten seconds after the first, records the leave at once when the game's own log names it, and the login report and login card wait until that is done (40 seconds at most).
- Removed the setting "Offer an Invite button when someone outside the guild whispers you". The Invite bar no longer comes up on a whisper. `/tabard invite NAME`, "Invite to guild" in the right-click menu and the key binding still put it up.

## 1.2.14

More fixes found and written by Boothian (Never Lucky). Thank you.

- The Log now matches the game's guild log. Duplicate entries about an hour apart are gone, events are kept in time order (so "since your last visit" and the To-do stop missing things), and joins, invites and leaves are recorded for people who have already left, so the Former list fills in. An invite nobody accepted shows as a new "Invited" line.
- Leaves and removals are recorded the moment the game prints "has left the guild", not two roster reads later.
- Joins and leaves that happened while no officer was online take the game log's time, not the time you logged in, and are no longer logged twice.
- One-time repair: the first time you log in with this version, Tabard takes a backup, then sorts your saved ledger, removes the duplicates and fills in missing joins, invites and former members from what it remembers of the game log. It prints one line saying what it changed. `/tabard restore` undoes it. The backup replaces any backup you already had.
- Fix: chat announcements stayed off for the rest of the session after a failed import or roster read.
- Guild notes on the member card are read-only, with an "Edit in roster" button that opens the game's guild window. The game blocks addons from writing notes ("Tabard has been blocked from an action only available to the Blizzard UI"). The "Write the join date into" setting is gone for the same reason. The Tabard note and Nickname are unchanged.
- The Tools page's "Remove all" and "Promote all" buttons are gone; the game blocks them too. The Macro button stays, and its message now names the macro "Tabard".

## 1.2.13

Fixes found and written by Boothian (Never Lucky), reported on CurseForge and GitHub. Thank you.

- Fix: sharing between officers never sent anything on WoW Forever. The Overview said "Sync: queue 4, lockdown", "Ask officers" only made the queue longer, and everyone saw "Nobody else runs Tabard yet". Tabard was waiting on a game flag that says addon messages are restricted, and on Forever that flag is always on in the open world even though guild and whisper addon messages go through. The queue now waits only during a real chat lockdown or when a send itself is refused, and the status line shows "N dropped" if the game keeps refusing.
- Fix: "Add a ban" never asked for the reason and the card's Leave "Set" never saved. The second prompt opened while the first was still closing and was closed with it.
- Fix: the unit tooltip, the newcomer "grouped with a guildie" flag and the raid roster looked other players up by first name only, so they never matched the roster's "First Last" names.
- Fix: a lifted ban shared by another officer lost who lifted it.
- Fix: the first roster read after login no longer counts everyone who came or went while you were away as a character switch, which fed the alt suggestions false handoffs.
- Fix: opening the member card for the first time in combat raised the game's "blocked action" popup. It now says the card opens after combat, and opens it then.

## 1.2.12

- Fix: in 1.2.11 BugSack showed "AddOn 'Tabard' tried to call the protected function 'TabardUIInviteFrame:Hide()'". The Invite button (a secure button, so your click can send /ginvite) was anchored to the Invite bar, which made the bar itself protected, and the bar's 60-second auto-hide or its close button then failed in combat. The button now sits beside the bar as its own frame and follows the bar after a drag; the bar hides in combat again, and the button goes transparent until combat ends.

## 1.2.11

- Pick the trial rank by name (asked for on CurseForge). Settings has two new dropdowns, "Trial rank" and "Newcomer rank", listing your guild's ranks; before, the trial rank was a "rank index" number box at the bottom of the thresholds, and the newcomer rank (the one promotions are suggested out of) could not be set at all. Both default to the newest rank, as before. The number box is gone.

## 1.2.10

- Level-ups in the chat frame are a cheer now, not a record line. A gold star, "DING!", the level in white and a short tail ("Zev (main) hit level 22! onward!"), in a pink nothing else in Tabard uses, so a ding no longer looks like the teal "is online" line above it. Milestones get their own tails (10 "talents unlocked!", 40 "MOUNT TIME!", 60 "MAX LEVEL!"), other levels draw from a small pool. The history and the Overview keep the plain "reached level 22" wording.

- The stock shoutout and ding lines no longer name dungeons or make claims about where people are in the levelling curve ("SM time", "BRD time", "halfway in levels, not in xp"). Not every guild dungeon-grinds. The 20 line is now "GZ OLAND 20!! keep it rolling", 30 is "LETS GOOO OLAND 30!! big number", 50 is "HELL YEAH OLAND 50!! so close". Lines you wrote yourself are untouched. The Play tab's dungeons-by-level list stays; that is a finder, not a claim.

## 1.2.9

- An Invite button that works on WoW Forever. Typing `/ginvite` in chat is refused by the client whenever a chat addon such as Prat is loaded, and an addon may not invite by itself. Tabard now keeps one secure "Invite Name" button, like the card's Promote button: your click on it runs `/ginvite` as your own command. It comes up in a small bar near the top of the screen (drag it where you like) when someone who is not in the guild whispers you (off with the "Offer an Invite button..." checkbox in Settings), from `/tabard invite Name`, and from "Invite to guild" in the right-click menu on a player, a party member, a friend or a chat name. A key binding, "Invite the last whisperer to the guild" under Tabard in the game's key bindings, clicks it without the mouse. The bar hides itself after a minute or on the X; in combat the name waits until combat ends. A whisper from someone on the ban list says so on the bar.

## 1.2.8

- The login-mode dropdown in Settings no longer runs past the window: its choices read "Show the login card", "Open the window", "Open it if the to-do list has items", "Stay closed".
- Remove and Ban on the member card no longer overlap after Promote and Demote became rank lists.

## 1.2.7

- Smarter alt suggestions. A handoff (one character logs off, another logs on) now counts by how quick it was (a real character switch is under 45 seconds) and is shared out when several people logged on in the same window, so "four alts of the same person in one hour" stops happening. One handoff is never enough by itself; two are, and both directions add more. Two characters ever seen online at the same time are never suggested as alts (they are two players), and each character gets at most one suggestion at a time. Names count when the first name or the surname is the same, or the first five letters match; a four-letter match only adds to other evidence. The To-do says "Likely" or "Possibly" and shows the strongest six.
- A line at login: "Tabard 1.2.7 loaded. /tabard opens the window.", or "updated to 1.2.7 (from 1.2.6): ..." the first time after the CurseForge app updates it, like other addons print.
- The "since you were last here" line prints after a /reload too, and says "nothing has changed" when nothing has; the long report still only prints at a real login.
- The login card is back to normal size (1.2.6 made it 15% bigger); it keeps the extra width and eight lines.

## 1.2.6

- The login card is bigger: wider (560 instead of 400) so the lines stop being cut short, eight lines instead of six, and the whole card drawn 15% larger than the window.

## 1.2.5

- Promote, Demote and Remove on the member card work on WoW Forever. The game refused them before ("Tabard tried to call the protected function"): on this client an addon may not change ranks or membership by itself. Now Promote and Demote are lists of ranks, nearest first, and Remove is a button; picking one puts a single "Promote Zev Zev to Raider" button in their place, and that click, being your own, goes through. Cancel or opening another member clears it. A rank two away is two steps in the one click. Never to guild leader.

## 1.2.4

- A small login card instead of the whole window. A few seconds after you log in, a card the size of a tooltip lists what changed while you were away (the same lines as the Overview, each a link), how many to-do items are open, and an "Open Tabard" button. It only shows when there is something on it, and the whole window replaces it. It is the new default for "When I log in or reload" in Settings; "Open the window" is still there if you prefer it.
- Working down a list from the member card. When the Members list is filtered to "No main or alt set" and you sort someone from their card ("Make main", "Set...", "Add alt..."), the card moves on to the next person in the list, so the whole list can be done from the card.
- "Make all mains" on the Members page when "No main or alt set" is showing: everyone listed becomes a main of their own group in one go, after a confirmation. For when the list is long and most of them really are one-character members; the real alts can still be linked from their cards afterwards.
- Your own birthday, asked once. About twenty seconds after your first login with this version, Tabard asks when your birthday is (optional; leave it empty to skip, and it never asks again). It goes on your character and is shared with the other Tabard users in the guild like a birthday set on a card, so they know when it is. Their Tabard takes it only when your rank is one they trust.

## 1.2.3

- Overview tiles: the detail after the big number ("in Big Yikes", "186 of 198") stops short of the tile icon and is cut with "..." if it has to, instead of running underneath the icon.
- Member card: the second line ("Level 21 Hunter, Yiker") is centred under the name, as the name is, instead of starting at the portrait and sitting off to the left.

## 1.2.2

- The Members table has a Nickname column, next to the name, so nicknames show outside guild chat too. Click the header to sort by it; a member's alts show the main's nickname.

## 1.2.1

- Note changes get their own lines in "Since your last visit" on the Overview and in the login report ("Check Myspeed's note is now "alt of Zev""), instead of being counted among "other changes". The chat summary at login counts them too ("3 note changes").
- "Make main" on the member card works for a character that is not in any group yet: it starts a group with them as the main, so "not sorted into main or alt" stops counting them. Before, the button was greyed out with "not in a group".
- "Add alt..." on the card's Alts row (and "Add an alt..." in the right-click menu) picks one of the person's other characters from the member list and links it as their alt. Before, the only way was to open the alt's card and answer "Who is X's main?".
- The member card's second line ("Level 21 Hunter, Yiker") no longer hides behind the portrait circle.
- The help sentence in the Bans, Play, Export and To-do toolbars no longer gets cut off with "..." when the window is at its normal size. Each now shows a short line that fits, and hovering it shows the full explanation.

## 1.2.0

- Update notice. When a guildie running a newer Tabard says hello, you get one chat line ("Tabard 1.2.1 is available (you have 1.2.0; Jane runs the new one). Update it in the CurseForge app.") and the Overview's sharing block shows it until you update. Addons cannot update themselves on this client, so the line points at the CurseForge app. Earlier versions told each other they were "1.0.0" whatever the toc said; the version now comes from the toc.
- Login lines. "Jeefy Shock (main) is online (level 48 Mage, last on 2 days ago)." in your chat frame when a guild member logs in, in the same style as the level-up lines. Never for your own characters, and not for everyone already online when you log in. Settings > "Announce in chat when someone..." > "comes online" turns it off. When the "returns after a break" line applies, it takes over.
- Nicknames (asked for on CurseForge). The member card has a Nickname field, and `/tabard nick Check Myspeed = Checky` does the same (`= ` with nothing after it clears it). The nickname shows in guild chat after the person's name and after every alt of theirs, in place of the main's name: "[Ooh Woo (Checky)]: hi". It is also on tooltips, the login line and the Members search, is kept on their main, and is shared with the other officers like notes are.
- Right-click menus. Right-clicking a guild member in the game's guild roster, on their unit frame, in the friends list or on a chat name now has a Tabard section: "Open in Tabard" opens their member card, "Nickname..." sets the nickname. The entries only show for people in the ledger.
- Usage counts, so Tabard can grow toward what people actually use. Tabard counts how often you open the window (by hand or at login), which pages, how many member cards and which slash commands, and notes which features are on. Only counts and switches, never names, notes or chat. They go with the sharing hello to other Tabard users in your guild, nowhere else (an addon cannot reach the internet). `/tabard users` lists each one's version and what they use; `/tabard usage` shows your own line in a box to copy, for the Tabard thread on Discord or a CurseForge comment. Settings > Sharing and tooltips > "Share which Tabard pages I open..." turns the sharing off.

## 1.1.4

- The in-game logo (chat prefix, minimap button, window portrait, addon list) is the new gold Tabard mark, matching CurseForge.

## 1.1.3

- Promotion shoutouts read right: "MORUU IS A YIKER!! hell yeah" instead of "MORUU IS YIKER!!". The new `{a rank}` placeholder puts "a" or "an" before the rank ("a Raider", "an Officer"), and `{A RANK}` does the same in capitals.
- Eight promotion lines instead of three, among them "GZZZ MORUU!! officially an Officer <3" and "welcome to the Raider club Moruu :D". "welcome to {rank} {name}" is gone (it read like the rank was a place).
- New gold logo, easier to spot in the CurseForge app.

## 1.1.2

- Guild chat shoutouts sound like a guildie cheering now instead of a polite bot: "GZZZ AUREY 10!!", "AUREY 40!!! MOUNT TIME", "LOOK WHO'S BACK!! hi Aurey <3". The lines follow a read of real Forever guild chat: short, no full stops, capitals and stretched letters for the hype, the rest lowercase with a :D or <3. Every stock pool (milestones, other levels, promotions, welcome-backs) was rewritten.
- New placeholders `{NAME}` and `{RANK}` put the name or rank in capitals. The line editor lists them.
- The "how long it took" fact only shows up for a real stretch (five levels or more), so no more "9 to 10 in under a day". Facts go in brackets at the end: "AUREY 20!! (10 to 20 in 2 days)".
- Lines you wrote yourself are untouched; only the stock pools changed.

## 1.1.1

- Level shoutouts no longer call 30 "halfway" or 20 "a third of the way". XP per level keeps growing, so 30 is half the levels but far less than half the XP to 60 (by the classic XP table, XP halfway is around level 48). The new 30 line says exactly that: "halfway in levels, nowhere near it in xp".

## 1.1.0

- Overview: click a class in the Classes panel to see that class's level spread in the Levels panel, drawn in the class colour, with the highest-level player named ("highest 41: Turik"). Click the class again, or "all classes" beside the Levels title, to go back to the whole guild.
- Hovering a class shows how many are in the guild, their average level and the top five by level.
- Every level bar is now a button: it opens the Members list for that level range (and the picked class, if any), highest level first. The filter button shows what is applied ("Mage, 41-50"); choosing any filter from it clears that.

## 1.0.1

- Welcome whispers no longer add a sentence about the new member's class ("Rogues are handy for us..."). It read oddly to the people getting it. The stock lines now point people to guild chat for groups instead, and saved lines that still contain `{classbit}` get nothing in its place.

## 1.0.0

First public release.

- Overview launchpad with stat tiles, needs-attention list, coming up, class and level bars, sharing status.
- To-do tab: trials, leaves, bans, orphaned alts, whispered requests, promotions due, returning members.
- Log, Members, Former members, Bans, Tools (inactive, promotions, retention, recruiters), Export, Settings.
- Member card with dates, characters, officer file (leave, trial votes, strikes), notes, actions, history.
- Join line in chat with level and inviter, like Guild Roster Manager's.
- Welcome whispers and guild chat shoutouts, opt-in, with editable lines.
- Chat hints that show a main's name after an alt's name.
- Raid attendance, bench and loot tracking while in a raid group.
- Backup and restore, housekeeping of old events.
- Sharing between officers with rank trust, lockdown-aware queue.
- Backgrounds: plain grey with a faint guild emblem (default), stone, class art, something different each session, guild tabard, world map, current zone, parchment. Cropped not stretched, with a vignette. Picker in the title bar and `/tabard art next`.
- Opens at login or reload (configurable).
- "Since your last visit": a chat line at login, the lines themselves on the Overview, a divider in the Log.
- Import from Guild Roster Manager.
- Mains and alts: a member picker instead of typing, a right-click menu in the Members list, your own characters grouped automatically (and told to other Tabard users), and likely alts suggested on the To-do tab from log-off/log-on handoffs, shared name stems and notes. "(main)" or "(alt of X)" after names on event lines, and alt groups kept in step with Guild Roster Manager while it is installed.
- Login report: who joined, left, was promoted or demoted and who was removed while you were away, as chat lines after the summary.
- Your own invites are named the moment the join lands; other officers' invites come from the game's event log a few seconds later.
- Play tab: guildies online within 4 or 8 levels of you (or everyone), grouped by zone with yours first, dungeons for your level on top. Click a row to whisper, right-click for the member menu. The minimap tooltip shows the count.
- New members' first week: minutes online and whether anyone has talked to them (spoke in guild chat, was named in guild chat, grouped with you, whispered you), shared between officers. "(new)" after their name in chat, a "New this week" filter in Members, a line on the Overview, and a To-do item with a buddy suggestion when someone has been online half an hour and nobody has said hello.
- Welcome whispers go only to people who join while you are online, never after the fact.
- Minimap button through LibDBIcon (draggable, hideable, in the addon compartment), showing your guild emblem; the chat prefix shows the emblem too, falling back to the Tabard logo.
- Uses the current chat and raid-warning APIs of the Forever client, so it works without deprecation fallbacks.
