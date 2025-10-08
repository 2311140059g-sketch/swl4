class TopController < ApplicationController
  def main
    # session[:login_uid] が nil でなければログイン中とみなす
    if session[:login_uid]
      render "main"
    else
      render "login"
    end
  end

  def login
    uid = params[:uid]
    pass = params[:pass]

    if uid == "kindai" && pass == "sanriko"
      session[:login_uid] = uid
      redirect_to top_main_path
    else
      render "error", status: 422
    end
  end

  def logout
    session[:login_uid] = nil
    redirect_to root_path
  end
end
