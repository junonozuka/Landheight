PGraphics pg;//仮想スクリーン
PrintWriter cp_output;                 // コントロールポイントを保存するためのテキスト出力用ライター
boolean control_point_moved = false;   // コントロールポイントが移動されたかどうかのフラグ


String txtfilename = " ";
String ans_textname = " ";

String imgfilename = " ";
String ans_imgfilename = " ";

int learnNum = 0;
double NNerror = 0.0;




//////////////////////////////////

void save_teacher_data()
{     
    String kkk = timestamp();
    txtfilename = " ";
    imgfilename = " ";
    ans_imgfilename = " ";

    txtfilename = "data/Teacher_Data/cp" + kkk + ".txt";
    imgfilename = "data/Teacher_Data/img"+ kkk + ".png";
    ans_imgfilename = "data/Teacher_Data/ans_img"+ kkk + ".png";
    
    ans_textname = "data/Teacher_Data/ans_text" + kkk + ".txt";
    
    ///////////////////
    PrintWriter cp_output = createWriter(txtfilename);

    for (int i = 0; i < control_points.size(); i++) 
    {
      cp_output.println(i + "\t" + control_points.get(i).pos.x + "\t"+ control_points.get(i).pos.y 
      + "\t"+ control_points.get(i).ptype);
      
      println(i + "\t" + control_points.get(i).pos.x + "\t"+ control_points.get(i).pos.y 
      + "\t"+ control_points.get(i).ptype);
    }

    cp_output.flush(); // Write the remaining data
    cp_output.close(); // Finish the file
    ////////////////////////////////////
    ///////////////////
    cp_output = createWriter(ans_textname);

    for (int i = 0; i < result.size(); i++) 
    {
      cp_output.println(i + "\t" + result.get(i).x + "\t"+ result.get(i).y 
      + "\t"+ result.get(i).z);
      
      println(i + "\t" + result.get(i).x + "\t"+ result.get(i).y 
      + "\t"+ result.get(i).z);
    }

    cp_output.flush(); // Write the remaining data
    cp_output.close(); // Finish the file
    ////////////////////////////////////
    
    displaying_img.save(imgfilename);
    pg.save(ans_imgfilename);
    
    println("finished saving controlling points");
}


//////////////////////////////////
double learn_100_times()
{
  double error = 3333;
  long c = 0;

  while(c < 500) 
  {
    error = 0;
    c++;

    for(int i = 0; i < control_points.size(); i++) 
    {
      theBrain.setInput(0, control_points.get(i).pos.x/640);
      theBrain.setInput(1, control_points.get(i).pos.y/480);
      
      for(int k = 0; k < 5; k++)
        theBrain.setDesiredOutput(k, control_points.get(i).answer[k]);

      
      // 誤差の計算
      theBrain.feedForward();
      error += theBrain.calculateAverageError();
      
      // 誤差逆伝播
      theBrain.backPropagate();
    }

    
    // 誤差の平均化
    error = error / (float)(control_points.size());
  }
  return error;
}  



/////////////////////////////////////////////////////////////////



int cell_size = 1;
int cell_size_pg = 1;

ArrayList <PVector> test = new ArrayList <PVector>();
ArrayList <PVector> result = new ArrayList <PVector>();


////////////////////////////////////////////

void init_test()
{
  for(float yy = 0; yy < 480 ; yy++) 
  for(float xx = 0; xx < 640 ; xx++) 
    test.add (new PVector(xx, yy, 0));
}




void test()
{
  result = new ArrayList <PVector>();
  for(int i = 0; i < test.size(); i++)
  {
      theBrain.setInput(0, (double)(test.get(i).x) / (double)displaying_img.width);//0.0-1.0
      theBrain.setInput(1, (double)(test.get(i).y) / (double)displaying_img.height);//0.0-1.0
      theBrain.feedForward();
      
      // 識別結果の取得
      int ret = theBrain.getMaxOutputID();
      
      result.add (new PVector(test.get(i).x, test.get(i).y, ret));
  }


  pg.beginDraw();
  for(int i = 0; i < result.size(); i++)
  {
      int ret = (int)result.get(i).z;//type
      float xx = result.get(i).x;
      float yy = result.get(i).y;


      pg.pushMatrix();  
      pg.noStroke();
      pg.fill(buttonColors[ret]);
      pg.rect(xx, yy, 1, 1);
      pg.popMatrix();
    }
    pg.endDraw();
}
