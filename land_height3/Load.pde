int indexOfImage;
ArrayList<PImage> originalImages = new ArrayList<PImage>();

String [] extensions = {
  ".jpg", ".png", ".JPG"
};

PImage displaying_img;




void loadImages(File selection)
{
  originalImages.clear();
  File []files = null;
  files = selection.listFiles();

  for(int i = 0; i < files.length; i++)
  {
      for(String extension:extensions)
      {
        
          if(files[i].getPath().endsWith(extension))
          {

            PImage img = loadImage(files[i].getAbsolutePath());
            img.resize(IMG_W, IMG_H);
            originalImages.add(img);
          }
       }
    }


    if(originalImages.size() != 0)
    {
      indexOfImage = 0;
      //displaying_img = originalImages.get(indexOfImage);
      
      // ★共通関数を使って displaying_img と srcImg の両方にセットし、IPMも実行する
      setDisplayingImage(originalImages.get(indexOfImage));
      
      
    }
}



void LoadImage() 
{
  selectFolder("写真のあるフォルダを選択してください", "loadImages");

  if(originalImages.size() == 0)
  {
    textAlign(CENTER,CENTER);
    text("Please Select a Folder Including Images", width/2, height/3);
  }  
}





// 次の画像を表示するボタンが押されたとき
void NextImage()
{
  if (originalImages.size() > 0) 
  {
    indexOfImage = (indexOfImage + 1) % originalImages.size();
    //displaying_img = originalImages.get(indexOfImage);
    // ★共通関数を使って displaying_img と srcImg の両方にセットし、IPMも実行する
    setDisplayingImage(originalImages.get(indexOfImage));
  }
}



// 前の画像を表示するボタンが押されたとき
void PreImage()
{
  if (originalImages.size() > 0) 
  {
    if(indexOfImage > 0)
      indexOfImage = (indexOfImage - 1) ;
    else if(indexOfImage == 0)
       indexOfImage += originalImages.size() - 1;
    //displaying_img = originalImages.get(indexOfImage);
    // ★共通関数を使って displaying_img と srcImg の両方にセットし、IPMも実行する
    setDisplayingImage(originalImages.get(indexOfImage));
  }
}
