PGraphics pg_height; //仮想スクリーン
PrintWriter cp_output_height;                  // コントロールポイントを保存するためのテキスト出力用ライター
boolean control_point_moved_height = false;   // コントロールポイントが移動されたかどうかのフラグ


String txtfilename_height = " ";
String ans_textname_height = " ";

String imgfilename_height = " ";
String ans_imgfilename_height = " ";

int learnNum_height = 0;
double NNerror_height = 0.0;




//////////////////////////////////

void save_teacher_data_height()
{     
    String kkk = timestamp();
    txtfilename_height = " ";
    imgfilename_height = " ";
    ans_imgfilename_height = " ";
    
    // ★追加：保存先フォルダ（data/Teacher_Data/）が存在するか確認し、なければ作成する
    java.io.File dir = new java.io.File(sketchPath("data/Teacher_Data"));
    if (!dir.exists()) {
      dir.mkdirs();
    }

    txtfilename_height = "data/Teacher_Data/cp_height" + kkk + ".txt";
    imgfilename_height = "data/Teacher_Data/img_height"+ kkk + ".png";
    ans_imgfilename_height = "data/Teacher_Data/ans_img_height"+ kkk + ".png";
    
    ans_textname_height = "data/Teacher_Data/ans_text_height" + kkk + ".txt";
    
    String cubeImgFilename = sketchPath("data/Teacher_Data/cube_3d_img_" + kkk + ".png");
    
    ///////////////////
    PrintWriter cp_output_height = createWriter(txtfilename_height);

    for (int i = 0; i < control_points_height.size(); i++) 
    {
      cp_output_height.println(i + "\t" + control_points_height.get(i).pos.x + "\t"+ control_points_height.get(i).pos.y 
      + "\t"+ control_points_height.get(i).ptype);
      
      println(i + "\t" + control_points_height.get(i).pos.x + "\t"+ control_points_height.get(i).pos.y 
      + "\t"+ control_points_height.get(i).ptype);
    }

    cp_output_height.flush(); // Write the remaining data
    cp_output_height.close(); // Finish the file
    ////////////////////////////////////
    ///////////////////
    cp_output_height = createWriter(ans_textname_height);

    for (int i = 0; i < result_height.size(); i++) 
    {
      cp_output_height.println(i + "\t" + result_height.get(i).x + "\t"+ result_height.get(i).y 
      + "\t"+ result_height.get(i).z);
      
      println(i + "\t" + result_height.get(i).x + "\t"+ result_height.get(i).y 
      + "\t"+ result_height.get(i).z);
    }

    cp_output_height.flush(); // Write the remaining data
    cp_output_height.close(); // Finish the file
    ////////////////////////////////////
    
    dstImg.save(imgfilename_height);
    pg_height.save(ans_imgfilename_height);
    
    //CubeWindow（3Dウィンドウ）が開いている場合、その画面を画像として保存
    // ★修正：CubeWindowが開いている場合、安全に保存予約を入れる
    if (cubeWin != null) {
      cubeWin.requestSaveImage(cubeImgFilename);
    }
    
    println("finished saving controlling points and all images.");
}


//////////////////////////////////
double learn_100_times_height()
{
  double error = 3333;
  long c = 0;

  while(c < 500) 
  {
    error = 0;
    c++;

    for(int i = 0; i < control_points_height.size(); i++) 
    {
      theBrain.setInput(0, control_points_height.get(i).pos.x/640);
      theBrain.setInput(1, control_points_height.get(i).pos.y/480);
      
      for(int k = 0; k < 5; k++)
        theBrain.setDesiredOutput(k, control_points_height.get(i).answer[k]);

      
      // 誤差の計算
      theBrain.feedForward();
      error += theBrain.calculateAverageError();
      
      // 誤差逆伝播
      theBrain.backPropagate();
    }

    
    // 誤差の平均化
    error = error / (float)(control_points_height.size());
  }
  return error;
}  



/////////////////////////////////////////////////////////////////



int cell_size_height = 1;
int cell_size_pg_height = 1;

ArrayList <PVector> test_height = new ArrayList <PVector>();
ArrayList <PVector> result_height = new ArrayList <PVector>();


////////////////////////////////////////////

void init_test_height()
{
  for(float yy = 0; yy < 480 ; yy++) 
  for(float xx = 0; xx < 640 ; xx++) 
    test_height.add (new PVector(xx, yy, 0));
}




void test_height()
{
  result_height = new ArrayList <PVector>();
  for(int i = 0; i < test_height.size(); i++)
  {
      theBrain.setInput(0, (double)(test_height.get(i).x) / (double)displaying_img.width);//0.0-1.0
      theBrain.setInput(1, (double)(test_height.get(i).y) / (double)displaying_img.height);//0.0-1.0
      theBrain.feedForward();
      
      // 識別結果の取得
      int ret = theBrain.getMaxOutputID();
      
      result_height.add (new PVector(test_height.get(i).x, test_height.get(i).y, ret));
  }


  pg_height.beginDraw();
  for(int i = 0; i < result_height.size(); i++)
  {
      int ret = (int)result_height.get(i).z;//type
      float xx = result_height.get(i).x;
      float yy = result_height.get(i).y;


      pg_height.pushMatrix();  
      pg_height.noStroke();
      pg_height.fill(buttonColors[ret]);
      pg_height.rect(xx, yy, 1, 1);
      pg_height.popMatrix();
    }
    pg_height.endDraw();
}
