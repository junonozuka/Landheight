
////////////////////////////////////
// 画像の各画素を表すクラス
class NN_INPUT 
{
  int index;
  float xx, yy;
  float img0_v;
  float img1_v;
  float img2_v;
  float img3_v;


  // コンストラクタ（制御点生成時に呼ばれる）
  NN_INPUT(int index_, float xx_, float yy_, float v0_, float v1_, float v2_, float v3_)   
  {
      index = index_;
      xx = xx_;
      yy = yy_;
      img0_v = v0_;
      img1_v = v1_;
      img2_v = v2_;
      img3_v = v3_;

  }
}



////////////////////////////////////
