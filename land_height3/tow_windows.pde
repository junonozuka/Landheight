class CubeWindow extends PApplet 
{
  float angle = 0;
  
  float rotX = 0.8; 
  float rotY = 0; 
  float rotZ = 3.14; 
  
  float camRotX = 0.0;      
  float camRotY = 0.0;
  float camOffsetX = 0;     
  float camOffsetY = 0;     
  float camDistance = 1000; 
  
  private boolean requestSave = false;
  private String saveFilename = "";

  public void settings() {
    size(720, 500, P3D);
  }

  public void setup() {
    surface.setTitle("3D LAND (Class 0 Height Enabled)");
    surface.setLocation(900, 100); 
    surface.setAlwaysOnTop(true);
  }
  

  public void draw() 
  {
    background(30);
    lights();

    float cx = camOffsetX + camDistance * sin(camRotY) * cos(camRotX);
    float cy = camOffsetY + camDistance * sin(camRotX);
    float cz = camDistance * cos(camRotY) * cos(camRotX);
    
    camera(cx, cy, cz, camOffsetX, camOffsetY, 0, 0, -1, 0);
    
    rotateX(rotX);
    rotateY(rotY);
    rotateZ(rotZ);

    // 1. 地面のベース板（土台）
    pushMatrix();
    rotateX(HALF_PI);
    fill(255);
    scale(0.64, 0.48, 0.005);
    box(1000);
    popMatrix();
  
// 2. 棒（直方体）の描画（dstImgの色を直接参照する方式）
    if (dstImg != null)
    {
      dstImg.loadPixels(); // 俯瞰画像のピクセルをロード
      float cell_size = 10.0; 
      
      // 1ピクセルごと、または一定の間隔（スキップする場合は step を調整）で走査
      int step = 1; // 全ピクセル描画する場合は1（重い場合は2や4に増やす）
      
      for (int y = 0; y < dstImg.height; y += step) {
        for (int x = 0; x < dstImg.width; x += step) {
          
          int index = y * dstImg.width + x;
          color c = dstImg.pixels[index];
          
          // 黒（背景や枠外）の場合は描画をスキップ
          if (c == color(0)) continue;
          
          // 色に対応する colorId（高さクラス）を特定する
          int colorId = -1;
          for (int i = 0; i < buttonColors.length; i++) {
            // 色が一致するか判定（微小な誤差を許容したい場合は red(), green(), blue() の差分で判定も可能）
            if (c == buttonColors[i]) {
              colorId = i;
              break;
            }
          }
          
          // 一致するカラーがない場合はスキップ（またはデフォルトの高さを設定）
          if (colorId < 0) continue;


          // 色に応じた高さの設定
          float currentHeightScale;
          if (colorId == 0) {
            currentHeightScale = 1.0;
          } else {
            currentHeightScale = colorId * 5.0; 
          }
          
          fill(c);
          noStroke();
          
          pushMatrix();
          // dstW, dstH の中心を基準に配置（dstW = 640, dstH = 480 を想定）
          float xx = x - (dstImg.width / 2.0);
          float yy = y - (dstImg.height / 2.0);
          
          translate(xx, 0.0, yy);
          scale(1.0, currentHeightScale, 1.0);
          translate(0, -0.5 * cell_size, 0);
          box(cell_size);
          popMatrix();
        }
      }
    }

    angle += 0.02;
    
    // ★追加：描画サイクルの最後に安全にスクリーンショットを保存する処理
    if (requestSave) {
      save(saveFilename); // saveFilename 自体に sketchPath() 済みの絶対パスが入るため、迷子になりません
      println("Successfully saved 3D window image to: " + saveFilename);
      requestSave = false;
    }
  }

  // ★追加：外部から呼ばれたらフラグを立てるメソッド
  public void requestSaveImage(String filename) {
    this.saveFilename = filename;
    this.requestSave = true;
  }

  public void mouseDragged() {
    float diffX = mouseX - pmouseX;
    float diffY = mouseY - pmouseY;
    
    if (mouseButton == LEFT) {
      rotX += diffY * 0.01;
      rotZ += diffX * 0.01;
      rotX = constrain(rotX, 0, 1.57);
    } 
    else if (mouseButton == CENTER) {
      camOffsetX -= diffX * 0.8;
      camOffsetY -= diffY * 0.8;
    }
  }

  public void mouseWheel(processing.event.MouseEvent event) {
    float delta = event.getCount();
    camDistance += delta * 40;
    camDistance = constrain(camDistance, 200, 3000); 
  }

  public void exit() {
    cubeWin = null;
    super.exit();
  }
}
