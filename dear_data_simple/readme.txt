This is a project for the Creative Code module.

This repository will be filled after the Creative Code module.  

A Processing sketch that shows eight weeks of my activity log (13 Oct - 8 Dec 2026) as a grid of flowers.

 How to read it
- Each flower is one day and each petal is one hour.
- Petal colour is the activity: studying, programming, entertainment or gaming.
- Rings with a letter are days with 0 hours: F = at a friend's place, V = vacation, S = sick.
- The dots under a flower are mood words from my log, one dot per word, each mood with its own colour.
- A square means I was at university, a riangle means I was at home.
- A grey x means no data was taken that day 

Data
`data/Using-my-computer.csv` is my activity log, read exactly as I wrote it. It has 45 logged days.
Where a day has two activities, the hours are shared between them evenly.

Classes
- `Petal` is one object per hour.
- `Day` is one object per day and owns its petals.

Run it
Open `dear_data_simple.pde` in Processing (the folder must keep its name and the `data` folder) and press Run.
The picture is saved as `dear_data_simple.png`.