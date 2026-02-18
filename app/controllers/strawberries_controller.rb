class StrawberriesController < ApplicationController
  before_action :authenticate_user! 

  def index
    if params[:search].present?
    keyword = "%#{params[:search]}%"
    @strawberries = Strawberry.where(
      "ichigonohinshu LIKE :q OR amasa LIKE :q OR osusumearenji LIKE :q OR tukurikata LIKE :q",
      q: keyword
    )
  else
    @strawberries = Strawberry.all
      end
  end

  def new
    @strawberry = Strawberry.new
  end

  def create
@strawberry = Strawberry.new(strawberry_params)
  @strawberry.user_id = current_user.id

  if @strawberry.save
    redirect_to strawberries_path, notice: "投稿しました"
  else
    flash.now[:alert] = @strawberry.errors.full_messages.join(", ")
    render :new
  end
end

  def show
    @strawberry = Strawberry.find(params[:id])
  end

  def edit
    @strawberry = Strawberry.find(params[:id])
  end

   def update
    @strawberry = Strawberry.find(params[:id])
    if @strawberry.update(strawberry_params)
      redirect_to strawberry_path(@strawberry)
    else
      render :edit
    end
  end

  def destroy
    @strawberry = Strawberry.find(params[:id])
    @strawberry.destroy
      redirect_to strawberries_path, notice: "削除しました"
end
  private

  def strawberry_params
    params.require(:strawberry).permit(:ichigonohinshu, :amasa, :osusumearenji, :tukurikata, :image)
  end

end
