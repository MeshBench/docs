# Arrange the window your way

Give the map more room, put panels where you look for them, use a second screen,
and keep the whole arrangement under a name.

**You need** any network open, in **Full**. It takes about five minutes.

## 1. Make room

Drag the edge of the side panel, or of the panel under the map. Double-click an
edge to put it back to where it starts.

Text size is in the **View** menu.

## 2. Put panels where you like

1. Choose **Window**, then **Dock panels anywhere**.
2. Drag a panel by its tab. Where it will land is shown in blue.
3. Drop it on an edge of the window for a place of its own, or on another panel
   to share its tabs.

![Nodes dragged onto the panel at the right, which is shown in blue](images/tut-windows-dock.png)

Each mode, such as **Build** or **Run**, has an arrangement of its own.
**Window**, **Reset this workspace** puts the one in front back.

## 3. Keep it by name

Choose **Window**, **Arrangements**, **Keep this one…**, and give it a name. It
holds what is open and where, the sizes, the text size, and the windows beside
the main one.

To go back to it, choose its name from the same menu. **Manage…** has the button
that forgets one.

## 4. Use a second screen

Choose **Window**, **Map in its own window**, and move it to the other screen.
Pick a node in either window and it is picked in both.

![Ridgeback picked in the main window, and ringed on the map in the window beside it](images/tut-windows-two.png)

A panel, a node or a tab under the map opens the same way: press **≡** beside
its tabs and choose **Open in its own window**.

## 5. Choose the colours

Choose **View**, **Theme and colours…**. **Theme** changes the window, and
**Accent colour** the values that can be changed and whatever is chosen. The map
and the logo keep their colours.

![Settings, Interface, in the Light theme](images/tut-windows-light.png)

## If it goes wrong

| What you see | Do this |
|---|---|
| A panel has gone | **Window**, **Reset this workspace** |
| An extra window is behind another | **Gather windows** in Settings, Interface |
| A window opens in a different place on Linux | on a Wayland desktop, the desktop decides where windows go. They come back at their size |

## Next

- [Panels and windows](meshbench-3.html#panels-and-windows) has the detail.
- [Settings](settings.html) has every theme.

From a script: `view.save`, `view.load`, `view.list`, `view.delete`,
`panel.pop_out`, `node.window`.
