void Generate3DTerrainMap()
{
  
  isShowProcessed = true;
  
  mode = 3;
    
  cp5.getController("HeightClass1").show();
  cp5.getController("HeightClass2").show();
  cp5.getController("HeightClass3").show();
  cp5.getController("HeightClass4").show();
  cp5.getController("HeightClass5").show();
  cp5.getController("AILearnHeight").show();
  cp5.getController("SaveHeight").show();
  cp5.getController("Back2").show();
  ///////////////////
  cp5.getController("LoadImage").hide();
  cp5.getController("Generate3DTerrainMap").hide();
  cp5.getController("InversePerspective").hide();
  cp5.getController("PreImage").hide();
  cp5.getController("NextImage").hide();
  cp5.getController("GenerateAreaMap").hide();
  cp5.getController("HeightSegmentation").hide();
  cp5.getController("AreaSegmentation").hide();
  cp5.getController("AreaClass1").hide();
  cp5.getController("AreaClass2").hide();
  cp5.getController("AreaClass3").hide();
  cp5.getController("AreaClass4").hide();
  cp5.getController("AreaClass5").hide();
  cp5.getController("Back0").hide();
  cp5.getController("Back1").hide();
  cp5.getController("Back3").hide();
  cp5.getController("Back4").hide();
  cp5.getController("AILearnArea").hide();
  cp5.getController("SaveArea").hide(); 
}

void Back2() 
{
  mode = 2;
  cp5.getController("Generate3DTerrainMap").show();  
  cp5.getController("LoadImage").show();
    cp5.getController("PreImage").show();
  cp5.getController("NextImage").show();
  cp5.getController("Back1").show();
  ///////////////////
  cp5.getController("InversePerspective").hide();
  cp5.getController("GenerateAreaMap").hide();
  cp5.getController("HeightSegmentation").hide();
  cp5.getController("AreaSegmentation").hide();
  cp5.getController("AILearnHeight").hide();
  cp5.getController("SaveHeight").hide();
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
  cp5.getController("Back0").hide();
  cp5.getController("Back2").hide();
  cp5.getController("Back3").hide();
  cp5.getController("Back4").hide();
  cp5.getController("AILearnArea").hide();
  cp5.getController("SaveArea").hide(); 
}
