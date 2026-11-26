// =============================
// GUI
// =============================
ControlP5 cp5;

boolean isLoadImage = false;
boolean isShowProcessed = false;

boolean isTraining = false;
boolean isTesting = false;

boolean isAISave = false;
boolean isAILoad = false;

PFont font;
ControlFont cfont;




void init_gui()
{
  cp5 = new ControlP5(this);

  font  = createFont("Arial", 20);  
  cfont = new ControlFont(font);

  cp5.setFont(cfont); 
  
  
  //////////////mode == 0
  cp5.addButton("HeightSegmentation")
    .setPosition(width/2.0 - 340,height/2.0)
    .setSize(260,60)
    .setLabel("Heigh Segmentation");

  cp5.addButton("AreaSegmentation")
    .setPosition(width/2.0 + 140,height/2.0)
    .setSize(260,60)
    .setLabel("Area Segmentation");
    
  //////mode == 1
  cp5.addButton("LoadImage")
    .setPosition(40,height - 80)
    .setSize(200,60)
    .setLabel("Load Image");

  cp5.addButton("GenerateHeightMap")
    .setPosition(260,height - 80)
    .setSize(260,60)
    .setLabel("Generate Height Map");
    
  cp5.addButton("InversePerspective")
    .setPosition(1000,height - 80)
    .setSize(260,60)
    .setLabel("Inverse Perspective");
    
    
  cp5.addButton("PreImage")
    .setPosition(1300,60)
    .setSize(200,60)
    .setLabel("Pre Image");
    

  cp5.addButton("NextImage")
    .setPosition(1300,160)
    .setSize(200,60)
    .setLabel("Next Image");
  
  cp5.addButton("Back0")
    .setPosition(1300,height - 80)
    .setSize(200,60)
    .setLabel("Back");
    
  /////////mode == 2
  
    cp5.addButton("GenerateAreaMap") //Generation
    .setPosition(260,height - 80)
    .setSize(260,60)
    .setLabel("Generate Area Map");
  
  ///////////////////////////////////////////////

    
  cp5.addButton("Back1")
    .setPosition(1300,height - 80)
    .setSize(200,60)
    .setLabel("Back");  
    
  cp5.addButton("Back2")
    .setPosition(1300,height - 80)
    .setSize(200,60)
    .setLabel("Back");       

  cp5.addButton("Back3")
    .setPosition(1300,height - 80)
    .setSize(200,60)
    .setLabel("Back");    
    
  cp5.addButton("Back4")
    .setPosition(1300,height - 80)
    .setSize(200,60)
    .setLabel("Back");  
    
      ///////////////////////////////////////////
    
  cp5.addButton("AILoad")
    .setPosition(1090,height - 80)
    .setSize(200,60)
    .setLabel("AI Load");
    
  cp5.addButton("TeacherData")
    .setPosition(1090,100)
    .setSize(200,60)
    .setLabel("Teacher Data");
    
  cp5.addButton("TestData")
    .setPosition(1090,180)
    .setSize(200,60)
    .setLabel("Test Data");
      
    ///////////////////////////////////// 
    
  cp5.addButton("HeightClass1")
    .setPosition(40,height - 80)
    .setSize(100,60)
    .setLabel("Class1");
  
  cp5.addButton("HeightClass2")
    .setPosition(160,height - 80)
    .setSize(100,60)
    .setLabel("Class2");
      
  cp5.addButton("HeightClass3")
    .setPosition(280,height - 80)
    .setSize(100,60)
    .setLabel("Class3");
      
  cp5.addButton("HeightClass4")
    .setPosition(400,height - 80)
    .setSize(100,60)
    .setLabel("Class4");
      
  cp5.addButton("HeightClass5")
    .setPosition(520,height - 80)
    .setSize(100,60)
    .setLabel("Class5");
    
  ////////////////////////////////  
    
  cp5.addButton("AreaClass1")
    .setPosition(40,height - 80)
    .setSize(100,60)
    .setLabel("Class1");
  
  cp5.addButton("AreaClass2")
    .setPosition(160,height - 80)
    .setSize(100,60)
    .setLabel("Class2");
      
  cp5.addButton("AreaClass3")
    .setPosition(280,height - 80)
    .setSize(100,60)
    .setLabel("Class3");
      
  cp5.addButton("AreaClass4")
    .setPosition(400,height - 80)
    .setSize(100,60)
    .setLabel("Class4");
      
  cp5.addButton("AreaClass5")
    .setPosition(520,height - 80)
    .setSize(100,60)
    .setLabel("Class5");
      
   ////////////////////////////
  cp5.addButton("AILearnArea")
    .setPosition(1300,height - 160)
    .setSize(200,60)
    .setLabel("AIlearn");
    
  cp5.addButton("AILearnHeight")
    .setPosition(1300,height - 160)
    .setSize(200,60)
    .setLabel("AIlearn");
   
  cp5.addButton("SaveArea")
    .setPosition(1300,height - 260)
    .setSize(200,60)
    .setLabel("Save");
    
  cp5.addButton("SaveHeight")
    .setPosition(1300,height - 160)
    .setSize(200,60)
    .setLabel("Save");
    
    
  cp5.getController("HeightSegmentation").show();
  cp5.getController("AreaSegmentation").show();
  //////////////////////////////////
  cp5.getController("LoadImage").hide();
  cp5.getController("GenerateHeightMap").hide();
  cp5.getController("InversePerspective").hide();
  cp5.getController("GenerateAreaMap").hide();
  cp5.getController("PreImage").hide();
  cp5.getController("NextImage").hide();
  cp5.getController("Back0").hide();
  cp5.getController("Back1").hide();
  cp5.getController("Back2").hide();
  cp5.getController("Back3").hide();
  cp5.getController("Back4").hide();
  cp5.getController("AILoad").hide();
  cp5.getController("TeacherData").hide();
  cp5.getController("TestData").hide();
  cp5.getController("HeightClass1").hide();
  cp5.getController("HeightClass2").hide();
  cp5.getController("HeightClass3").hide();
  cp5.getController("HeightClass4").hide();
  cp5.getController("HeightClass5").hide();
  cp5.getController("AreaClass1").hide();
  cp5.getController("AreaClass2").hide();
  cp5.getController("AreaClass3").hide();
  cp5.getController("AreaClass4").hide();
  cp5.getController("AreaClass5").hide();   
  cp5.getController("AILearnArea").hide();
  cp5.getController("AILearnHeight").hide();
  cp5.getController("SaveArea").hide(); 
  cp5.getController("SaveHeight").hide();
}


// =============================
// Buttons
// =============================


/////////////////////////////////////////////////////////////////////
void SaveHeight() {
  save_teacher_data_height();
}

void SaveArea() {
  save_teacher_data();
}


void AITesting() 
{
  isTesting = true;
  isTraining = false;
  
  println("start to test 1 time");
  //NNerror = test_1_time();
  //calc_accuracy_current_card();
  println("end of testing" + NNerror);
}



void AILoad() 
{
  isAILoad = true;
  isTesting = false;
  isTraining = false;
  
  //setup_neural();
  theBrain.loadAI();
}



void AISave() 
{
  isAISave = true;
  isTesting = false;
  isTraining = false;

  theBrain.saveAI();
}

void AILearnArea()
{
  // 1. ニューラルネットワークの学習を実行
  double error = learn_100_times();
  println("Learning Error: " + error); // ログ出力で学習の進捗を確認
  
  // 2. 学習結果をもとに推論を行い、pg（画像）に結果を描画
  test();
  
  // 3. メイン画面の描画を更新
  redraw();
}

void AILearnHeight()
{
  // 1. ニューラルネットワークの学習を実行
  double error_height = learn_100_times_height();
  println("Learning Error: " + error_height); // ログ出力で学習の進捗を確認
  
  // 2. 学習結果をもとに推論を行い、pg（画像）に結果を描画
  test_height();
  
  // ★追加: 生成された pg_height を srcImg としてセットする
  if (pg_height != null) {
    srcImg = pg_height;
  }
  
  // 3. メイン画面の描画を更新
  redraw();
}
