import processing.pdf.*;

import controlP5.*;
import java.awt.Rectangle;
import java.util.Calendar;
//import gab.opencv.*;


//import java.awt.event.MouseWheelEvent;
//import java.awt.event.MouseWheelListener;
//import java.io.File;
import java.io.FilenameFilter;
//import java.util.ArrayList;
//import java.util.HashMap;

// =============================
// Image
// =============================
PImage displaying_image;

int IMG_W = 640;
int IMG_H = 480;


// =============================
color[] buttonColors = 
{  
  color(255,128,0),    //ColorId0 オレンジ
  color(255,255,0),    //ColorId1 黄
  color(0,0,255),      //ColorId2 青
  color(0,255,0),      //ColorId3 緑
  color(0,255,255),    //ColorId4 シアン（水色）
  color(0,128,255),    //ColorId5 青緑・スカイブルー（やや濃い水色）
  //color(128,255,0),    //ColorId6 黄緑
  //color(255,0,255),    //ColorId7 マゼンタ（赤紫・ピンク）
  //color(255, 0, 0),     //ColorId8 赤
  //color(128, 128, 128), // ColorId9 灰色
  color(255)          //ColorId10 白
};


int mode;

//////////////////////////////////////////////////

ArrayList<PVector> map2d = new ArrayList<PVector>();
int gardenw = 32;
int gardenh  = 24;

// --- 追加: state2用のカメラ変数 ---
float camRotX = 0.5;      // X軸回転度（上下ピッチ）
float camRotY = 5.6;      // Y軸回転度（左右ヨー）
float camOffsetX = 0;     // カメラの注視点の横ズレ
float camOffsetY = 0;     // カメラの注視点の縦ズレ
float camDistance = 800;  // カメラからの距離（ズーム）

int currentSelectedColorId = 0;

// クラスボタンが押されたときの処理
void HeightClass1() { currentSelectedColorId = 0; }
void HeightClass2() { currentSelectedColorId = 1; }
void HeightClass3() { currentSelectedColorId = 2; }
void HeightClass4() { currentSelectedColorId = 3; }
void HeightClass5() { currentSelectedColorId = 4; }

// エリアマップ側（mode == 5）用のクラスボタンを使う場合はこちらも追加可能
void AreaClass1() { currentSelectedColorId = 0; }
void AreaClass2() { currentSelectedColorId = 1; }
void AreaClass3() { currentSelectedColorId = 2; }
void AreaClass4() { currentSelectedColorId = 3; }
void AreaClass5() { currentSelectedColorId = 4; }

NeuralNetwork theBrain;
int inputNum = 2;
int hiddenNum = 100;
int outputNum = 5;

//void set3Dscene()
//{
//    size(1280, 900, P3D);
//    camera();
//    lights();
//    background(0);
//    init_gui();
//    fill(255);
//    textSize(20);
//    set_color_table_HSB();
      //float cameraY = height*0.7;
  //float fov;
 
  //if(state == 2) 
  //{
  //  fov = 38*(PI/180.0);
  //  float cameraZ = cameraY / tan(fov / 2.0);
  //  float aspect = float(width)/float(height);
  //  perspective(fov, aspect, cameraZ/10.0, cameraZ*20.0);
  //  lights();
  //}
  //else {
  //  fov = 60*(PI/180.0);
  //  float cameraZ = cameraY / tan(fov / 2.0);
  //  float aspect = float(width)/float(height);
  //  perspective(fov, aspect, cameraZ/10.0, cameraZ*10.0);
  //}

//}



//MainWindow mainWin;
CubeWindow cubeWin;

void settings() {
  //size(500, 400, P2D);
  
  size(1520, 900, P2D);
}



void setup()
{
  surface.setTitle("Main Window");
 // mainWin = new MainWindow();

  init_gui();
  fill(255);
  textSize(20);
  
  init_teacher_data();
  init_test();
  init_test_height();
  
  theBrain = new NeuralNetwork();     
  theBrain.initialize(inputNum, hiddenNum, outputNum);
  theBrain.setLearningRate(0.25);  // 学習係数を0.2に設定
  theBrain.setMomentum(true, 0.9);// 局所解回避のためのモーメンタムを使用

  
  key_pressed_sign = false;
  repeat_num = 0;

  
  //setup_neural() ;
  
  mode = 0;
  
  /////////////////////////////

  for(int j = 0; j < gardenh; j++)
  for(int i = 0; i < gardenw; i++)
  {
    float xx = (i * 640)/32.0;
    float yy = (j * 480)/24.0;
    map2d.add(new PVector(xx, yy, 0));
  }
  
  


}




// =============================
// Draw
// =============================
void draw() 
{
    
  //save_screen();
  textAlign(CENTER);
  text("Main Window", width/2, 70);
    
  background(130);
  fill(255);
  textSize(40);
  textAlign(LEFT, BASELINE);

  if(mode == 0)
  {
    text("Sidewalk and 3D Terrain Map Generation AI System", 300, 60);
  }
  else if(mode == 1)
  {
      if(displaying_img != null)
      {
        image(displaying_img, 0, 0);
        //image(displaying_img, 640, 0);
      } 
  }
  
  
  
   else if(mode == 2)
  {
    // GenerateAreaMapで領域（Area）の描画・ラベル付けを行うモード
    if(displaying_img != null)
    {
      image(displaying_img, 0, 0);
      image(displaying_img, 640, 0); 
      if(init_pg_first_height == true)
      {
        pg_height = createGraphics( displaying_img.width,  displaying_img.height);
        pg_height.beginDraw();
        pg_height.background(0, 0);
        pg_height.endDraw();
       
        init_teacher_data_height();
        reset_teacher_data_type_height();               
        init_pg_first_height = false;
      }
      // 推論結果のPGraphicsが存在する場合は透明度をつけて右画像(640, 0)の上に重ねて描画
      if (pg_height != null) {
        pushStyle();
        // 第2引数の128（0〜255）で透明度（半透明）を指定します。
        // 好みに合わせて 100〜180 程度に調整してください。
        tint(255, 178); 
        image(pg_height, 640, 0);
        noTint();
        popStyle();
      }
      draw_teacher_data_height();
    }
    
  }
  
  
  else if(mode == 3)
  { 
    
    // ★mode3に入ったとき、またはpg_heightがある場合にsrcImgをpg_heightに切り替えてIPMを更新
    if (pg_height != null && srcImg != pg_height) {
      updateSrcToSegmentation();
    }
    
    // --- 左側: 元のカメラ視点画像 ---
    if (srcImg != null) {
      image(srcImg, 0, 0, 640, 480);

      // 抽出対象の台形領域を赤枠で描画（描画サイズ 300x400 に座標スケーリング）
      stroke(255, 0, 0);
      strokeWeight(2);
      noFill();
      beginShape();
      for (int i = 0; i < 4; i++) {
        float sx = (srcQuad[i].x / srcImg.width) * 640;
        float sy = (srcQuad[i].y / srcImg.height) * 480;
        vertex(sx, sy);
      }
      endShape(CLOSE);
      // 頂点ポイントの描画
      fill(255, 0, 0);
      noStroke();
      for (int i = 0; i < 4; i++) {
        float sx = (srcQuad[i].x / srcImg.width) * 640;
        float sy = (srcQuad[i].y / srcImg.height) * 480;
        ellipse(sx, sy, 8, 8);
      }   
      
      // ★左画像の4点に A, B, C, D の名前を表示
      fill(255, 255, 255);
      textSize(16);
      textAlign(RIGHT, TOP);
      String[] labelsLeft = {"A", "B", "C", "D"};
      for (int i = 0; i < 4; i++) {
        float sx = (srcQuad[i].x / srcImg.width) * 640;
        float sy = (srcQuad[i].y / srcImg.height) * 480;
        text(labelsLeft[i], sx + 15, sy + 10);
      }
    } 


    // --- 右側: 逆透視投影後の俯瞰画像 ---
    if (dstImg != null) {
      image(dstImg, 640, 0, dstW, dstH);
    }
  
    // 境界枠を描画
    stroke(100, 255, 100);
    noFill();
    rect(640, 0, dstW, dstH);
    
    
    // ==========================================
    // ★追加: 右側の画像内に dstQuad（対応する長方形領域）の枠と4点を描画
    // ==========================================
    stroke(255, 0, 0); // 赤色の枠
    strokeWeight(2);
    noFill();
    beginShape();
    for (int i = 0; i < 4; i++) {
      // 右側の画像は x = 640 から描画されているため、640をオフセットとして加算
      float dx = 640 + dstQuad[i].x;
      float dy = dstQuad[i].y;
      vertex(dx, dy);
    }
    endShape(CLOSE);

    // 頂点ポイントの描画
    fill(255, 0, 0);
    noStroke();
    for (int i = 0; i < 4; i++) {
      float dx = 640 + dstQuad[i].x;
      float dy = dstQuad[i].y;
      ellipse(dx, dy, 8, 8);
    }
    
    // ★右画像の4点に A', B', C', D' の名前を表示
    fill(255, 255, 255);
    textSize(16);
    textAlign(RIGHT, TOP);
    String[] labelsRight = {"A'", "B'", "C'", "D'"};
    for (int i = 0; i < 4; i++) {
      float dx = 640 + dstQuad[i].x;
      float dy = dstQuad[i].y;
      text(labelsRight[i], dx + 20, dy + 10);
    }
    
    //3Dウィンドウ表示
    if (cubeWin == null) 
       {
        cubeWin = new CubeWindow();
        String args[] = {"Cube Window"};
        PApplet.runSketch(args, cubeWin);
      }
  
  }
  
  else if(mode == 4)
  {
    if(displaying_img != null)
    {
      image(displaying_img, 0, 0);
      //image(displaying_img, 640, 0);
    } 
  }
  else if(mode == 5)
  {
    // GenerateAreaMapで領域（Area）の描画・ラベル付けを行うモード
    if(displaying_img != null)
    {
      image(displaying_img, 0, 0);
      image(displaying_img, 640, 0); 
      if(init_pg_first == true)
      {
        pg = createGraphics(displaying_img.width, displaying_img.height);
        pg.beginDraw();
        pg.background(0, 0);
        pg.endDraw();
       
        init_teacher_data();
        reset_teacher_data_type();       
        init_pg_first = false;
      }
      // 推論結果のPGraphicsが存在する場合は透明度をつけて右画像(640, 0)の上に重ねて描画
      if (pg != null) {
        pushStyle();
        // 第2引数の128（0〜255）で透明度（半透明）を指定します。
        // 好みに合わせて 100〜180 程度に調整してください。
        tint(255, 178); 
        image(pg, 640, 0);
        noTint();
        popStyle();
      }
      draw_teacher_data();
    }
  }

  drawInfoPanel();

  //if(state == 0)  display_2Dmap();
  //else if(state == 1) display_AI();
  //else if(state == 2) diaplay_3Dview();

}






// =============================
// Info panel
// =============================
void drawInfoPanel()
{
  fill(255);
  if(isTraining)
  {
    text("TRAINING",30,height - 100);
  }

  if(isTesting)
  {
    text("TESTING",30,height - 100);
    text("Testing Times:"+ testing_times, 200, height - 100);
    text("Average of Error:"+average_test_error,300,height -100);
  }
}
