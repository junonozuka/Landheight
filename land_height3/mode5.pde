void GenerateAreaMap()
{  
  mode = 5;
  
  cp5.getController("AreaClass1").show();
  cp5.getController("AreaClass2").show();
  cp5.getController("AreaClass3").show();
  cp5.getController("AreaClass4").show();
  cp5.getController("AreaClass5").show();
  cp5.getController("AILearnArea").show();
  cp5.getController("SaveArea").show(); 
  cp5.getController("Back4").show();
  ///////////////////
  cp5.getController("LoadImage").hide();
  cp5.getController("Generate3DTerrainMap").hide();
  cp5.getController("InversePerspective").hide();
  cp5.getController("PreImage").hide();
  cp5.getController("NextImage").hide();
  cp5.getController("GenerateAreaMap").hide();
  cp5.getController("HeightSegmentation").hide();
  cp5.getController("AreaSegmentation").hide();
  cp5.getController("HeightClass1").hide();
  cp5.getController("HeightClass2").hide();
  cp5.getController("HeightClass3").hide();
  cp5.getController("HeightClass4").hide();
  cp5.getController("HeightClass5").hide();
  cp5.getController("Back0").hide();
  cp5.getController("Back1").hide();
  cp5.getController("Back2").hide();
  cp5.getController("Back3").hide();
  cp5.getController("AILearnHeight").hide();
  cp5.getController("SaveHeight").hide();
}

void Back4() 
{
  mode = 4;
  cp5.getController("LoadImage").show();
  cp5.getController("GenerateAreaMap").show();
  cp5.getController("Back3").show();
  cp5.getController("PreImage").show();
  cp5.getController("NextImage").show();
  ///////////////////
  cp5.getController("Generate3DTerrainMap").hide();
  cp5.getController("HeightSegmentation").hide();
  cp5.getController("InversePerspective").hide();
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
  cp5.getController("Back0").hide();
  cp5.getController("Back1").hide();
  cp5.getController("Back2").hide();
  cp5.getController("Back4").hide();
  cp5.getController("AILearnArea").hide();
  cp5.getController("AILearnHeight").hide();
  cp5.getController("SaveArea").hide(); 
  cp5.getController("SaveHeight").hide();
}
