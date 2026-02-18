class PerfumesController < ApplicationController
  def index
  end

  def new
    @perfume = Perfume.new
  end

  def show
    @perfume = Perfume.find(params[:id])

  answers = @perfume.question.to_s.chars.map(&:to_i)

  scores = { sweet: 0, balance: 0, sour: 0, visual: 0 }

  answers.each do |a|
    case a
    when 1 then scores[:sweet] += 1
    when 2 then scores[:balance] += 1
    when 3 then scores[:sour] += 1
    when 4 then scores[:visual] += 1
    end
  end

  @result_type = scores.max_by { |_, v| v }[0]
  end

  def create
  @perfume = Perfume.new

  @perfume.question = [
    params[:perfume][:question1],
    params[:perfume][:question2],
    params[:perfume][:question3],
    params[:perfume][:question4]
  ].join

  answers = @perfume.question.chars.map(&:to_i)

  scores = { A: 0, B: 0, C: 0, D: 0 }

  answers.each do |a|
    case a
    when 1 then scores[:A] += 1
    when 2 then scores[:B] += 1
    when 3 then scores[:C] += 1
    when 4 then scores[:D] += 1
    end
  end

  @perfume.result_type = scores.max_by { |_, v| v }[0].to_s
  @perfume.user_id = current_user.id

  if @perfume.save
    flash[:notice] = "診断が完了しました"
    redirect_to perfume_path(@perfume.id)
  else
    render :new
  end
end

  private

 def perfume_params
  params.require(:perfume).permit(
    :question1, :question2, :question3, :question4
  )
  end
end
