float dragStartX, dragStartY;
boolean isDragging = false;
int selectedPoint = -1;

// マウスクリック時の処理（左クリックで塗り、右クリックで選択解除）
void mousePressed() 
{
  if (mode == 3) 
  {
    if (srcImg == null) return;
    selectedPoint = -1;

    for (int i = 0; i < 4; i++) {
      // 画面表示座標に計算
      float screenX = (srcQuad[i].x / srcImg.width) * 640;
      float screenY = (srcQuad[i].y / srcImg.height) * 480;

      if (dist(mouseX, mouseY, screenX, screenY) < 15) {
        selectedPoint = i;
        break;
      }
    }
  }

if (mode == 2 && mouseButton == LEFT) 
  {
    dragStartX = mouseX;
    dragStartY = mouseY;
    isDragging = true;
    
    for (Control_Point_height cp : control_points_height) cp.isSelected = false;
    
    for (Control_Point_height cp : control_points_height) 
    {
      if (dist(mouseX, mouseY, cp.pos.x, cp.pos.y) <= cp.radius) 
      {
        cp.ptype = currentSelectedColorId;
        cp.answer = from_type_to_ans_height(cp.ptype);
        break;
      }
    }
  }
  
  if (mode == 5 && mouseButton == LEFT) 
  {
    dragStartX = mouseX;
    dragStartY = mouseY;
    isDragging = true;
    
    // シフトキーを押していなければ既存の選択をリセット
    for (Control_Point cp : control_points) cp.isSelected = false;
    
    for (Control_Point cp : control_points) 
    {
      if (dist(mouseX, mouseY, cp.pos.x, cp.pos.y) <= cp.radius) 
      {
        cp.ptype = currentSelectedColorId;
        cp.answer = from_type_to_ans(cp.ptype);
        break;
      }
    }
  }
}

// マウスドラッグ時の処理（左ドラッグで連続塗り、右ドラッグで連続解除）
void mouseDragged() 
{
  if (mode == 3) 
  {
    if (selectedPoint != -1 && srcImg != null) {
      // マウス位置から画像内実座標（ピクセル）へスケーリング計算
      float rawX = (mouseX / 640.0) * srcImg.width;
      float rawY = (mouseY / 480.0) * srcImg.height;

      // ↓ ここで各赤点の移動範囲が [0, 画像の幅/高さ] に制限されています
      srcQuad[selectedPoint].x = constrain(rawX, 0, srcImg.width);
      srcQuad[selectedPoint].y = constrain(rawY, 0, srcImg.height);

      // 頂点が動いたらIPMを再適用
      applyIPM(srcImg, dstImg, srcQuad);
    }
  }
  
  if (mode == 2) 
  {
    if (keyPressed && keyCode == SHIFT && mouseButton == LEFT) {
      if (!isDragging) {
        dragStartX = mouseX;
        dragStartY = mouseY;
        isDragging = true;
      }
    
      float minX = min(dragStartX, mouseX);
      float maxX = max(dragStartX, mouseX);
      float minY = min(dragStartY, mouseY);
      float maxY = max(dragStartY, mouseY);
    
      for (Control_Point_height cp : control_points_height) {
        cp.isSelected = (cp.pos.x >= (minX) && cp.pos.x <= (maxX) &&
                         cp.pos.y >= minY && cp.pos.y <= maxY);
      }
      redraw();
    } 
    else 
    {
      isDragging = false;
      for (Control_Point_height cp : control_points_height) {
        if (dist(mouseX, mouseY, cp.pos.x, cp.pos.y) <= cp.radius) {
          cp.ptype = currentSelectedColorId;
          cp.answer = from_type_to_ans_height(cp.ptype);
        }
      }
    }   
    redraw(); 
  }




  if (mode == 5) 
  {
      // ① Shiftキーが押されているとき：範囲選択モード（他の操作は無効）
    if (keyPressed && keyCode == SHIFT && mouseButton == LEFT) {
      if (!isDragging) {
        dragStartX = mouseX;
        dragStartY = mouseY;
        isDragging = true;
      }
    
      float minX = min(dragStartX, mouseX);
      float maxX = max(dragStartX, mouseX);
      float minY = min(dragStartY, mouseY);
      float maxY = max(dragStartY, mouseY);
    
      for (Control_Point cp : control_points) {
        cp.isSelected = (cp.pos.x >= (minX) && cp.pos.x <= (maxX) &&
                         cp.pos.y >= minY && cp.pos.y <= maxY);
      }
      redraw();
    } 
    // ② Shiftキーが押されていないとき：範囲選択はせず、既存の通常ドラッグ動作に任せる
    else 
    {
      isDragging = false;
      for (Control_Point cp : control_points) {
        // ドラッグ中のマウス位置とコントロールポイントの位置の距離を判定
        if (dist(mouseX, mouseY, cp.pos.x, cp.pos.y) <= cp.radius) {
          cp.ptype = currentSelectedColorId;
          cp.answer = from_type_to_ans(cp.ptype);
        }
      }
      // 範囲選択用の選択状態をクリアしたい場合はここで isSelected = false にもできますが、
      // 基本はこのまま何もしないことで、既存の各モードのドラッグ操作をそのまま通します。
    }  
      redraw();  //再描画
  }
}



//マウスを話したときの処理
void mouseReleased() {
  // Shiftキーを使って範囲選択をしていた場合、マウスを離した瞬間に選択中のクラスを一括変更
  if (mode == 2) {
    if (isDragging) {
      for (Control_Point_height cp : control_points_height) {
        if (cp.isSelected) {
          cp.ptype = currentSelectedColorId;
          cp.answer = from_type_to_ans_height(cp.ptype);
          cp.isSelected = false;
        }
      }
    }    
  }
  
  if (mode == 5) {
    if (isDragging) {
      for (Control_Point cp : control_points) {
        if (cp.isSelected) {
          cp.ptype = currentSelectedColorId;
          cp.answer = from_type_to_ans(cp.ptype);
          cp.isSelected = false;
        }
      }
    }    
  }
  
  isDragging = false;
  redraw();
}
  

//  if (input2DmapB.hover()) 
//  {
//    state = 0;
//  }
//  else if (B2Dto3DAI.hover()) 
//  {
//    state = 1;
//  }
//  else if (B3Dview.hover())
//  {
//    state = 2;
//  }
  
//  // --- 新しいカラーボタンのクリック判定 ---
//  if (state == 0) {
//    if (colorButton0.hover()) currentSelectedColorId = 0;
//    else if (colorButton1.hover()) currentSelectedColorId = 1;
//    else if (colorButton2.hover()) currentSelectedColorId = 2;
//    else if (colorButton3.hover()) currentSelectedColorId = 3;
//    else if (colorButton4.hover()) currentSelectedColorId = 4;
//    else if (colorButton5.hover()) currentSelectedColorId = 5;
    
//    // --- 追加: 画像選択および切り替えボタンのクリック判定 ---
//    else if (selectFolderB.hover()) {
//      // フォルダ選択ダイアログを開く
//      selectFolder("Select a folder containing background images:", "folderSelected");
//    }
//    else if (prevImgB.hover()) {
//      if (loadedImages.size() > 0) {
//        // 一つ前の画像（ループ処理付き）
//        currentImgIndex = (currentImgIndex - 1 + loadedImages.size()) % loadedImages.size();
//        // 【追加】画像の切り替え時にセルの色塗りと情報をすべてリセット
//        resetGardenCells();
//      }      
//    }
//    else if (nextImgB.hover()) {
//      if (loadedImages.size() > 0) {
//        // 一つ次の画像（ループ処理付き）
//        currentImgIndex = (currentImgIndex + 1) % loadedImages.size();
//        // 【追加】画像の切り替え時にセルの色塗りと情報をすべてリセット
//        resetGardenCells();
//      }
//    }
//  }
  
//  // --- 追加: state 2 の時の戻るボタンの判定 ---
//  if (state == 2) {
//    if (backToState0B.hover()) {
//      state = 0; // state0に戻る
//    }
//  }
  
//  if(state == 0 && mousePressed)
//  {
//    // 追加したボタン領域での誤描画を防ぐため、ボタンホバー時はセル塗りをスキップ
//    if (input2DmapB.hover() || B2Dto3DAI.hover() || B3Dview.hover() ||
//        colorButton0.hover() || colorButton1.hover() || colorButton2.hover() ||
//        colorButton3.hover() || colorButton4.hover() || colorButton5.hover() ||
//        selectFolderB.hover() || prevImgB.hover() || nextImgB.hover()) {
//       return; 
//    }
    
//    //select a cell
//    for(int j = 0; j < gardenh; j++)
//    for(int i = 0; i < gardenw; i++)
//    {
//      float xx = gardenx0 + i*garden_cell_size;
//      float yy = gardeny0 + j*garden_cell_size;
//      int k = j*gardenw + i;
        
//      if (mouseX >= xx && mouseX < xx + garden_cell_size &&
//          mouseY >= yy && mouseY < yy + garden_cell_size) 
//      {
//        // 選択中の色IDをセルに与える（すでに同じ色が塗られている場合は消去するトグル機能）
//        if (int(map2d.get(k).z) == currentSelectedColorId) {
//          map2d.get(k).z = 0.0; 
//        } else {
//            map2d.get(k).z = float(currentSelectedColorId);
//        }
//      }
//    }
//  }
//}


//void mouseDragged() 
//{
//  // 2Dマップ入力状態のときのみドラッグ処理を行う
//  if (state == 0) 
//  {
//    for (int j = 0; j < gardenh; j++) 
//    for (int i = 0; i < gardenw; i++) 
//    {
//      float xx = gardenx0 + i * garden_cell_size;
//      float yy = gardeny0 + j * garden_cell_size;
//      int k = j * gardenw + i;
        
//      // マウスの座標がセルの範囲内にあるか判定
//      if (mouseX >= xx && mouseX < xx + garden_cell_size &&
//          mouseY >= yy && mouseY < yy + garden_cell_size) 
//      {
//        map2d.get(k).z = float(currentSelectedColorId);
//      }
//    }
//  }
  
//  // --- 追加: 3Dビュー状態のドラッグ（カメラコントロール処理） ---
//  if (state == 2) 
//  {
//    // マウスの直前フレームからの移動量を取得
//    float diffX = mouseX - pmouseX;
//    float diffY = mouseY - pmouseY;
    
//    if (mouseButton == LEFT) {
//      // 左クリックドラッグ: カメラを回転させる
//      camRotY += diffX * 0.01;
//      camRotX -= diffY * 0.01;
//      // カメラが真上や真下で行き過ぎないようにロックする限界値
//      camRotX = constrain(camRotX, -HALF_PI + 0.01, HALF_PI - 0.01);
//    } 
//    else if (mouseButton == CENTER) {
//      // マウスホイール（中央ボタン）ドラッグ: カメラ位置を平行移動する
//      camOffsetX += diffX * 0.8;
//      camOffsetY += diffY * 0.8;
//    }
//  }
//}

//void mouseWheel(MouseEvent event) {
//  if (state == 2) {
//    // event.getCount() でホイールの回転方向（正/負）を取得します
//    float delta = event.getCount();
//    camDistance += delta * 40;
//    camDistance = constrain(camDistance, 100, 2000);
//  }
//}


//// 【追加】セルの色塗りと情報をすべて削除（初期化）する関数
//void resetGardenCells() {
//  for (int k = 0; k < map2d.size(); k++) {
//    map2d.get(k).z = 0.0;
//  }
//  println("Garden map cleared.");
//}



// void calc_accuracy_current_card()
//{
//  int target_total = 0;
//  int target_correct = 0;
  
//  int[] class_total = new int[4];
//  int[] class_correct = new int[4];
//  for(int i=0; i<4; i++) { class_total[i]=0; class_correct[i]=0; }

//  if(displaying_card == null) return;
  
//  Image_Card c = displaying_card;
    
//  for(int k = 0; k < c.inputs.size(); k++)
//  {
//      Control_Point ccp = c.inputs.get(k);
      
      
//      theBrain.setInput(0, ccp.sx);
//      theBrain.setInput(1, ccp.sy);
//      theBrain.setInput(2, (double)map(red(ccp.c), 0, 255, 0.0, 1.0));
//      theBrain.setInput(3, (double)map(green(ccp.c), 0, 255, 0.0, 1.0));
//      theBrain.setInput(4, (double)map(blue(ccp.c), 0, 255, 0.0, 1.0));
//      theBrain.setInput(5, (double)map(ccp.mygreen, 0, 255, 0.0, 1.0));
//      theBrain.setInput(6, (double)map(ccp.myblue, 0, 255, 0.0, 1.0));
//      theBrain.setInput(7, (double)map(ccp.intensity, 0, 255, 0.0, 1.0));
      
//      theBrain.feedForward();
      
//      int result = from_ans_to_type(theBrain.outputLayer.neuronValues);
      
//      if(ccp.type == 0 || ccp.type == 2)
//      {
//         target_total++;
//         if(result == ccp.type) target_correct++;
//      }
//      if(ccp.type >= 0 && ccp.type < 4)
//      {
//        class_total[ccp.type]++;
//        if(result == ccp.type) class_correct[ccp.type]++;
//      }
//  }
//  if(target_total > 0) success = (float)target_correct / target_total * 100.0;
//  else success = 0.0;
  
//  for(int i=0; i<4; i++)
//  {
//    if(class_total[i] > 0) 
//      class_accuracies[i] = (float)class_correct[i] / class_total[i] * 100.0;
//    else 
//      class_accuracies[i] = 0.0;
//  }

//  println("==================================================");
//  println("【テスト画像: " + input_image_name + "】");
//  println("透明・重なり認識率: " + nf(success, 2, 1) + "%");
  
//  String[] names = {"赤(透明)", "黄(不透明)", "水(重なり)", "紫(背景)"};
//  for(int i=0; i<4; i++)
//  {
//    float acc = 0;
//    if(class_total[i] > 0) acc = (float)class_correct[i] / class_total[i] * 100.0;
//    println(names[i] + ": " + nf(acc, 2, 1) + "%  (" + class_correct[i] + "/" + class_total[i] + ")");
//  }
//  println("==================================================");
//}
