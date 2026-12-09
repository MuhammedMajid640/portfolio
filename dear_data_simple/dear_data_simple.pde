//Dear Data 100 - Eight weeks of days
//Each flower is a day and each petal is an hour. 
//Press 's' to save the picture again.

ArrayList<Day> days = new ArrayList<Day>();
int[] monthStart = {0, 31, 61};   //day numbers of 1 Oct, 1 Nov and 1 Dec (1 Oct is day 0)
int startMonday = 11;   //Monday 12 Oct is the first square of the grid

String[] actNames = {"Studying", "Programming", "Entertainment", "Gaming", "Friend", "Vacation", "Sick"};
color[] actColours = {color(52, 104, 192), color(38, 164, 126), color(240, 140, 44), color(150, 70, 190),
                      color(228, 96, 150), color(244, 190, 40), color(110, 118, 132)};

String[] moodNames = {"Happy", "Fun", "Relaxed", "Chill", "Focused", "Productive", "Pressured",
                      "Confused", "Tired", "Exhausted", "Lazy", "Bad", "Terrible"};
color[] moodColours = {color(240, 190, 20), color(240, 110, 30), color(60, 170, 130), color(90, 190, 230),
                       color(30, 60, 150), color(50, 140, 50), color(130, 60, 170), color(225, 90, 170),
                       color(140, 140, 150), color(110, 70, 40), color(170, 160, 70), color(225, 60, 50),
                       color(120, 15, 30)};

//one Petal for each hour
class Petal {
  float angle;
  color col;

  Petal(String activity, float angle) {
    this.angle = angle;
    col = lookup(actNames, actColours, activity);
  }

  void display(float x, float y) {
    pushMatrix();
    translate(x, y);
    rotate(angle);
    fill(col, 200);
    stroke(60, 60);
    ellipse(0, -16, 14, 32);
    popMatrix();
  }
}

//one Day for each row of the data
class Day {
  int dayNumber, hours;
  String[] acts, moods;
  String place;
  ArrayList<Petal> petals = new ArrayList<Petal>();

  Day(int dayNumber, String[] acts, String[] moods, String place, int hours) {
    this.dayNumber = dayNumber;
    this.acts = acts;
    this.moods = moods;
    this.place = place;
    this.hours = hours;
    for (int h = 0; h < hours; h++) {
      petals.add(new Petal(acts[h % acts.length], map(h, 0, hours, 0, TWO_PI)));
    }
  }

  void display(float x, float y) {
    for (Petal p : petals) {
      p.display(x, y);
    }

    if (hours == 0) { //friend, vacation and sick days: a ring with a letter
      noFill();
      stroke(lookup(actNames, actColours, acts[0]));
      strokeWeight(3);
      ellipse(x, y, 30, 30);
      strokeWeight(1);
      fill(60);
      textAlign(CENTER, CENTER);
      textSize(14);
      text(acts[0].substring(0, 1), x, y - 2);
    } else { //yellow centre
      fill(255, 230, 120);
      stroke(60, 80);
      ellipse(x, y, 9, 9);
    }

    noStroke(); //one dot for each mood word
    for (int m = 0; m < moods.length; m++) {
      fill(lookup(moodNames, moodColours, moods[m]));
      ellipse(x - (moods.length - 1) * 5 + m * 10, y + 40, 8, 8);
    }

    noFill();
    stroke(60);
    if (place.startsWith("University")) {
      rect(x - 50, y - 50, 9, 9);  //square = university
    }
    for (String p : split(place, "/")) {
      if (p.equals("Home")) {
        triangle(x + 45, y - 41, x + 55, y - 41, x + 50, y - 51);  //triangle = home
      }
    }
  }
}

//finds the colour for a word, for example "Tired" in moodNames
color lookup(String[] names, color[] colours, String word) {
  for (int i = 0; i < names.length; i++) {
    if (names[i].equals(word)) {
      return colours[i];
    }
  }
  return color(0);
}

float cellX(int n) { return 165 + ((n - startMonday) % 7) * 130; }
float cellY(int n) { return 180 + ((n - startMonday) / 7) * 115; }

void setup() {
  size(1100, 1300);
  loadData();
  fillGaps();
  noLoop();
}

void loadData() {
  String[] lines = loadStrings("Using-my-computer.csv");
  int previous = -1;
  for (int i = 1; i < lines.length; i++) {  //line 0 is the header
    String[] t = trim(split(lines[i], ","));
    String mood = t[2], duration = t[3], place = t[4];
    if (t.length == 6) {   //two rows have a comma inside the mood
      mood = t[2] + "/" + t[3];
      duration = t[4];
      place = t[5];
    }
    mood = mood.replace("Focussed", "Focused");

    String[] date = split(t[0], "/");  //13/10/2026
    int dayNum = monthStart[int(date[1]) - 10] + int(date[0]) - 1;
    if (dayNum < previous) {
      dayNum += 30;    //the last rows (06/11 to 08/11) are December
    }
    previous = dayNum;

    int hours = int(duration.substring(0, 1)); // "3 hours" -> 3
    String activity = t[1];
    if (activity.startsWith("Staying")) {
      activity = "Friend";
    }
    days.add(new Day(dayNum, split(activity, "/"), split(mood, "/"), place, hours));
  }
}

//the days between two Friend days, or two Vacation days, are not in the file but I was
//at my friend's / on vacation the whole time, so they are added here
void fillGaps() {
  ArrayList<Day> all = new ArrayList<Day>();
  for (int i = 0; i < days.size(); i++) {
    Day today = days.get(i);
    all.add(today);
    if (i + 1 < days.size() && today.hours == 0 && today.acts[0].equals(days.get(i + 1).acts[0])) {
      for (int n = today.dayNumber + 1; n < days.get(i + 1).dayNumber; n++) {
        all.add(new Day(n, today.acts, today.moods, today.place, 0));
      }
    }
  }
  days = all;
}

boolean hasDay(int n) {
  for (Day d : days) {
    if (d.dayNumber == n) {
      return true;
    }
  }
  return false;
}

void draw() {
  background(250, 244, 232);
  fill(48, 42, 54);
  textAlign(LEFT, TOP);
  textSize(30);
  text("Eight weeks of days", 40, 24);
  int totalHours = 0;
  for (Day d : days) {
    totalHours += d.hours;
  }
  textSize(14);
  text(days.size() + " days, " + totalHours + " hours: every flower is a day, every petal is an hour", 40, 66);

  String[] weekdays = {"Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"};
  textAlign(CENTER, CENTER);
  textSize(13);
  for (int c = 0; c < 7; c++) {
    text(weekdays[c], 165 + c * 130, 108);
  }

  for (int n = startMonday; n <= 68; n++) {  //a cross where no data was taken
    if (!hasDay(n)) {
      stroke(120);
      strokeWeight(2);
      line(cellX(n) - 10, cellY(n) - 10, cellX(n) + 10, cellY(n) + 10);
      line(cellX(n) - 10, cellY(n) + 10, cellX(n) + 10, cellY(n) - 10);
      strokeWeight(1);
    }
  }
  for (Day d : days) {
    d.display(cellX(d.dayNumber), cellY(d.dayNumber));
  }

  drawLegend(40, 1170);
  save("dear_data_simple.png");
}

void drawLegend(float x, float y) {
  String[] labels = {"Studying", "Programming", "Entertainment", "Gaming", "Friend (F)", "Vacation (V)", "Sick (S)"};
  textAlign(LEFT, CENTER);
  textSize(13);
  for (int i = 0; i < labels.length; i++) {
    fill(actColours[i]);
    stroke(60, 60);
    ellipse(x + i * 145, y, 14, 14);
    fill(48, 42, 54);
    text(labels[i], x + i * 145 + 14, y);
  }
  text("Mood dots:", x, y + 30);
  for (int i = 0; i < moodNames.length; i++) {
    float mx = x + 90 + (i % 7) * 135;
    float my = y + 30 + (i / 7) * 24;
    fill(moodColours[i]);
    noStroke();
    ellipse(mx, my, 9, 9);
    fill(48, 42, 54);
    text(moodNames[i], mx + 10, my);
  }
  text("one dot per mood word      square = at university      triangle = at home      x = no data taken that day", x, y + 86);
}

void keyPressed() {
  if (key == 's') {
    save("dear_data_simple.png");
  }
}
