void HeightSegmentation()
{
  mode = 1;
  cp5.getController("LoadImage").show();
  cp5.getController("InversePerspective").show();
  cp5.getController("Back0").show();
  cp5.getController("PreImage").show();
  cp5.getController("NextImage").show();
  ///////////////////
  cp5.getController("GenerateAreaMap").hide();
  cp5.getController("Generate3DTerrainMap").hide();
  cp5.getController("HeightSegmentation").hide();
  cp5.getController("AreaSegmentation").hide();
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
  cp5.getController("Back1").hide();
  cp5.getController("Back2").hide();
  cp5.getController("Back3").hide();
  cp5.getController("Back4").hide();
  cp5.getController("AILearnArea").hide();
  cp5.getController("AILearnHeight").hide();
  cp5.getController("SaveArea").hide(); 
  cp5.getController("SaveHeight").hide();
}





void Back0() 
{
  mode = 0;
  cp5.getController("HeightSegmentation").show();
  cp5.getController("AreaSegmentation").show();
  //////////////////////////////////
  cp5.getController("LoadImage").hide();
  cp5.getController("Generate3DTerrainMap").hide();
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
