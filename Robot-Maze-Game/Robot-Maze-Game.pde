// Robot Maze Game 
// created by: Shahabbudin Niazi

float robotX, robotY; // Robot's position
float speed = 5; // Movement speed


void setup() {
  size(500, 500); // size of the canvas
  background(255);  // sets the background to white color
  frameRate(60); // for smoother animation
  robotX = 180; // Initial X position
  robotY = 20; // Initial Y position
}


void draw() {
  background(255); // sets the background to white color
PImage img; /* this function adds an image from the computer and loads it in the canvas. */
img = loadImage("background.jpg"); // loads the downloaded image from your file
image(img, -30, 0); // position's the image

  fill(0); // fills all the rectangles with black color
  
  /* These all rectangles represent the maze and width/height.
     The first two numbers represent the position of the rectangles and
     the last two numbers represent the width/height of the rectangles.  */
                              
  rect(0, 0, 500, 5);   // rect(X-axis, Y-axis, width, height)
  rect(0, 495, 450, 5);     
  rect(495, 0, 5, 500);    
  rect(0, 0, 5, 500);         
  rect(0, 30, 150, 30); 
  rect(150, 0, 10, 60);
  rect(200, 30, 300, 30);
  rect(200, 0, 10, 60);
  rect(0, 125, 160, 30);
  rect(200, 60, 30, 70);
  rect(200, 105, 130, 30);
  rect(360, 125, 30, 100);
  rect(360, 125, 100, 30);
  rect(130, 150, 30, 70);
  rect(0, 210, 390, 30);
  rect(340, 310, 450, 30);
  rect(430, 220, 30, 120);
  rect(340, 320, 30, 90);
  rect(410, 410, 50, 30);
  rect(270, 230, 30, 80);
  rect(50, 380, 300, 30);
  rect(100, 310, 30, 70);
  rect(190, 480, 30, 20);
  rect(110, 410, 30, 20);
  rect(250, 410, 30, 20);
  rect(320, 480, 30, 20);
  rect(0, 280, 60, 30);
  
    drawRobot(); // draws the robot 
}



void drawRobot() {
  
  // Head
  ellipse(robotX, robotY, 20, 20);
  
  // Eye
  fill(255); // fills the eyes with white color
  ellipse(robotX - 4, robotY, 5, 5); // eye one
  ellipse(robotX + 6, robotY, 5, 5); // eye two
     
  // Neck
  fill(0); // fills with black color
  rect(robotX - 3, robotY + 10, 5, 10);
  
  // Body
  rect(robotX - 10, robotY + 15, 20, 20);
  
  // Legs
  strokeWeight(2); // thickness of the legs
  line(robotX - 5, robotY + 45, robotX - 5, robotY + 35); // leg one
  line(robotX + 5, robotY + 45, robotX + 5, robotY + 35); // leg two




  boolean RobotTouchesRect = false; /* initializes a boolean variable named "RobotTouchesRect" 
                                       and sets its initial value to "false". It detects whether the Robot
                                       is in contact with any rectangle. */
  

  /* Check for collisions with each maze rectangle. 
  In other words the below "if function" detects if the Robot is in contact with any rectangle*/
  
  if (
    (robotY >= 0 && robotY <= 15) ||                                      // Top edge Line
    (robotY >= 450 && robotY <= 480 && robotX >= 0 && robotX <= 465) ||   // bottom edge Line and the exit.
    (robotX >= 0 && robotX <= 15) ||                                      // Left edge Line
    (robotX >= 485 && robotX <= 500) ||                                   // Right edge Line
    (robotY >= 0 && robotY <= 70 && robotX >= 0 && robotX <= 170) || 
    (robotY >= 0 && robotY <= 145 && robotX >= 190 && robotX <= 340)|| 
    (robotY >=80 && robotY <= 250 && robotX >= 0 && robotX <= 170) || 
    (robotY >= 165 && robotY <= 250 && robotX >= 0 && robotX <= 400) || 
    (robotY >= 0 && robotY <= 70 && robotX >= 190 && robotX <= 500)  ||  
    (robotY >= 80 && robotY <= 165 && robotX >= 350 && robotX <= 470) ||
    (robotY >= 175 && robotY <= 350 && robotX >= 420 && robotX <= 470) ||
    (robotY >= 265 && robotY <= 350 && robotX >= 350 && robotX <= 500) ||
    (robotY >= 265 && robotY <= 400 && robotX >= 330 && robotX <= 380) ||
    (robotY >= 335 && robotY <= 420 && robotX >= 40 && robotX <= 380) ||
    (robotY >= 200 && robotY <= 320 && robotX >= 260 && robotX <= 310) ||
    (robotY >= 200 && robotY <= 320 && robotX >= 0 && robotX <= 70) ||
    (robotY >= 265 && robotY <= 400 && robotX >= 90 && robotX <= 140) ||
    (robotY >= 400 && robotY <= 440 && robotX >= 100 && robotX <= 150) ||
    (robotY >= 435 && robotY <= 500 && robotX >= 180 && robotX <= 230) ||
    (robotY >= 400 && robotY <= 440 && robotX >= 240 && robotX <= 290) ||
    (robotY >= 435 && robotY <= 500 && robotX >= 310 && robotX <= 360) ||
    (robotY >= 365 && robotY <= 450 && robotX >= 400 && robotX <= 470))
  
  {
    RobotTouchesRect = true; /* if the Robot is in contact with any rectangle 
                                then the RobotTouchesRect variable equals to "true". */
  }




  if (RobotTouchesRect) { /* detects if RobotTouchesRect is true 
                             then Displays "You Lose" and "Press Enter to Try Again". */
                             
    textAlign(CENTER, CENTER); // Aligns the text in the center of the canvas
    textSize(100); // size of the text
    fill(255, 0, 0); // fill the text with red color
    text("You Lose", 250, 250); /* Displays "You Lose" if robotTouchesRect 
                                   at 250 pixels right on X-axis and 250 pixels down on Y-axis.*/

    textSize(20); // size of the text
    fill(0); // fill the text with black color
    text("Press Enter to Try Again", 235, 350);  /* Displays "Press Enter to Try Again" 
                                                 at 235 pixels right on X-axis and 350 pixels down on Y-axis.  */                    
      noLoop(); // Stops the game
  }




  if(robotY > height){ /* checks if the robot is bigger than height 
                          Display "You Win" and "Press Enter to Start Over" */
                          
     textAlign(CENTER, CENTER); // Aligns the text in the center of the canvas
      textSize(100); // size of the text
      fill(01, 129, 36); // fills the text color with dark green
      text("You Win", 250, 250); /* Displays "You Wine" if the robot is bigger than height
                                   at 250 pixels right on X-axis and 250 pixels down on Y-axis.*/
                                   
      textSize(20); // size of the text
      fill(0); // fill the text with black color
    text("Press Enter to Start Over", 235, 350);  /* Displays "Press Enter to Start Over" 
                                                 at 235 pixels right on X-axis and 350 pixels down on Y-axis.  */
      noLoop();// The game stops
    } 
}




void keyPressed() {
  if (keyCode == UP) { // detects if the UP key is pressed than robot will move UP 
    robotY -= speed; // Move UP 5 pixles
  } else if (keyCode == DOWN) { // detects if the DOWN key is pressed than robot will move DOWN 
    robotY += speed; // Move down 5 pixels
  } else if (keyCode == LEFT) {  // detects if the LEFT key is pressed than robot will move LEFT 
    robotX -= speed; // Move left 5 pixels
  } else if (keyCode == RIGHT) {  // detects if the RIGHT key is pressed than robot will move RIGHT 
    robotX += speed; // Move right 5 pixels
  } if (keyCode == ENTER) { // detects if the ENTER key is pressed than robot will move back to it's starting position 
      robotX = 180; robotY = 20; // position's the robot at 180 pixels right on X-axis and 20 pixels on Y-axis.
       loop();// restarts the game 
    }
  }
