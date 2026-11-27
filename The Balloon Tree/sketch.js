// The Balloon Tree
// Mason Wick
// 11/25/26

//global
let scale = 35;
let leafDepth = 5;
let num = 0;


async function setup() {
  createCanvas(windowWidth, windowHeight);
  background(255);
  num = random(1000);
}

function draw() {
  background(255);
  drawTree(width/2, height*0.9, 90, 6);
  randomSeed(num);
}

function drawLine( x1,  y1,  x2,  y2,  depth) {
  //draw a line segment connecting (x1,y1) to (x2,y2)
  //line weight changes based on depth
  strokeWeight(depth);
  line(x1, y1, x2, y2);
  drawLeaf(x2, y2, depth);
}

function drawTree(x1, y1, angle, depth) {
  if (depth > 0) {
    let x2 = x1 + cos(radians(angle))*depth*scale;     //calculate endpoints of current branch
    let y2 = y1 - sin(radians(angle))*depth*scale;     //using trig ratios. Get shorter based on depth

    drawLine(x1, y1, x2, y2, depth);

    //for a 2-branch tree:
    drawTree(x2, y2, angle-18-mouseX/60, depth-1);
    drawTree(x2, y2, angle+18+mouseX/60, depth-1);

    //for a 3-branch tree
    drawTree(x2, y2, angle, depth-1);
  }
}

function keyPressed() {
  //changing the depth at which leaves draw
  if (key === 'z') {
    leafDepth++;
  }
  else if (key === 'x') {
    leafDepth--;
  }
}

function drawLeaf(x,y,depth){
  //generates a random color and size based on depth and draws a leaf/balloon there
  
  let r = random(255);
  let g = random(255);
  let b = random(255);

  let d = random(60, 100)-depth*10;

  fill(r,g,b);
  strokeWeight(0);

  // checks if a leaf/balloon and be drawn
  if (depth < leafDepth){
    circle(x,y,d);
  }
}