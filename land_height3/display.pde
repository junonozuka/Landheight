int gardenx0 = 30;
int gardeny0 = 20;

int garden_cell_size = 10;

void display_2Dmap()
{
  for(int i = 0; i < map2d.size(); i++)
  {
    float xx = map2d.get(i).x;
    float yy = map2d.get(i).y;
    int colorId = int(map2d.get(i).z);

    // colorId が 0 より大きい場合は対応する色を塗り、未選択なら半透明の白などにすル
    if (colorId > 0 && colorId < buttonColors.length) {
      fill(buttonColors[colorId], 128);
    } else {
      fill(255, 30); // 未選択時の色
    }
    
    stroke(128);
    rectMode(LEFT);
    
    pushMatrix();
    translate(xx, yy);
    rect(0, 0, 20, 20);
    popMatrix();
  }
  noFill();
}

//void  display_2Dmap()
//{
//  for(int i = 0; i < map2d.size(); i++)
//  {
//    float xx = map2d.get(i).x;
//    float yy = map2d.get(i).y;
//    int colorId = int(map2d.get(i).z);

//    fill(colorId, 128);
//    stroke(128);
//    rectMode(LEFT);
    
//    pushMatrix();
//    translate(xx, yy);
//    rect(0, 0, 20, 20);
//    popMatrix();
//  }
//  noFill();
//}
