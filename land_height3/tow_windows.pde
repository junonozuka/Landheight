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
  
    // 2. 棒（直方体）の描画
    if (result_height != null && result_height.size() > 0)
    {
      float cell_size = 10.0; 

      for(int i = 0; i < result_height.size(); i++)
      {
        float x_pos = result_height.get(i).x;
        float y_pos = result_height.get(i).y;
        int colorId = int(result_height.get(i).z);

        if (colorId < 0 || colorId >= buttonColors.length) continue;

        float currentHeightScale;
        if (colorId == 0) {
          currentHeightScale = 1.0;
        } else {
          currentHeightScale = colorId * 5.0; 
        }

        fill(buttonColors[colorId]);
        noStroke();
        
        pushMatrix();
        float xx = x_pos - 320;
        float yy = y_pos - 240;
        
        translate(xx, 0.0, yy);
        scale(1.0, currentHeightScale, 1.0);
        translate(0, -0.5 * cell_size, 0);
        box(cell_size);
        popMatrix();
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
