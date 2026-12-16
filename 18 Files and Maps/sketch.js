// Files and Maps
// Mason Wick
// 12/16/26

let textFile;
let imgFile, rows, cols, colorMap;

async function loadAssets(){
  textFile = await loadStrings("assets/info.txt");
  imgFile = await loadStrings("assets/colorImage.txt");
}

async function setup() {
  createCanvas(windowWidth, windowHeight);
  await loadAssets();
  noLoop();

  colorMap = new Map([
    ["b", "black"],
    ["w", color(255)],
    ["r", "brown"],
    ["l", "red"],
    ["p", "purple"]

  ]);

  rows = imgFile.length;
  cols = imgFile[0].length;
}

function draw() {
  background(220);
  processText();
  drawImage();
}

function drawImage(){
  let pixelSize = 30;
  for (let y = 0; y<rows; y++){
    let currentRow = imgFile[y];
    for (let x = 0; x<cols; x++){
      let currentKey = currentRow[x];
      fill(colorMap.get(currentKey));
      square(x*pixelSize, y*pixelSize, pixelSize);
    }
  }
}

function processText(){
  print("SPLIT() into words");
  let splitWords = textFile[0].split(" ");
  print(splitWords);

  print("SPLIT() into characters");
  let splitChars = textFile[1].split("");
  print(splitChars);

  print("SPREAD into characters");
  let spreadChars = [...textFile[2] ];
  print(spreadChars);
}