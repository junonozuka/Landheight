
void keyReleased()
{
  if (key == 's' || key == 'S') saveFrame_sign = (saveFrame_sign + 1) % 2;
  if (key == 'p' || key == 'P') savePDF = 1;  
   

  key_released_sign = true;
}

//キーsを押すと、画面保存始める
//もう一度ｓキーを押すと、画面保存が止まる
//画面の画像を作りたいとき、これを利用する
//注意：frameフォルダーに自動的に大量なデータを保存するため、
//必要のないときframeフォルダーを削除する


int savePDF = 0; 
int actRandomSeed;
int saveFrame_sign = 0;


boolean key_released_sign = false;



void save_screen() 
{
  //実行画面を保存するためのコード
  if (savePDF == 1) beginRaw(PDF, timestamp() + ".pdf");  
  if (saveFrame_sign == 1)
  {
    saveFrame("frames/####.tif");
  }


  if (savePDF == 1) 
  {
     savePDF = 0;
     endRaw();
  }
}





//保存する画像のファイル名を自動的に生成する
String timestamp() 
{
  Calendar now = Calendar.getInstance();
  return String.format("%1$ty%1$tm%1$td_%1$tH%1$tM%1$tS", now);
}
