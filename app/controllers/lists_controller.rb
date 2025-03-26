class ListsController < ApplicationController
  def new
    # Viewへ渡すためのインスタンス変数に空のModelオブジェクトを生成する。
    @list = List.new
  end

  def create
    @list = List.new(list_params)#データを受け取り新規登録するインスタンス
    if @list.save
      redirect_to list_path(@list.id)
    else
      puts @list.errors.full_messages 
      render :new
    end
  end

  def index
    @lists = List.all#全てのデータを取得
  end

  def show
    @list = List.find(params[:id])#idが１のデータを取得（行）レコードともゆうこのばあい　/lists/id　このid部分の数字のレコードを取得する
  end

  def edit
    @list = List.find(params[:id])
  end
  def update
    list = List.find(params[:id])
    list.update(list_params)
    redirect_to list_path(list.id)
  end
  def destroy
    list = List.find(params[:id])  # データ（レコード）を1件取得
    list.destroy  # データ（レコード）を削除
    redirect_to '/lists'  # 投稿一覧画面へリダイレクト
  end

  private#境界線でこれ以降はコントローラー内でしか呼び出せない大体モデル名_paramsで使う
  #ストロングパラメータ

  def list_params
    params.require(:list).permit(:title, :body, :image) #requireは受信データからデータ絞り込み、permitは保存許可カラムの指定
  end
end
