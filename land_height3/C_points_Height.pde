float sum_of_error_height;
float average_of_error_height;

float abs_sum_of_error_height;
float abs_average_of_error_height;


int Pxnum_height = 24;
int Pynum_height = 18;
int npoints_height = Pxnum_height * Pynum_height;

ArrayList <Control_Point_height> control_points_height = new ArrayList <Control_Point_height >();




/////////////////////////////////////////////////
double [] from_type_to_ans_height(int _ptype)
{
    double []answer = new double[5];
    
    if(_ptype == 0){
        answer[0] = 1.0;
        answer[1] = 0.0;
        answer[2] = 0.0;
        answer[3] = 0.0;
        answer[4] = 0.0;
    }
    else if(_ptype == 1)
    {
        answer[0] = 0.0;
        answer[1] = 1.0;
        answer[2] = 0.0;
        answer[3] = 0.0;
        answer[4] = 0.0;
    }
    else if(_ptype == 2)
    {
        answer[0] = 0.0;
        answer[1] = 0.0;
        answer[2] = 1.0;
        answer[3] = 0.0;
        answer[4] = 0.0;
    }
    else if(_ptype == 3)
    {
        answer[0] = 0.0;
        answer[1] = 0.0;
        answer[2] = 0.0;
        answer[3] = 1.0;
        answer[4] = 0.0;
    }
    else if(_ptype == 4)
    {
        answer[0] = 0.0;
        answer[1] = 0.0;
        answer[2] = 0.0;
        answer[3] = 0.0;
        answer[4] = 1.0;
    }
    
    return answer;
}





void init_teacher_data_height()
{ 
  int nnn = 0;
  
  for(int j = 1; j < Pynum_height; j++)
  for(int i = 1; i < Pxnum_height; i++)
  {
      float xx, yy;
      
      xx = int(i*(640/Pxnum_height));
      yy = int(j*(480/Pynum_height));

      control_points_height.add(new Control_Point_height(xx, yy, 1)) ;
      nnn++;
  }
  println("////////nnn = "+nnn);
}




void reset_teacher_data_type_height()
{
    dstImg.loadPixels();
    for (int i = 0; i < control_points_height.size(); i++) 
    {
      Control_Point_height pp = control_points_height.get(i);
      
      // 全部 mode5(type0) に固定
        pp.ptype = 0;
         
    pp.answer = from_type_to_ans_height(pp.ptype);
    
    }
    dstImg.updatePixels();
}
  



  
void draw_teacher_data_height() 
{
  pushMatrix();
  //translate(640, 0); 
  rectMode(LEFT);
  noStroke();
    
  for (int i = 0; i < control_points_height.size(); i++) 
  {
    Control_Point_height cp = control_points_height.get(i);
    fill(buttonColors[cp.ptype], 180);
    // 選択されている場合、太い黒枠を描画
    if (cp.isSelected) {
      stroke(0, 0, 0);      // 黒色
      strokeWeight(3);      // 枠線の太さ
    } else {
      noStroke();             // 未選択時は枠線なし
    }
    ellipse(cp.pos.x, cp.pos.y, cp.radius, cp.radius);
  }
  popMatrix();
}






//////////////////////////////////////////////

class Control_Point_height {
  PVector pos;
  int ptype = -1;
  double []answer = new double [5];
  boolean control_point_movable = false;
  boolean isSelected = false; // ★追加：選択状態フラグ
  boolean one_point_selected = false;
  int radius = 12;

  Control_Point_height(float _x, float _y, int ptype_) {
    pos = new PVector(_x, _y, 0);
    ptype = ptype_;
    answer = from_type_to_ans_height(ptype);
  }

  // ★追加：矩形範囲内判定用メソッド
  boolean isInside(float x1, float y1, float x2, float y2) {
    float minX = min(x1, x2); float maxX = max(x1, x2);
    float minY = min(y1, y2); float maxY = max(y1, y2);
    return (pos.x >= minX && pos.x <= maxX && pos.y >= minY && pos.y <= maxY);
  }


  
  void move()
  {
    if(control_point_movable && mousePressed && keyPressed && key == 'm' )
    {
      pos.x = mouseX - 480;
      pos.y = mouseY;
      if(pos.x <= 1) pos.x = 1;
      if(pos.x > dstImg.width-2)  
        pos.x = dstImg.width-2;
      if(pos.y <= 1) pos.y = 1;
      if(pos.y > dstImg.height-2)  
        pos.y = dstImg.height-2;
      
      redraw();
    }
  }


  
  void attract_points() 
  {
    //float LR = 100.0;
    float dis;

    if(control_point_movable && mousePressed && keyPressed && key == 'a')
    {
      for (int i = 0; i < control_points_height.size(); i++) 
      {        
        Control_Point_height ccpp = control_points_height.get(i);
        dis = dist(ccpp.pos.x, ccpp.pos.y, pos.x, pos.y);
        //if(dis <= LR && ccpp.ptype == ptype)
        if(ccpp.ptype == ptype)
        {
          ccpp.pos.x +=(pos.x - ccpp.pos.x)*(0.04/(1.0 + exp(0.01*dis)));
          ccpp.pos.y +=(pos.y - ccpp.pos.y)*(0.04/(1.0 + exp(0.01*dis)));
            
          redraw();
        }
      }
    }
  }


 
  void extract_points() 
  {
    //float LR = 100.0;
    float dis;

    if(control_point_movable && mousePressed && keyPressed && key == 'e')
    {
      for (int i = 0; i < control_points_height.size(); i++) 
      {
        Control_Point_height ccpp = control_points_height.get(i);
        dis = dist(ccpp.pos.x, ccpp.pos.y, pos.x, pos.y);
        //if(dis <= LR && ccpp.ptype == ptype)
        if(ccpp.ptype == ptype)
        {
          ccpp.pos.x +=(pos.x - ccpp.pos.x)*0.01*(1.0 - exp(0.01*dis));
          ccpp.pos.y +=(pos.y - ccpp.pos.y)*0.01*(1.0 - exp(0.01*dis));
            
         redraw();  
        }
      }
    }
  }



  void block_points_moving() 
  {
    if(control_point_movable && mousePressed && keyPressed && key == 'b')
    {
      pos.x = mouseX;
      pos.y = mouseY;

      for (int i = 0; i < control_points_height.size(); i++) 
      {
        Control_Point_height ccpp = control_points_height.get(i);
        if(ccpp.ptype == ptype)
        {
          ccpp.pos.x += 0.5*(mouseX - pmouseX);
          ccpp.pos.y += 0.5*(mouseX - pmouseX);
          
          if(ccpp.pos.x <= 1) ccpp.pos.x = 1;
            
            redraw();
        }
      }
    }
  }



  void change_type(int kk)
  {
    if(control_point_movable && mousePressed)
    {
      ptype = kk % 5;
      redraw();
    }
  }



  boolean hover() 
  {
    if(mouseX >= pos.x - radius && mouseX <= pos.x + radius
      && mouseY >= pos.y - radius && mouseY <= pos.y + radius)
    {
        control_point_movable = true;
        return true;
    }
    else 
    {
        control_point_movable = false;
        return false;
    }
  }
  
  void updateSelectedType(float x1, float y1, float x2, float y2, int newType) {
    float minX = min(x1, x2) - 480; 
    float maxX = max(x1, x2) - 480;
    float minY = min(y1, y2);
    float maxY = max(y1, y2);
  
    for (Control_Point_height cp : control_points_height) {
      if (cp.pos.x >= minX && cp.pos.x <= maxX && cp.pos.y >= minY && cp.pos.y <= maxY) {
        cp.ptype = newType;
        cp.answer = from_type_to_ans_height(cp.ptype); 
      }
    }
  }
}
